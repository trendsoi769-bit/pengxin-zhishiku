## ①文献信息
- **题名（原文）**：Building the Women in Book History Bibliography, or Digital Enumerative Bibliography as Preservation of Feminist Labor.
- **题名（中译，工作译名）**：未提供
- **作者**：Cait Coker, Kate Ozment（生卒：未提供）
- **年代**：2019
- **来源与可核验出处**：Digital humanities quarterly；DOI：https://doi.org/10.63744/fruakh8rq2g9；OpenAlex：https://openalex.org/W3004235006；获取 URL：https://doi.org/10.63744/fruakh8rq2g9；PDF 直链：https://dhq-static.digitalhumanities.org/pdf/000428.pdf
- **许可类型**：cc-by-nd
- **一手/二手性质**：二手（研究文献）
- **纳入边界说明**：设计史论核心范畴（设计史书写方法、书目控制、图像证史、博物馆与考古学史）；来源为 OpenAlex / 机构知识库检出的开放获取研究文献，剔除泛视觉文化、纯美术鉴赏与非设计学科方法论。
- **主题分类**：主类 设计史论方法；次类 印刷与书籍
- **解析方式**：高精度 VLM (kinfra-office-agent) 150dpi 抽样逐页 OCR 转录；OCR 覆盖 6/15 页；VLM 标记：是；OCR 启用标记：是；解析字符数：17443
- **OCR 页码范围**：page-0001.png, page-0002.png, page-0006.png, page-0010.png, page-0014.png, page-0015.png（PDF 总页数 15）
- **知识元著录粒度**：章节 / 卷 / 篇；统一著录题名中英、作者生卒、年代、来源、解析方式（见各知识元文件头）。
- **题名—正文核验**：OpenAlex ID https://openalex.org/W3004235006；DOI https://doi.org/10.63744/fruakh8rq2g9；OA 状态 diamond；许可 cc-by-nd；获取 URL https://doi.org/10.63744/fruakh8rq2g9

## ②一句话定位
本文构建了一座包含1550条引用的“女性书籍史书目”(WBHB)，旨在通过数字枚举书目技术发掘并保存女性书籍史中因传统叙事而隐形的劳动与知识成果。

## ③文本结构
- 页面 1-2: 绪论与书目开发背景，回应 Michelle Levy 的挑战，介绍 WBHB 从 Zotero 列表到 MySQL+Wqeb 数据库的演变。
- 页面 6-9: 理论框架与女性书籍史被遮蔽的历史，论述数字书目如何揭示女性劳动的可见性，并分析研究性与边缘性。
- 页面 10: 视觉插图页（“SHE PERSISTED”），展示女性著称成效女性书赫劳。
- 页面 14-15: 参考文献列表，列出了构成该书目基础的核心学术文献。

## ④主要内容与论证链
- 提出问题: Michelle Levy 2014 年质疑“女性是否有书籍史”，指出传统书籍史叙事中关于性别的沉默。
- 构建工具: 作者开发了女性书籍史书目(WBHB)，最初由 Zotero 列表进化为基于 MySQL 和 Django 的可视数据库，允许通过标签、地理位置等过滤。
- 理论分析: WBHB 收录的引用揭示了女性在出版网络各节点的存在，特别是“不可见的劳动”（如转录、校对、家庭经营）。这种存在曾隐蔽且不被识别的程度并非其不公平法的程度 że 其次，通过分析女性书目，我们如何使边缘化主体重新显现。
- 数字保存作为行动: 将这些引用数据可视化是女性主义的恢复工作，它不仅记录文本，也记录了学术界的持续性推进，挑战了以格雷(Bowers,Tanselle)为代表的传统资格主义“真正意义上的书目主义”。

## ⑤核心观点
数字枚举书目不仅是工具，更是女性主义恢复行动，能够揭示书籍史中长期被“沉默”或“边缘化”的女性劳动与知识贡献；书目数据呈交叉网络化结构，并提供包容性元数据体系，以拓展书籍史的定义范围。

## ⑥知识点清单
- 数字枚举书目 (Digital Enumerative Bibliography): 使用关系数据库构建书目，支持地理、语言、时期等维度的元数据，以支持新的研究查询。[页码：1]
- 女性书籍史复兴 (Feminist Recovery in Book History): 通过系统收集二手引用，揭示被传统书籍史（如勒文模型）忽视的女性参与者的广泛存在。[页码：1,6]
- WBHB 数据库架构: 包含 1,550 条引文，采用 MySQL 后端与 Django 前端，具备过滤标签（性别、年代、地区、亚专业）。[页码：2]
- 不可见的劳动 (Invisible Labor): 女性在刻板与再版书籍、家庭作坊工作为不留下（如留名版权页的马克在印刷厂、女邮务员司标左，而是藏身于信纸回乡作中的劳动。[页码：6]
- 书目作为女性主义行动: 整理学术参考文献并非纯粹个体努力，而是一种“将过去写入历史记录”的女性主义行为，将整合动态证据，在可见化无依据博的全量（page 9）重构贡献档案库绩言主体与其学术史脉络。[页码：9]

## ⑦方法
- 定量分析：统计与时间序列分析：利用数据库中的元数据进行可视化映射。
- 定性/阐释性分析：对引用的元数据标签（如'LGBTQ+'，'indigeneity'）进行大量分发、及用户界面。

## ⑧对设计实践启示
- 数字遗产开发：设计理念可参考 WBHB 的“标签化收集与过滤”机制，即宽泛采集、细粒度分类，以保护边缘化知识。
- 交互设计：探索“如何使得隐性知识显性化”的原则，界面设计应支持多维度的元数据组合过滤。
- 记忆与时间线可视化：学习抛弃传统线性目录（其居累 及高结构化分级）转向网络状或多维交叉检索体系。

## ⑨原文摘录
- > Building the Women in Book History Bibliography, or Digital Enumerative Bibliography as Preservation of Feminist Labor.
  —— 逐字引自 VLM+OCR 文本 page-0001.png
- > This article articulates a digital adaptation of enumerative bibliography and argues for its recuperative potential in feminist literary history.
  —— 逐字引自 VLM+OCR 文本 page-0001.png
- > Digital enumerative bibliography uses bibliographical structures within a relational database that allows researchers to track more relevant metadata such as geographical location of subject matter, language, and time period.
  —— 逐字引自 VLM+OCR 文本 page-0001.png

## ⑩与库内文献的关系
- **885 → 100**（提出阐释）：分析稿⑩节建立的主题关系，指向库内有效 ID 100；依据见该节题名说明。
- **885 → 101**（提出阐释）：分析稿⑩节建立的主题关系，指向库内有效 ID 101；依据见该节题名说明。
- **885 → 102**（提出阐释）：分析稿⑩节建立的主题关系，指向库内有效 ID 102；依据见该节题名说明。

## ⑪局限与延伸
局限性在于研究主要聚焦于早期现代社会（如伊丽莎白时期/近代早期）及英美语境下的文字与印刷物，虽涉及广泛但深度可能受限（如图片/视觉媒介研究可能不足）。可扩展方向包括扩展至非西方书籍史，或引入数字人文技术进一步挖掘与元数据关联的复杂社会网络图谱。
