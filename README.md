# 彭昕知识库 · 设计类知识积累

> 自动化流水线：每日拉取文献清单 → 查重 → 下载 PDF → 结构化解析（文本层直读 / 扫描本 OCR）→ 结构、重点与知识点分析 → 入库 → 推送 GitHub。
> **本批次：2026-11-05（第 2 批，新增 20 项，累计 31 项）**

## 📚 文献库位置

所有文献统一放在 **[`设计类知识积累/`](设计类知识积累/README.md)**，一文献一目录：

```
设计类知识积累/
├── README.md                 ← 文献清单（31 项）+ 查重规则 + 入库记录
├── 01_维特鲁威_建筑十书/      ← README.md（分析）＋ chapters/（分章正文）
├── 12_雷德格雷夫_设计手册/    ← README.md ＋ original.pdf ＋ source.md ＋ source_ocr.txt
├── 18_产品长寿化设计策略类型学/ ← README.md ＋ original.pdf ＋ source.md
└── …
```

单条目文件规范：

| 文件 | 内容 |
|---|---|
| `README.md` | 中文分析报告：文献信息 / 文章结构 / 内容概要 / 核心重点 / 知识点清单 / 与设计实践的关系 |
| `original.pdf` | PDF 源文件（公有领域或 CC 开放获取，可合规留存） |
| `source.md` | 解析全文（PDF 文本层按阅读顺序提取；扫描本用官方 OCR 全文还原） |
| `source_ocr.txt` / `chapters/` | 原始 OCR 文本 / 书籍分章正文（部分条目） |

## 🆕 本批次（2026-11-05）新增 20 项

### 公有领域设计典籍（6 部，第 12—17 项）

| 目录 | 文献 | 作者/年代 | 要点 |
|---|---|---|---|
| `12_雷德格雷夫_设计手册` | Manual of Design | Richard Redgrave，1876 | 英国设计改革：适用—真实—统一三判据、South Kensington 设计教育体系 |
| `13_伊斯特莱克_家居品味建言` | Hints on Household Taste | C. L. Eastlake，1868 | 反"以假乱真"，结构可见、装饰节制、直线美学；设计批评大众化 |
| `14_沃顿_住宅装饰` | The Decoration of Houses | Wharton & Codman，1897 | "室内建筑"：比例—尺度—协调三判据，室内设计职业化奠基 |
| `15_斯蒂克利_工匠住宅` | Craftsman Homes | Gustav Stickley，1909 | 美国 Arts & Crafts：简化生活、中央壁炉平面、内置家具、造价公开 |
| `16_奥兹利_日本陶瓷艺术` | Keramic Art of Japan | Audsley & Bowes，1881 | 西方首部日本陶瓷系统研究；产地—年代—工艺三维类型学，Japonisme 知识源 |
| `17_沃德_建筑色彩装饰` | Colour Decoration of Architecture | James Ward，1913 | 色彩三功能（建构/调节/表征）、明度优先、面积—纯度律 |

### 开放获取研究论文（14 篇，第 18—31 项，均出自 International Journal of Design）

| 目录 | 文献 | 主题 |
|---|---|---|
| `18_产品长寿化设计策略类型学` | Longevity through Novelty（20(2) 2026） | 认知价值九策略、抗过早更换 |
| `19_交互技术设计的关系性` | Dynamic, Situated and Reciprocal（20(2) 2026） | ARA 模型、后人类主义设计 |
| `20_照护者体验框架与包容性游乐场` | Designing for Caregivers（20(2) 2026） | CED-IP 九项 + 四要素体验框架 |
| `21_汽车内饰设计保护` | Design Protection for Automotive Interiors（20(2) 2026） | AIDC 专利分类、设计 IP 战略 |
| `22_Datarium_个人数据追踪产品设计` | Design and Field Trial of Datarium（20(2) 2026） | 插画化自我追踪、协同设计 |
| `23_愉悦型产品服务系统设计原则` | Convivial PSS（20(2) 2026） | 再技能化、参与式共创、社群互惠 |
| `24_情绪作为手段而非目的` | Mood as a Means Versus an End（20(1) 2026） | 心境设计五路径、伦理边界 |
| `25_黑暗带来光明_疗愈体验设计` | When Darkness Brings Light（20(1) 2026） | 负—正情绪序列、艺术治疗实验 |
| `26_会磨损的产品_微塑料与材料设计` | Products That Wear（20(1) 2026） | 环境可降解塑料、磨损链路设计 |
| `27_变形者_参与式社会设计方法` | The Shape-Shifter（20(1) 2026） | 争议塑形、五维指标工作坊 |
| `28_智能美学的设计` | Designing Aesthetics of Intelligence（20(1) 2026） | 美学四波论、AI 设计五原则 |
| `29_多形态纺织品的日常体验` | MMTF Artifact（19(3) 2025） | 材料体验、形变与功能平衡 |
| `30_生长的镶嵌_跨学科协商与寻路` | Growing Tessellations（19(3) 2025） | 生物制造、纠缠与可视化工具 |
| `31_社区小店的触点设计` | Touchpoint Design for Local Shops（19(3) 2025） | 社区锚点、六策略位置 |

## 🗂 知识脉络

```
设计改革与手工艺伦理            现代主义与消费社会             当代设计研究
雷德格雷夫·设计手册      →    沙利文·形式追随功能      →    可持续（18/26）
伊斯特莱克·家居品味建言        卢斯·装饰与罪恶               体验与情绪（20/22/24/25）
罗斯金·七盏明灯                包豪斯与现代性                 社会与公共（21/27/31）
莫里斯·艺术与手工艺论文集      凡勃伦·有闲阶级论             智能与交互（19/28）
沃顿·住宅装饰 / 斯蒂克利·工匠住宅                             方法与过程（23/29/30）
```

## 来源与合规说明

- **公有领域**：Internet Archive 扫描本（含官方 OCR 全文）、Project Gutenberg 全文。
- **开放获取**：International Journal of Design（CC BY-NC-ND）、AIS/Design、Open Arts Journal、机构仓储。
- **解析方式**：PyMuPDF 按阅读顺序提取文本层；扫描本以官方 OCR 全文兜底；解析结果与 PDF 同目录留存，便于复核。
- **重命名规则**：下载后一律改回文献原名（仅保留题名，去掉站点前缀、下载编号与扩展名噪声）。

## 更新日志

| 日期 | 内容 |
|---|---|
| 2026-11-05 | 新建 `设计类知识积累/` 主文库；首批 11 项迁入并统一编号；新增 20 项（6 部典籍 + 14 篇论文）；建立文献清单与查重规则 |
| 2026-11-04 | 第 1 批 11 项：世界设计史文献（4 部经典 + 7 篇论文/文集） |
