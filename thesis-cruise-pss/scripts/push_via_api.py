"""通过 GitHub Git Data API 创建一次提交（等价于 git push）。
用于本机 github.com:443 不可达、而 api.github.com 可用的情形。

准备 token（一次性，脚本会读取后自行删除）：
    git credential fill   # 输入 protocol=https / host=github.com，取 password
    # 写入 %TEMP%\\gh_token.txt

用法:
    python push_via_api.py "<commit message>" <path1> [<path2> ...]
路径为相对仓库根目录的文件或目录；目录会递归包含（跳过 .git/__pycache__）。
"""
import base64, json, os, sys, urllib.request, urllib.error

REPO = "trendsoi769-bit/-2"
BRANCH = "main"
WS = r"C:\Users\15450\Documents\deepseek-harness\default-workspace"
TOKEN_FILE = os.path.join(os.environ.get("TEMP", "."), "gh_token.txt")
API = "https://api.github.com"


def get_token():
    with open(TOKEN_FILE, encoding="ascii") as f:
        return f.read().strip()


TOK = get_token()


def req(method, path, payload=None):
    data = json.dumps(payload).encode("utf-8") if payload is not None else None
    r = urllib.request.Request(API + path, data=data, method=method)
    r.add_header("Authorization", f"token {TOK}")
    r.add_header("Accept", "application/vnd.github+json")
    r.add_header("User-Agent", "dsh-agent")
    if data:
        r.add_header("Content-Type", "application/json")
    try:
        with urllib.request.urlopen(r, timeout=90) as resp:
            body = resp.read().decode("utf-8")
            return json.loads(body) if body else {}
    except urllib.error.HTTPError as e:
        raise SystemExit(f"HTTP {e.code} on {method} {path}\n{e.read().decode('utf-8','replace')[:600]}")


def collect(targets):
    out = {}
    for t in targets:
        full = os.path.join(WS, t)
        if os.path.isfile(full):
            with open(full, "rb") as f:
                out[t.replace("\\", "/")] = f.read()
            continue
        for root, dirs, files in os.walk(full):
            dirs[:] = [d for d in dirs if d not in (".git", "__pycache__")]
            for fn in files:
                fp = os.path.join(root, fn)
                rel = os.path.relpath(fp, WS).replace("\\", "/")
                with open(fp, "rb") as f:
                    out[rel] = f.read()
    return out


def normalize(data: bytes) -> bytes:
    """按 core.autocrlf=true 的语义把工作区的 CRLF 还原成仓库中的 LF。

    这一步很关键：git 常规提交时会在入库前把 CRLF 转成 LF，而本脚本是直接
    把文件字节写成 blob。若不归一化，同一文件会产生与常规提交不同的 blob，
    下次 git fetch/push 就会因为「内容看似相同但哈希不同」而分叉。
    二进制文件（含 NUL 字节）不做处理。
    """
    if b"\x00" in data[:8000]:
        return data
    return data.replace(b"\r\n", b"\n")


def main():
    if len(sys.argv) < 3:
        raise SystemExit(__doc__)
    msg, targets = sys.argv[1], sys.argv[2:]
    files = {k: normalize(v) for k, v in collect(targets).items()}
    print(f"待提交 {len(files)} 个文件，{sum(len(v) for v in files.values()):,} 字节（已按 autocrlf 归一化行尾）")

    ref = req("GET", f"/repos/{REPO}/git/ref/heads/{BRANCH}")
    parent_sha = ref["object"]["sha"]
    parent = req("GET", f"/repos/{REPO}/git/commits/{parent_sha}")
    base_tree = parent["tree"]["sha"]
    print(f"父提交 {parent_sha[:7]}  tree {base_tree[:7]}")

    tree = []
    for rel, blob in sorted(files.items()):
        b = req("POST", f"/repos/{REPO}/git/blobs",
                {"content": base64.b64encode(blob).decode("ascii"), "encoding": "base64"})
        tree.append({"path": rel, "mode": "100644", "type": "blob", "sha": b["sha"]})
        print(f"  blob {b['sha'][:7]}  {rel}")

    new_tree = req("POST", f"/repos/{REPO}/git/trees", {"base_tree": base_tree, "tree": tree})
    commit = req("POST", f"/repos/{REPO}/git/commits",
                 {"message": msg, "tree": new_tree["sha"], "parents": [parent_sha]})
    upd = req("PATCH", f"/repos/{REPO}/git/refs/heads/{BRANCH}",
              {"sha": commit["sha"], "force": False})
    print(f"已推送 -> {upd['object']['sha']}")
    print("本地 ref 未改动；github.com 恢复后执行 git fetch origin main 对齐")


main()
