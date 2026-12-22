# 设计类知识积累

> 彭昕设计知识库的**主文库**。每个条目一个文件夹，统一命名 `<序号>_<中文短题>`，内含：
> - `README.md` —— 文献分析报告（文献信息 / 文章结构 / 内容概要 / 核心重点 / 知识点清单）
> - `original.pdf` —— PDF 源文件（公有领域或开放获取，可在本库内合规留存）
> - `source.md` —— 解析全文（**第 32 批 572—597 为 PyMuPDF 版面感知词级重建 v6 ＋ 扫描件自带 OCR 文本层**，非 VLM；2026-11-10 至第 31 批为 MinerU VLM 高精度解析稿；更早为 PDF 文本层直读 / IA 官方 OCR。见下方受阻说明第 1 条）
> - `source_ocr.txt` / `chapters/` —— 仅部分条目有（原始 OCR 文本 / 分章正文）
>
> 入库原则：**先查重、再入库、一文献一目录**；PDF 与解析全文、分析报告三者同目录，便于对照复核。
>
> 模板统一进度：**597 / 597** 条目已具备 11 节标准模板。第 32 批（572—597）25 篇于 2026-12-05 全部按 11 节模板新写，并逐篇完成三段式引文核验；此前 505—558 已于各轮补齐（105—144 先后完成结构规范化，原「延伸与关联」改为「与库内文献的关系」、「局限与可商榷之处」独立为「局限与延伸」、「解析与来源」降为附录；2026-11-15 重写 62—80、84 薄占位稿与 01—17、81—83 五节条目；2026-11-16 重写 18—37 共 20 个五节格式条目；2026-11-25 重写 42—61 共 20 个五节格式条目）；仅 39—41 共 3 项仍为五节格式（均为 2025 年新刊论文、解析文本仅摘要，待开放全文后重写；38 号已于 2026-11-29 重写为标准 11 节）。

> **⚠️ 第 32 批（572—597）受阻事项说明（须与报告一并引用）**
>
> 1. **VLM 高精度解析未能启用。** 用户要求"强制使用高精度解析（VLM）并启动 OCR"。第 32 批执行时 MinerU API v4 云端 VLM 网关不可用，实际实现为 **PyMuPDF 版面感知词级重建 v6**（`get_text("words")` 取词 → 按 block/line 归行 → y 中心聚行 → dict 层对齐字号；页眉页脚按 `y0 < H*0.085` 或 `y0 > H*0.93` 剔除，并辅以跨页高频行判别）＋ **扫描件自带 OCR 文本层**。因此本轮**不具备 VLM 词集 F1 互校**这一质量指标，改以三段式引文核验作为唯一机械闸门。该差异已写入 25 篇各自的「局限与延伸」节，未作模糊处理。
> 2. **"百度网盘彭昕知识库"无法直传。** 本环境无百度网盘写入通道，全部产物（PDF、解析全文、章节切分、分析报告）留存于本地流水线目录，并同步投放至本 GitHub 仓库对应目录，作为可公开核验的替代留存点。
> 3. **OCR 质量极不均衡，直接影响引文策略。** 全批解析量自 595（1,050,642 字符）至 596（14,183 字符）相差七十余倍，质量差异同样悬殊：**最好者**为 583、588（Chevreul 两书，词序完整、仅逐词分行，归一空白后整句即命中）、586、587（Ward、Facey，仅有行末软连字符残留）、582（Umpleby，词序完整但分行过度，字符数虚增）；**最差者**为 595（1,050,642 字符）、594（720,770 字符）、590（362,828 字符），呈重度碎片化，出现**块级词序坍缩**（一行被拆为 1—3 词碎片，重建时未复原语序），此类篇目直接引文数量少、重述比例高；596（14,183 字符）则属"原文本身即无文句"的厂商图录体裁，属体裁性而非解析性限制。凡此均在各篇第九节「引文核验注」中逐条标注。**「解析字符数」不可直接当作信息量或质量的代理指标**——582 的 349,642 字符中，相当比例是逐词分行造成的重复空白，其实际正文量低于字符数所暗示者。
> 4. **图版图形不可读取。** 25 篇中多数为图版密集文献（如 575 迈耶 335 个章节单元、595 图号逾 290 幅、596 产品号逾 500 个、597 光刻版 141 幅），OCR 仅能捕获图题与标注，图形本体的造型描述均依据图题与正文说明作间接推断，未作图像核验。

## 一、总览

| 分类 | 序号 | 数量 |
|---|---|---|
| 设计经典著作（19 世纪—20 世纪初，公有领域） | 01—04、08—10、12—17、32—38、60—61、81—84、97—104、117—124、141—144、445—456、465—558、**572—597** | 178 |
| 设计史与设计研究论文（开放获取） | 05—07、11、18—31、39—59、62—80、85—96、105—116、125—140、145—204、205—224、225—244、245—264、265—284、285—304、305—324、325—344、345—364、365—384、385—404、405—424、425—444、457—464 | 406 |
| 待补书目登记（在版／待合规评估，无全文） | 559—571 | 13 |
| **合计** | 01—622 | **622** |

**第 32 批（572—597）主题分布**

| 主题分类 | 序号 | 数量 |
|---|---|---|
| 工艺美术通论 | 572—577、589、590 | 8 |
| 印刷与书籍 | 578—581 | 4 |
| 纺织服饰 | 582—585 | 4 |
| 建筑与室内 | 586—588 | 3 |
| 陶瓷玻璃 | 591—594 | 4 |
| 金属工艺 | 595—597 | 3 |
| **合计** | | **25** |

- 已有 PDF 源文件的条目：**568 / 597**（除 04、35、39—41、559—571 外全部齐备；04 卢斯《装饰与罪恶》因现代译本版权不收录 PDF，35《两条道路》取得扫描件仅 21 页且缺正文、待换源，39—41 为 2025 年新刊论文，559—571 为待补书目登记）；572—597 共 25 项目录均含 `original.pdf`、`source.md`、`chapters/`、`分析报告.md`、`parse_report.json`、`README.md` 六件套

## 二、文献清单（按序号）

| # | 题名（中文） | 原文题名 | 作者 | 年份/出处 | PDF | 分析 |
|---|---|---|---|---|---|---|
| 01 | 建筑十书 | The Ten Books on Architecture | 维特鲁威 Vitruvius | 约前 30—前 15 年 / Gutenberg #20239 | — | ✅ |
| 02 | 建筑的七盏明灯 | The Seven Lamps of Architecture | 约翰·罗斯金 | 1849 / Gutenberg | — | ✅ |
| 03 | 高层办公建筑的艺术考量 | The Tall Office Building Artistically Considered | 路易斯·沙利文 | 1896 | — | ✅ |
| 04 | 装饰与罪恶 | Ornament und Verbrechen | 阿道夫·卢斯 | 1908 | — | ✅ |
| 05 | 1949—1966 年中国陶瓷产品设计与国家形象 | — | — | 中国近现代设计史研究 | ✅ | ✅ |
| 06 | 全球化时代的国别设计史 | Designing Worlds | — | 设计史方法论 | ✅ | ✅ |
| 07 | 包豪斯与"总体艺术品"理想的再评价 | Art, Design and Modernity | — | Open Arts Journal | ✅ | ✅ |
| 08 | 有闲阶级论 | The Theory of the Leisure Class | 托斯丹·凡勃伦 | 1899 | — | ✅ |
| 09 | 艺术与手工艺论文集 | Arts and Crafts Essays | 莫里斯等 | 1893 | — | ✅ |
| 10 | 装饰的语法 | The Grammar of Ornament | 欧文·琼斯 | 1856 | — | ✅ |
| 11 | 设计史通史课中的"有用性"重构 | Teaching the Reluctant Room | Terri Weissman | AIS/Design Vol.13 No.24 (2026) | ✅ | ✅ |
| 12 | 设计手册 | Manual of Design | Richard Redgrave | 1876 | ✅ | ✅ |
| 13 | 家居品味建言 | Hints on Household Taste | Charles L. Eastlake | 1868/1877 | ✅ | ✅ |
| 14 | 住宅装饰 | The Decoration of Houses | Edith Wharton & Ogden Codman | 1897 | ✅ | ✅ |
| 15 | 工匠住宅 | Craftsman Homes | Gustav Stickley | 1909 | ✅ | ✅ |
| 16 | 日本陶瓷艺术 | Keramic Art of Japan | G. A. Audsley & J. L. Bowes | 1881 | ✅ | ✅ |
| 17 | 建筑色彩装饰 | Colour Decoration of Architecture | James Ward | 1913 | ✅ | ✅ |
| 18 | 以新意延长产品寿命：认知价值九策略 | Longevity through Novelty | Sun, Granato, Mugge | IJDesign 20(2) 2026 | ✅ | ✅ |
| 19 | 交互技术设计的关系性（ARA 模型） | Dynamic, Situated and Reciprocal | Honauer 等 | IJDesign 20(2) 2026 | ✅ | ✅ |
| 20 | 照护者体验框架与包容性游乐场 | Designing for Caregivers | Zhao 等（港理工） | IJDesign 20(2) 2026 | ✅ | ✅ |
| 21 | 汽车内饰设计保护（AIDC 分类） | Design Protection for Automotive Interiors | Yoon & Kim | IJDesign 20(2) 2026 | ✅ | ✅ |
| 22 | Datarium：个人数据的插画化追踪 | Design and Field Trial of Datarium | Jang 等 | IJDesign 20(2) 2026 | ✅ | ✅ |
| 23 | 愉悦型产品服务系统设计原则 | Towards Design Principles to Design Convivial PSS | Ploos van Amstel 等 | IJDesign 20(2) 2026 | ✅ | ✅ |
| 24 | 情绪作为手段而非目的 | Mood as a Means Versus an End | Peng 等 | IJDesign 20(1) 2026 | ✅ | ✅ |
| 25 | 黑暗带来光明：疗愈体验设计 | When Darkness Brings Light | Kim 等 | IJDesign 20(1) 2026 | ✅ | ✅ |
| 26 | 会磨损的产品：微塑料与材料设计 | Products That Wear | Bos 等 | IJDesign 20(1) 2026 | ✅ | ✅ |
| 27 | "变形者"：AI 争议的参与式评估 | The Shape-Shifter | Gobbo 等 | IJDesign 20(1) 2026 | ✅ | ✅ |
| 28 | 设计"智能的美学" | Designing Aesthetics of Intelligence | Stephan Wensveen | IJDesign 20(1) 2026 | ✅ | ✅ |
| 29 | 多形态纺织品的日常体验 | Exploring Everyday Experiences of a MMTF Artifact | Buso 等 | IJDesign 19(3) 2025 | ✅ | ✅ |
| 30 | 生长的镶嵌：跨学科协商与寻路 | Growing Tessellations | Mahler & Barati | IJDesign 19(3) 2025 | ✅ | ✅ |
| 31 | 社区小店的触点设计 | Touchpoint Design for Local Shops | Woo & Nam | IJDesign 19(3) 2025 | ✅ | ✅ |
| 32 | 装饰设计原理 | Principles of Decorative Design | 克里斯托弗·德雷瑟 | 1873 | — | ✅ |
| 33 | 设计的基础 | Basis of Design | 沃尔特·克莱恩 | 1898/1920 IA 公版扫描 | ✅ | ✅ |
| 34 | 线与形 | Line and Form | 沃尔特·克莱恩 | 1900 | — | ✅ |
| 35 | 两条道路 | The Two Paths | 约翰·罗斯金 | 1859 | — | ✅ |
| 36 | 茶之书 | The Book of Tea | 冈仓天心 | 1906 | — | ✅ |
| 37 | 艺术的希望与恐惧 | Hopes and Fears for Art | 威廉·莫里斯 | 1882 | — | ✅ |
| 38 | 漫话古典家具 | Chats on Old Furniture | 亚瑟·海登 | 1905 | — | ✅ |
| 39 | 艺术史与设计史方法论 | — | Goulao | 2025 | — | ✅ |
| 40 | 设计主体的历史演变 | — | 葛彦名 | 2025 | — | ✅ |
| 41 | 设计史与材料生态 | — | Fallan | 2025 | — | ✅ |
| 42 | 设计赋能公共部门转型的未知旅程 | Destination Unknown: Navigating the Messy Journey of Design-Enabling Transformation | IJDesign 作者组 | IJDesign 19(3) 2025 | ✅ | ✅ |
| 43 | 理论即设计材料 | Theory as Design Material | IJDesign 作者组 | IJDesign 19(2) 2025 | ✅ | ✅ |
| 44 | 物件的人格与自我状态 | My Helpful Laptop and its Bossy Calendar | IJDesign 作者组 | IJDesign 19(2) 2025 | ✅ | ✅ |
| 45 | 重新发明日常通勤 | Re-inventing the Daily Commute | IJDesign 作者组 | IJDesign 19(2) 2025 | ✅ | ✅ |
| 46 | 儿童参与的规范创意引导设计 | Let the Right One In | IJDesign 作者组 | IJDesign 19(2) 2025 | ✅ | ✅ |
| 47 | 从想法到变革的设计实践 | From Ideas to Change | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 48 | 智能服装的身体世界关系 | SEPA: A Framework… Smart Clothing | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 49 | 设计型制作与青少年发展 | Making for One Another | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 50 | 儿童故事中的嗅觉设计 | Research-based Design Principles… Olfaction | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 51 | 工业车间的自发设计 | Spontaneous Design in Industrial Shopfloors | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 52 | 面向设计师的系统动力学 | Framing System Dynamics for Designers | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 53 | 支持物品舍弃的设计机会 | Why Your Storage is Always Full | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 54 | 交互装置缓解依恋焦虑 | Mitigating Negative Emotions in Anxious Attachment | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 55 | 表情符号与健康信息设计 | Visual-Textual Integration: Emoji as a Supplement | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 56 | 多物种互动的活体人造物 | Designing Living Artefacts for Multispecies Interactions | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 57 | 维修的价值共创 | Redefining Repair as a Value Co-Creation Process | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 58 | 激发维修意愿的设计 | Sparking the Repair "Can-Do" Attitude | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 59 | 自下而上城市营造的集体赋权 | Designing Collective Empowerment… City-Making | IJDesign 作者组 | IJDesign 开放获取 | ✅ | ✅ |
| 60 | 现代绘画 | Modern Painting | 乔治·穆尔 George Moore | 1893/1898 / IA 公版 | ✅ | ✅ |
| 61 | 历史装饰纹样手册 | A Manual of Historic Ornament | 理查德·格拉齐尔 | 1906 / IA 公版 | ✅ | ✅ |
| 62 | 算法错误中的生活：残障赛博格视角看 AI | Living in an Algorithmic Error A Disabled Cyborg Perspective on AI | Forlano | Vol.20 No.1 | ✅ | ✅ |
| 63 | 知识图谱化：多元公正共创的用户研究 | Knowledge Mapping User Research for Plural, Just, and Equitable Co-Creation Interface Design | Bhan、Tedjokusumo | Vol.19 No.3 | ✅ | ✅ |
| 64 | 从技术支持到终身学习：市政数字支持服务重思 | From Technical Support to Lifelong Learning Reconsidering the Role of Municipal Digital Support Services for Older Adults | Eskola、Ylipulli | Vol.19 No.3 | ✅ | ✅ |
| 65 | 以厌恶情绪引导健康饮食行为设计 | Enhancing Desirable Food Behaviors by Increasing or Decreasing Disgust Designing and Testing Infographics | Schifferstein、Lemke、Vegt | Vol.17 No.3 | ✅ | ✅ |
| 66 | 服务蓝图助力以人为本的 AI 协作 | Service Blueprinting for Better Collaboration in Human-Centric AI The Design of a Digital Scribe for Orthopedic Consultations | Magyari、Secomandi | Vol.17 No.3 | ✅ | ✅ |
| 67 | 照护内容的细致策展：科技辅助家庭照护 | Careful Curation of Care Content A Case Study of a Technology-Supported Atrial Fibrillation Outpatient Clinic | Noortman、Burghoorn、Lovei、Jansen、Deckers、Vermeer、Vinck-de Gre | Vol.17 No.3 | ✅ | ✅ |
| 68 | JourneyBot：聊天机器人驱动的交互可视化 | JourneyBot Designing a Chatbot-driven Interactive Visualization Tool for Design Research | Hwang、Kim | Vol.17 No.3 | ✅ | ✅ |
| 69 | 视觉 AI 设计教育中的体验式思辨 | Experiential Speculation in Vision-Based AI Design Education Designing Conventional and Progressive AI Futures | Huang、Wensveen、Funk | Vol.17 No.2 | ✅ | ✅ |
| 70 | 数据驱动的设计方法：患者就医旅程研究 | Advancing Design Approaches through Data-Driven Techniques Patient Community Journey Mapping Using Online Stories and Machine Learning | Jung、Kim、Peters、Snelders、Kleinsmann | Vol.17 No.2 | ✅ | ✅ |
| 71 | 豪华驾驶体验的目标设计考量 | Targeting a Luxury Driver Experience Design Considerations for Automotive HMI and Interiors | Yardım、Pedgley | Vol.17 No.2 | ✅ | ✅ |
| 72 | 邀请式音乐播放器：主动性缺失情境设计 | The Inviting Music Player A Case Study on Design for Loss of Initiative in Dementia | Wesselink、Ludden、Hettinga、Eggen | Vol.17 No.2 | ✅ | ✅ |
| 73 | 共情共创画布：多利益相关者支持工具 | The Empathic Co-Design Canvas A Tool for Supporting Multi-Stakeholder Co-Design Processes | Smeenk | Vol.17 No.2 | ✅ | ✅ |
| 74 | 与老年人情境共创：减少不良饮酒案例 | Scenario-based Co-design with Older Adults A Design Case on Decreasing Loneliness | Tunc、Nijboer、Ludden、van Velsen、Tabak | Vol.17 No.2 | ✅ | ✅ |
| 75 | 博的故事：生成式日记探索共享出行 | The Story of Beau Exploring the Potential of Generative Diaries in Shaping Social Perceptions of Robots | Cho、Nam | Vol.17 No.1 | ✅ | ✅ |
| 76 | 政府设计能力图谱：雇员评估工具 | Mapping Design Capability of Governments A Tool for Government Employees’ Collective Reflection | Yeo、Lee、Yen | Vol.17 No.1 | ✅ | ✅ |
| 77 | 技术卡片：畅想数字未来的设计游戏 | Technology Cards A Design Game for Navigating in a Future of Digital Technologies | Ernstsen、Thuesen、Mossing、Brinck、Maier | Vol.17 No.1 | ✅ | ✅ |
| 78 | deformTable：创意变形桌面长期田野研究 | deformTable A Design Inquiry and Long-Term Field Study into Creative and Contingent Appropriations of a Shape-Changing Artifact | Zhong、Wakkary、Chen、Oogjes | Vol.17 No.1 | ✅ | ✅ |
| 79 | 平凡无奇的增强：忙碌从业者的环境计算 | Unremarkable Augmentation in Busy Practitioners’ Surrounding Exploring Peripheral Interaction with Teachers and Nurses | An、Bakker、Cabral Guerra、van Bentum、Eggen | Vol.17 No.1 | ✅ | ✅ |
| 80 | 重述过去：数字叙事赋能原住民青年 | Designing to Restory the Past Storytelling for Empowerment through a Digital Archive | Nordin、Almeida、Wiberg | Vol.17 No.1 | ✅ | ✅ |
| 81 | 建筑、神秘主义与神话 | Architecture, Mysticism and Myth | W. R. Lethaby | 1892 / IA 公版 | ✅ | ✅ |
| 82 | 自然与装饰 | Nature in Ornament | Lewis F. Day | 1892 / IA 公版 | ✅ | ✅ |
| 83 | 哥特复兴史 | A History of the Gothic Revival | Charles L. Eastlake | 1872 / IA 公版 | ✅ | ✅ |
| 84 | 对比 | Contrasts, or a Parallel between the Noble Edifices | A. W. N. Pugin | 1836 / IA 公版 | ✅ | ✅ |
| 85 | 积极设计：主观幸福感的设计框架 | Positive Design: An Introduction to Design for Subjective Well-Being | Desmet、Pohlmeyer | IJDesign 7(3) 2013 | ✅ | ✅ |
| 86 | 消费者—产品依恋：测量与设计启示 | Consumer-Product Attachment: Measurement and Design Implications | Schifferstein、Zwartkruis-Pelgrim | IJDesign 2(3) 2008 | ✅ | ✅ |
| 87 | 设计为何需要博士研究 | Why Do We Need Doctoral Study in Design? | Meredith Davis | IJDesign 2(3) 2008 | ✅ | ✅ |
| 88 | 交互设计中的时间形式 | Temporal Form in Interaction Design | Vallgårda、Winther、Mørch、Vizer | IJDesign 9(3) 2015 | ✅ | ✅ |
| 89 | 超越人类中心的设计：向园艺学习 | Towards More-Than-Human-Centred Design: Learning from Gardening | Poikolainen Rosén、Normark、Wiberg | IJDesign 16(3) 2022 | ✅ | ✅ |
| 90 | 抗辩权：修复与算法决策系统的交互 | The Right to Contestation: Towards Repairing Our Interactions with Algorithmic Decision Systems | Collins、Redström、Rozendaal | IJDesign 18(1) 2024 | ✅ | ✅ |
| 91 | 新手与专家设计师的过程行为 | Behaviors of Novice and Expert Designers in the Design Process | Chen、Chen、Yang | IJDesign 16(3) 2022 | ✅ | ✅ |
| 92 | 品味的社会区隔与跨品类设计风格 | Using Social Distinctions in Taste for Analysing Design Styles | Snelders、Mugge、Huinink | IJDesign 8(3) 2014 | ✅ | ✅ |
| 93 | 消费者如何感知产品外观：三种属性 | How Consumers Perceive Product Appearance | Blijlevens、Creusen、Schoormans | IJDesign 3(3) 2009 | ✅ | ✅ |
| 94 | 中国设计的应用层级：创新金字塔 | Understanding Design Utilizations in China | Cheng、de Bont | IJDesign 16(3) 2022 | ✅ | ✅ |
| 95 | 灯心草编织：手工艺—设计协作 | Weaving with Rush: Craft-Design Collaborations | Fang-Wu Tung | IJDesign 6(3) 2012 | ✅ | ✅ |
| 96 | 意义与愉悦的时刻：体验设计与幸福 | Designing Moments of Meaning and Pleasure | Hassenzahl 等 | IJDesign 7(3) 2013 | ✅ | ✅ |
| 97 | 中国装饰纹样图例 | Examples of Chinese Ornament | Owen Jones | 1867 / IA 公版 | ✅ | ✅ |
| 98 | 日本装饰与设计语法 | A Grammar of Japanese Ornament and Design | Thomas Cutler | 1880 / IA 公版 | ✅ | ✅ |
| 99 | 装饰设计的艺术 | The Art of Decorative Design | Christopher Dresser | 1862 / IA 公版 | ✅ | ✅ |
| 100 | 多彩装饰 | Polychromatic Ornament | Auguste Racinet | 1873 / IA 公版 | ✅ | ✅ |
| 101 | 装饰风格图典 | Styles of Ornament | Alexander Speltz | 1906 / IA 公版 | ✅ | ✅ |
| 102 | 色彩和谐与对比原理 | The Principles of Harmony and Contrast of Colours | M. E. Chevreul | 1839 / IA 公版 | ✅ | ✅ |
| 103 | 日本：建筑、艺术与工艺制造 | Japan: Its Architecture, Art, and Art Manufactures | Christopher Dresser | 1882 / IA 公版 | ✅ | ✅ |
| 104 | 日本装饰艺术 | The Ornamental Arts of Japan | G. A. Audsley | 1882 / IA 公版 | ✅ | ✅ |
| 105 | 与公共部门一起设计什么：解构服务设计交付物 | What do We Design with the Public Sector? Disentangling Service Design Deliverables in Education | Solsona Caba、Čaić、Mattelmäki | IJDesign 19(2) 2025 | ✅ | ✅ |
| 106 | 促成关系性适应：翻转公共服务剧本 | Enabling Relational Adaptation: Flipping the Script in Public Service Design | Hay、Vink、Sangiorgi | IJDesign 18(3) 2024 | ✅ | ✅ |
| 107 | 再协商与维护：公共部门创新实验室的互动 | Renegotiation and Maintenance: Conceptualizing Interactions of a Public Sector Innovation Lab | María Ferreira | IJDesign 18(3) 2024 | ✅ | ✅ |
| 108 | 稳定地方政府中的设计实践 | Stabilizing Design Practices in Local Government | Kim、van der Bijl-Brouwer、Mulder、Lloyd | IJDesign 18(3) 2024 | ✅ | ✅ |
| 109 | 公共图书馆与企业协作做数字服务的四策略 | Public Libraries and Digital Service Development | Ehrenberg、Hergatacorzian、Keinonen | IJDesign 18(3) 2024 | ✅ | ✅ |
| 110 | 公共部门设计效能：中国常代村未来乡村 | Public Sector Design Efficacy in Rural Development | Su、Ji、Su、Chen | IJDesign 18(3) 2024 | ✅ | ✅ |
| 111 | 制度建构作为行动：草根与政府之间 | Institutioning as Action: Mediating Grassroots Labor and Government Work | Huybrechts 等 | IJDesign 18(3) 2024 | ✅ | ✅ |
| 112 | 对抗性布置：环境治理中的异见设计 | Agonistic Arrangements: Design for Dissensus in Environmental Governance | Akshita Sivakumar | IJDesign 18(3) 2024 | ✅ | ✅ |
| 113 | 数据饥饿的家：后人类中心生成式框架 | The Data Hungry Home: A Post-Anthropocentric and Generative Design Framework | Lee-Smith、Ross、Wilson、Tso 等 | IJDesign 18(2) 2024 | ✅ | ✅ |
| 114 | 一把尺子量不了所有人：智障人士参与数字设计 | One Size Does Not Fit All—Facilitating Participation of People with Intellectual Disability | Safari、Wass、Thygesen | IJDesign 18(1) 2024 | ✅ | ✅ |
| 115 | 安全鞋的超个性化：机会与风险 | Ultra-Personalization of Safety Footwear | Mironcika、Frens、Wensveen | IJDesign 18(1) 2024 | ✅ | ✅ |
| 116 | 与公民一起做未来：韩国国立美术馆转型 | Participatory Futuring with Citizens … National Art Museum in Korea | Lee、Han、Kwak、Park-Lee | IJDesign 18(1) 2024 | ✅ | ✅ |
| 117 | 新旧字母表 | Alphabets Old and New | Lewis F. Day | 1910 / IA 公版 | ✅ | ✅ |
| 118 | 图案设计：几何骨架与重复 | Pattern Design | Lewis F. Day | 1903 / IA 公版 | ✅ | ✅ |
| 119 | 窗：彩绘与镶嵌玻璃 | Windows: A Book About Stained and Painted Glass | Lewis F. Day | 1909 / IA 公版 | ✅ | ✅ |
| 120 | 书写、照明与字体 | Writing & Illuminating, & Lettering | Edward Johnston | 1906 / IA 公版 | ✅ | ✅ |
| 121 | 家具史（含挂毯与织物） | A History of Furniture | Albert Jacquemart | 1878 / IA 公版 | ✅ | ✅ |
| 122 | 织物设计中的色彩 | Colour in Woven Design | Roberts Beaumont | 1890 / IA 公版 | ✅ | ✅ |
| 123 | 木刻史 | A History of Wood-Engraving | George E. Woodberry | 1883 / IA 公版 | ✅ | ✅ |
| 124 | 早期插图本 | Early Illustrated Books | Alfred W. Pollard | 1893 / IA 公版 | ✅ | ✅ |
| 125 | 公共部门设计的关系性转向 | Rethinking Design in the Public Sector: A Relational Turn | Suzan Boztepe 等 | IJDesign 18(3) 2024 | ✅ | ✅ |
| 126 | 图标的政治化 | Politicizing the Pictogram: Participatory Design Approaches within Indigenous Community Communication | Nathaly Carolina Pinto 等 | IJDesign 18(1) 2024 | ✅ | ✅ |
| 127 | 数据增强设计 | Data-Enhanced Design: Engaging Designers in Exploratory Sensemaking with Multimodal Data | Katerina Gorkovenko 等 | IJDesign 17(3) 2023 | ✅ | ✅ |
| 128 | 我爱它，却永不用 | I Love It, I'll Never Use It: Exploring Factors of Product Attachment and Their Effects on Sustainable Product Usage Behaviors | Michael Christopher Kowalski 等 | IJDesign 16(3) 2022 | ✅ | ✅ |
| 129 | 3D 打印机与创客的复合意向性 | Exploring the Composite Intentionality of 3D Printers and Makers in Digital Fabrication | Sowmya Somanath 等 | IJDesign 16(3) 2022 | ✅ | ✅ |
| 130 | Grippy：压力管理中的人—穿戴伙伴关系 | Get a Grip on Stress with Grippy! A Field Study to Understand Human-Wearable Partnerships in Stress Management | Xueliang Sean Li 等 | IJDesign 16(3) 2022 | ✅ | ✅ |
| 131 | 张力与释放 | Tension-and-Release: A Design Principle for Dynamic Materials | Amy Winters 等 | IJDesign 16(2) 2022 | ✅ | ✅ |
| 132 | 可听警报设计框架 | Design Framework for Audible Alarms: A Multidisciplinary and Integrated Approach | Rosana Sanz-Segura 等 | IJDesign 16(2) 2022 | ✅ | ✅ |
| 133 | 设计资本 | Design Capital: Unearthing the Design Capabilities of Community Groups | Katerina Alexiou 等 | IJDesign 16(2) 2022 | ✅ | ✅ |
| 134 | 设计实践中的伦理参与与表达 | Engagements and Articulations of Ethics in Design Practice | Christian Dindler 等 | IJDesign 16(2) 2022 | ✅ | ✅ |
| 135 | 活体人工物的可栖居性 | Habitabilities of Living Artefacts: A Taxonomy of Digital Tools for Biodesign | Jiwei Zhou 等 | IJDesign 16(2) 2022 | ✅ | ✅ |
| 136 | 整合式共创 | Integrated Co-design: A Model for Co-designing with Multiple Stakeholder Groups from the 'Fuzzy' Front-end to Beyond Project Delivery | Jeremy Kerr 等 | IJDesign 16(2) 2022 | ✅ | ✅ |
| 137 | 人道主义创客空间中的边缘人群设计 | Design with and by Marginalized People in Humanitarian Makerspaces | Lucia Corsini 等 | IJDesign 16(2) 2022 | ✅ | ✅ |
| 138 | 与机器共居的艺术 | Arts of Living with Machines | Johan Redström | IJDesign 20(1) 2026 | ✅ | ✅ |
| 139 | 设计进入城市 | Design Enters the City: Requisites and Points of Friction in Deepening Public Sector Design | Antti Pirinen 等 | IJDesign 16(3) 2022 | ✅ | ✅ |
| 140 | 价值敏感设计生成 | Value-Sensitive Design Generation with Stakeholders for Perinatal Life Support Development | Juliette S. van Haren 等 | IJDesign 19(3) 2025 | ✅ | ✅ |
| 141 | 威尼斯之石（卷一：地基） | The Stones of Venice, Volume I: The Foundations | John Ruskin（约翰·罗斯金） | 1851 / IA 公版 | ✅ | ✅ |
| 142 | 图案剖析 | The Anatomy of Pattern | Lewis Foreman Day（刘易斯·福尔曼·戴） | 1887 / IA 公版 | ✅ | ✅ |
| 143 | 书的艺术 | The Art of the Book: A Review of Some Modern European and American Work | Bernard H. Newdigate（伯纳德·H·纽迪盖特） | 1938 / IA 公版 | ✅ | ✅ |
| 144 | 装饰分析 | An Analysis of Ornament: The Characteristics of Styles and an Introduction to the Study of the History of Ornament | Ralph Nicholson Wornum（拉尔夫·N·沃纳姆） | 1856 / IA 公版 | ✅ | ✅ |
| 145 | 产品体验框架 | Framework of Product Experience | Desmet、Hekkert | IJDesign 1(1) 2007 | ✅ | ✅ |
| 146 | 产品愉悦的二十五张面孔 | Faces of Product Pleasure: 25 Positive Emotions in Human-Product Interactions | Pieter M. A. Desmet | IJDesign 6(2) 2012 | ✅ | ✅ |
| 147 | 为厌恶、悲伤与其他愉悦而设计 | Ten Ways to Design for Disgust, Sadness, and Other Enjoyments | Fokkinga、Desmet | IJDesign 7(1) 2013 | ✅ | ✅ |
| 148 | 为情绪而设计：二十种基于活动的情绪调节机会 | Design for Mood: Twenty Activity-Based Opportunities to Design for Mood Regulation | Pieter M. A. Desmet | IJDesign 9(2) 2015 | ✅ | ✅ |
| 149 | 材料驱动设计（MDD） | Material Driven Design (MDD): A Method to Design for Material Experiences | Karana、Barati、Rognoli、Zeeuw van der Laan | IJDesign 9(2) 2015 | ✅ | ✅ |
| 150 | 动作的物质化：面向动作的数字交互设计 | Materializing Movement—Designing for Movement-based Digital Interaction | Hansen、Morrison | IJDesign 8(1) 2014 | ✅ | ✅ |
| 151 | 去物质世界中的实体交互 | Physical Interaction in a Dematerialized World | Van Campenhout、Frens、Overbeeke 等 | IJDesign 7(1) 2013 | ✅ | ✅ |
| 152 | 实用主义与设计思维 | Pragmatism and Design Thinking | Peter Dalsgaard | IJDesign 8(1) 2014 | ✅ | ✅ |
| 153 | 设计实践的本质及其对交互设计研究的启示 | The Nature of Design Practice and Implications for Interaction Design Research | Erik Stolterman | IJDesign 2(1) 2008 | ✅ | ✅ |
| 154 | 设计研究的历史与未来：从原型到互联之物 | Histories and Futures of Research through Design: From Prototypes to Connected Things | Elisa Giaccardi | IJDesign 13(3) 2019 | ✅ | ✅ |
| 155 | 转化性服务与转化设计 | Transformative Services and Transformation Design | Daniela Sangiorgi | IJDesign 5(1) 2010 | ✅ | ✅ |
| 156 | 以参与式行动研究推动服务设计的社会创新 | Service Design for Social Innovation through Participatory Action Research | Yang、Sung | IJDesign 10(1) 2016 | ✅ | ✅ |
| 157 | 行为改变设计作为可持续创新的驱动力 | Design for Behaviour Change as a Driver for Sustainable Innovation | Niedderer、Ludden、Clune 等 11 人 | IJDesign 10(2) 2016 | ✅ | ✅ |
| 158 | 行为设计空间的界定 | Defining the Behavioural Design Space | Bay Brix Nielsen、Daalhuizen、Cash | IJDesign 15(1) 2021 | ✅ | ✅ |
| 159 | 手上智慧：把工艺实践纳入设计研究 | Hands-on Intellect: Integrating Craft Practice into Design Research | Nithikul Nimkulrat | IJDesign 6(3) 2012 | ✅ | ✅ |
| 160 | 游牧实践：认识设计的后人类理论 | Nomadic Practices: A Posthuman Theory for Knowing Design | Ron Wakkary | IJDesign 14(3) 2020 | ✅ | ✅ |
| 161 | 共情还是包容：社会责任设计的对话路径 | Empathy or Inclusion: A Dialogical Approach to Socially Responsible Design | Cipolla、Bartholo | IJDesign 8(2) 2014 | ✅ | ✅ |
| 162 | 以设计创造经济价值 | Creating Economic Value by Design | John Heskett | IJDesign 3(1) 2009 | ✅ | ✅ |
| 163 | 超越感性工学：感性设计的解放 | Beyond Kansei Engineering: The Emancipation of Kansei Design | Pierre Lévy | IJDesign 7(2) 2013 | ✅ | ✅ |
| 164 | 交互—注意力连续体：交互设计中人的多种注意力水平 | The Interaction-Attention Continuum: Considering Various Levels of Human Attention in Interaction Design | Bakker、Niemantsverdriet | IJDesign 10(2) 2016 | ✅ | ✅ |
| 165 | 人—产品交互中的情绪评价模式 | Appraisal Patterns of Emotions in Human-Product Interaction | Demir、Desmet、Hekkert | IJDesign 3(2) 2009 | ✅ | ✅ |
| 166 | 为兴趣而设计 | Design for Interest: Exploratory Study on a Distinct Positive Emotion in Human-Product Interaction | Yoon、Desmet、Helm | IJDesign 6(2) 2012 | ✅ | ✅ |
| 167 | 情绪颗粒度：二十种心境类型学 | Mood Granularity for Design: Introducing a Holistic Typology of 20 Mood States | Xue、Desmet、Fokkinga | IJDesign 14(1) 2020 | ✅ | ✅ |
| 168 | 情绪颗粒度：七个设计机会 | When ‘Feeling Good’ is not Good Enough: Seven Key Opportunities for Emotional Granularity in Product Development | Yoon、Pohlmeyer、Desmet | IJDesign 10(3) 2016 | ✅ | ✅ |
| 169 | 产品声音的基础语义 | Basic Semantics of Product Sounds | Özcan、Egmond | IJDesign 6(2) 2012 | ✅ | ✅ |
| 170 | 产品声音的基本概念与类别 | Product Sounds: Basic Concepts and Categories | Özcan、Egmond、Jacobs | IJDesign 8(3) 2014 | ✅ | ✅ |
| 171 | 设计连续的声音交互 | Designing Continuous Sonic Interaction | Rocchesso、Polotti、Monache | IJDesign 3(3) 2009 | ✅ | ✅ |
| 172 | 声音设计的修辞策略 | Rhetorical Strategies for Sound Design and Auditory Display: A Case Study | Polotti、Lemaitre | IJDesign 7(2) 2013 | ✅ | ✅ |
| 173 | 触觉体验：网络零售的触感设计 | A Touching Experience: Designing for Touch Sensations in Online Retail Environments | Overmars、Poels | IJDesign 9(3) 2015 | ✅ | ✅ |
| 174 | 触觉感知与表面物理属性的关系 | Exploring Relationships between Touch Perception and Surface Physical Properties | Chen、Shao、Barnes、Childs、Henson | IJDesign 3(2) 2009 | ✅ | ✅ |
| 175 | 言语化产品体验的触觉面向 | Investigating the Haptic Aspects of Verbalised Product Experiences | Dagman、Karlsson、Wikström | IJDesign 4(3) 2010 | ✅ | ✅ |
| 176 | 远距接触中的情感价值 | It is so touching: Emotional Value in Distal Contact | Lenay | IJDesign 4(2) 2010 | ✅ | ✅ |
| 177 | 晚年厨房生活中的人因问题与应对策略 | Kitchen Living in Later Life: Exploring Ergonomic Problems, Coping Strategies and Design Solutions | Maguire、Peace、Nicolle、Marshall、Sims、Percival、Lawton | IJDesign 8(1) 2014 | ✅ | ✅ |
| 178 | 落后者即创新者：老年用户设计新服务 | Laggards as Innovators? Old Users as Designers of New Services & Service Systems | Essén、Östlund | IJDesign 5(3) 2011 | ✅ | ✅ |
| 179 | 适老设计中的污名威胁与诱发因素 | Stigma Threat in Design for Older Adults: Exploring Design Factors that Induce Stigma Perception | Li、Lee、Xu | IJDesign 14(1) 2020 | ✅ | ✅ |
| 180 | 阿尔茨海默病患者的游戏体验设计 | Play Experiences for People with Alzheimer's Disease | Anderiesen、Scherder、Goossens、Visch、Eggermont | IJDesign 9(2) 2015 | ✅ | ✅ |
| 181 | 白色的情绪特征与产品色彩设计 | The Emotional Characteristics of White for Applications of Product Color Design | Na、Suk | IJDesign 8(2) 2014 | ✅ | ✅ |
| 182 | 包装色彩和谐与消费者预期 | Package Design: Colour Harmony and Consumer Expectations | Wei、Ou、Luo、Hutchings | IJDesign 8(1) 2014 | ✅ | ✅ |
| 183 | 设计解题中的隐喻与创造力 | Metaphors in Design Problem Solving: Implications for Creativity | Casakin | IJDesign 1(2) 2007 | ✅ | ✅ |
| 184 | 创造力的建筑学：创意工作空间 | The Architecture of Creativity: Toward a Causal Theory of Creative Workspace Design | Thoring、Gonçalves、Mueller、Desmet、Badke-Schaub | IJDesign 15(2) 2021 | ✅ | ✅ |
| 185 | 尊严作为服务设计原则的四重解读 | A Study of Dignity as a Principle of Service Design | Miso Kim | IJDesign Vol.15 No.3, 2021 | ✅ | ✅ |
| 186 | 超越善意：服务设计师的权力素养框架 | Beyond Good Intentions: Towards a Power Literacy Framework for Service Designers | Maya Goodwill、Roy Bendor、Mieke van der Bijl-Brouwer | IJDesign Vol.15 No.3, 2021 | ✅ | ✅ |
| 187 | 社会结构作为服务设计材料：冰山框架 | Social Structures as Service Design Materials | Josina Vink、Kaisa Koskela-Huotari | IJDesign Vol.15 No.3, 2021 | ✅ | ✅ |
| 188 | 服务设计与系统变革：以人为中心的落地 | Service Design and Change of Systems | Mike C. Lin、Bobby L. Hughes、Mary K. Katica、Christi Dining-Zuber、Paul E. Plsek | IJDesign Vol.5 No.2, 2011 | ✅ | ✅ |
| 189 | 未定型智能复合材料的体验原型 | Prototyping Materials Experience | 巴哈雷·巴拉蒂、埃尔文·卡拉纳、保罗·海克特 | IJDesign Vol.13 No.2, 2019 | ✅ | ✅ |
| 190 | 拥抱材料表面瑕疵：五类来源与导则 | Embracing Material Surface Imperfections in Product Design | 欧文·佩德格利、巴哈尔·谢内尔、黛布拉·莉莉、本·布里金斯 | IJDesign Vol.12 No.3, 2018 | ✅ | ✅ |
| 191 | 毡制工作室里手作者与材料的协商 | Negotiation between the Maker and Material | 比尔格·梅尔韦·阿克塔什、玛丽特·梅凯莱 | IJDesign Vol.13 No.2, 2019 | ✅ | ✅ |
| 192 | 当材料会生长：菌丝体材料设计个案 | When the Material Grows | 埃尔文·卡拉纳、达维娜·布劳霍夫、埃里克-扬·胡尔廷克、塞雷娜·卡梅雷 | IJDesign Vol.12 No.2, 2018 | ✅ | ✅ |
| 193 | 从方法选择到跨域转译：参与式设计落地 | Getting Participatory Design Done | 安德烈亚·博特罗、桑普萨·许萨洛、辛迪·科塔拉、杰克·惠伦 | IJDesign Vol.14 No.2, 2020 | ✅ | ✅ |
| 194 | 柬埔寨边缘儿童参与式设计的障碍 | Participatory Design with Marginalized People in Developing Countries | 索菲亚·侯赛因、伊丽莎白·B-N·桑德斯、马丁·施泰纳特 | IJDesign Vol.6 No.2, 2012 | ✅ | ✅ |
| 195 | 公众、参与与于默奥食品储藏室 | Publics, Participation and the Making of Umeå Pantry | 阿迪蒂亚·帕瓦尔、约翰·雷德斯特伦 | IJDesign Vol.10 No.1, 2016 | ✅ | ✅ |
| 196 | 参与的质量：主体间性三重类型 | The Quality of Design Participation | 何国良、李欣琪 | IJDesign Vol.6 No.1, 2012 | ✅ | ✅ |
| 197 | 设计师在产品服务开发中嵌入社会价值 | The Role of Designers in Integrating Societal Value | Yoori Koo | IJDesign Vol.10 No.2, 2016 | ✅ | ✅ |
| 198 | 责任设计为何难在商业咨询业普及 | The Challenges Affecting the Uptake of Responsible Design | Vicky Lofthouse、Norman Stevenson | IJDesign Vol.15 No.2, 2021 | ✅ | ✅ |
| 199 | 技术、福祉与自由：乌托邦设计遗产 | Technology, Wellbeing, and Freedom: The Legacy of Utopian Design | Steven Dorrestijn、Peter-Paul Verbeek | IJDesign Vol.7 No.3, 2013 | ✅ | ✅ |
| 200 | 性别规范的视觉化：飓风搅拌机与海豚钻机 | Visualising Gender Norms in Design | Karin Ehrnberger、Minna Räsänen、Sara Ilstedt | IJDesign Vol.6 No.3, 2012 | ✅ | ✅ |
| 201 | 设计实践的建筑：组织学习框架 | An Architecture of Design Doing | Jaap Daalhuizen／Remco Timmer、Martijn van der Welie／Paul Gardien | IJDesign Vol.13 No.1, 2019 | ✅ | ✅ |
| 202 | 设计问责：研究如何纠缠理论与实践 | Design Accountability | Ilpo Koskinen／Peter Gall Krogh | IJDesign Vol.9 No.1, 2015 | ✅ | ✅ |
| 203 | 日常设计作为设计资源 | Everyday Design as a Design Resource | Hyangah Kim／Woohun Lee | IJDesign Vol.8 No.1, 2014 | ✅ | ✅ |
| 204 | 探究的工具：设计工具的性质与作用 | Instruments of Inquiry | Peter Dalsgaard | IJDesign Vol.11 No.1, 2017 | ✅ | ✅ |
| 205 | 产品隐喻生成中的源选择：显著性与相关性 | Source Selection in Product Metaphor Generation: The Effects of Salience and Relatedness | 娜兹莉·奇拉、保罗·海克特、瓦伦丁·维施 | IJDesign Vol.8 No.1, 2014 | ✅ | ✅ |
| 206 | 设计中的符号意义整合与消费者评价 | Symbolic Meaning Integration in Design and its Influence on Product and Brand Evaluation | 托马斯·范龙佩、阿德·普鲁因、彼得·蒂克 | IJDesign Vol.3 No.2, 2009 | ✅ | ✅ |
| 207 | 把人工物表征为媒介：设计意图与消费体验的建模 | Representing Artefacts as Media: Modelling the Relationship Between Designer Intent and Consumer Experience | 内森·克里利、安雅·迈尔、P·约翰·克拉克斯顿 | IJDesign Vol.2 No.3, 2008 | ✅ | ✅ |
| 208 | 智能家居系统像母亲：产品隐喻的风险与潜力 | Smart Home System is Like a Mother: The Potential and Risks of Using Product Metaphors to Influence Consumers' Comprehension of Really New Products | 程佩瑶、露丝·穆赫、塞斯·德邦特／代尔夫特理工大学／拉夫堡大学） | IJDesign Vol.13 No.3, 2019 | ✅ | ✅ |
| 209 | 假肢的审美吸引力与恐怖谷：个人特征的作用 | The Aesthetic Appeal of Prosthetic Limbs and the Uncanny Valley: The Role of Personal Characteristics in Attraction | 斯特凡尼娅·桑索尼、安德鲁·伍德豪斯、安格斯·麦克法迪恩、阿尔扬·布伊斯 | IJDesign Vol.9 No.1, 2015 | ✅ | ✅ |
| 210 | 情境如何左右产品判断：辅具作为消费品呈现 | The Influence of Context on Product Judgement – Presenting Assistive Products as Consumer Goods | 安娜·科雷亚·德·巴罗斯、卡洛斯·杜阿尔特、若泽·布拉斯·克鲁兹 | IJDesign Vol.5 No.3, 2011 | ✅ | ✅ |
| 211 | 智能手杖的可用性评估与设计导则 | Usability and Design Guidelines of Smart Canes for Users with Visual Impairments | 金成延、赵光洙 | IJDesign Vol.7 No.1, 2013 | ✅ | ✅ |
| 212 | 视障公交服务设计的复杂性：EyeBus 案例 | The Complexities of Transport Service Design for Visually Impaired People: Lessons from a Bus Commuting Service | 王丹阳、谢伟安、陈淑仪、唐玄辉 | IJDesign Vol.16 No.1, 2022 | ✅ | ✅ |
| 213 | 社会设计导论：界定、边界与三种变革理论 | Social Design: An Introduction | Dung-Sheng Chen 陈东升、Lu-Lin Cheng 郑陆霖、Caroline Hummels、Ilpo Koskinen | IJDesign Vol.10 No.1, 2016 | ✅ | ✅ |
| 214 | 乌托邦、分子式与社会学式社会设计 | Utopian, Molecular and Sociological Social Design | Ilpo Koskinen、Gordon Hush | IJDesign Vol.10 No.1, 2016 | ✅ | ✅ |
| 215 | 社会设计作为发展中国家创意装置：柬埔寨陶艺社区 | Social Design as a Creative Device in Developing Countries: The Case of a Handcraft Pottery Community in Cambodia | Lina Kang | IJDesign Vol.10 No.3, 2016 | ✅ | ✅ |
| 216 | 公共空间的边界：中国香港地铁的个案研究 | The Boundaries of Public Space: A Case Study of Hong Kong's Mass Transit Railway | Tianjiao Zhao、Kin Wai Michael Siu | IJDesign Vol.8 No.2, 2014 | ✅ | ✅ |
| 217 | 马来西亚政府网站的族群文化表征审计 | Political and Cultural Representation in Malaysian Websites | 董敏才、基思·罗伯逊 | IJDesign Vol.2 No.2, 2008 | ✅ | ✅ |
| 218 | 博茨瓦纳后殖民视角下的产品文化解码 | Product Analysis Based on Botswana's Postcolonial Socio-cultural Perspective | 里奇·莫阿洛西、韦斯娜·波波维奇、安妮·希克林-哈德森 | IJDesign Vol.1 No.2, 2007 | ✅ | ✅ |
| 219 | 中国台湾原住民文化特征的现代产品转译 | Transforming Taiwan Aboriginal Cultural Features into Modern Product Design: A Case Study of a Cross-cultural Product Design Model | 林荣泰 | IJDesign Vol.1 No.2, 2007 | ✅ | ✅ |
| 220 | 文化语境中的社会互动设计：中国台湾茶事 | Social Interaction Design in Cultural Context: A Case Study of a Traditional Social Activity | 黄可欣、邓怡莘 | IJDesign Vol.2 No.2, 2008 | ✅ | ✅ |
| 221 | 社交属性：校园场景中的儿童—机器人互动观察 | Social Attributes of Robotic Products: Observations of Child-Robot Interactions in a School Environment | Kwangmyung Oh、Myungsuk Kim | IJDesign Vol.4 No.1, 2010 | ✅ | ✅ |
| 222 | 美国语境中的隐私：对设计的若干启示 | Privacy in the United States: Some Implications for Design | Christena Nippert-Eng | IJDesign Vol.1 No.2, 2007 | ✅ | ✅ |
| 223 | 合理化暗黑模式：思辨扮演中的隐私 UX 设计过程 | Rationalizing Dark Patterns: Examining the Process of Designing Privacy UX Through Speculative Enactments | Lei Nelissen、Mathias Funk | IJDesign Vol.16 No.1, 2022 | ✅ | ✅ |
| 224 | Y 世代博客用户的信任诱发因素 | Trust Inducing Factors of Generation Y Blog-Users | Cara Colucci、Erin Cho | IJDesign Vol.8 No.3, 2014 | ✅ | ✅ |
| 225 | 可供性作为材料潜能：设计能为材料开发做什么 | Affordances as Materials Potential: What Design Can Do for Materials Development | 巴哈雷·巴拉蒂、埃尔文·卡拉纳 | IJDesign Vol.13 No.3, 2019 | ✅ | ✅ |
| 226 | 材料策略：探究计算机的材料属性 | A Material Strategy: Exploring Material Properties of Computers | 安娜·瓦尔高、托马斯·索科勒 | IJDesign Vol.4 No.3, 2010 | ✅ | ✅ |
| 227 | 用视觉触摸材料：建筑材料评估中视觉的支配 | Touching Materials Visually: About the Dominance of Vision in Building Material Assessment | 莉莎·瓦斯蒂尔斯、亨德里克·N·J·希弗斯坦、伊内·沃特斯、安·海利根 | IJDesign Vol.7 No.2, 2013 | ✅ | ✅ |
| 228 | 探索「非材料」：中介设计的不可见材料 | Exploring 'Immaterials': Mediating Design's Invisible Materials | 蒂莫·阿纳尔 | IJDesign Vol.8 No.2, 2014 | ✅ | ✅ |
| 229 | 新颖性及其维度对产品审美偏好的影响 | Effects of Novelty and Its Dimensions on Aesthetic Preference in Product Design | Wei-Ken Hung／Lin-Lin Chen | IJDesign Vol.6 No.2, 2012 | ✅ | ✅ |
| 230 | 可爱吗：婴儿图式在视觉产品设计中的效应 | Isn't It Cute: An Evolutionary Perspective of Baby-Schema Effects in Visual Product Designs | Linda Miesler／Helmut Leder／Andreas Herrmann | IJDesign Vol.5 No.3, 2011 | ✅ | ✅ |
| 231 | 交互设计美学的基础：重访形式与表达 | On the Foundations of Interaction Design Aesthetics: Revisiting the Notions of Form and Expression | Lars Hallnäs | IJDesign Vol.5 No.1, 2011 | ✅ | ✅ |
| 232 | 设计中的具身类型：产品意义与情感的具身基础 | Types of Embodiment in Design: The Embodied Foundations of Meaning and Affect in Product Design | Thomas J. L. Van Rompay／Geke D. S. Ludden | IJDesign Vol.9 No.1, 2015 | ✅ | ✅ |
| 233 | 服务设计项目中协同设计的收益类型 | Benefits of Co-design in Service Design Projects | Marc Steen／Menno Manschot／Nicole De Koning | IJDesign Vol.5 No.2, 2011 | ✅ | ✅ |
| 234 | 共创项目的十项设计选择框架 | Design Choices Framework for Co-creation Projects | Jung-Joo Lee／Miia Jaatinen、Anna Salmi、Tuuli Mattelmäki、Riitta Smeds、Mari Holopainen | IJDesign Vol.12 No.2, 2018 | ✅ | ✅ |
| 235 | 参与式设计中与本地伙伴共享设计能动性 | Sharing Design Agency with Local Partners in Participatory Design | Chiara Del Gaudio、Carlo Franzato／Alfredo J. de Oliveira | IJDesign Vol.10 No.1, 2016 | ✅ | ✅ |
| 236 | 以社区参与驱动中国乡村的共创 | Using Community Engagement to Drive Co-Creation in Rural China | Wei Wang、Tie Ji／Nick Bryan-Kinns | IJDesign Vol.10 No.1, 2016 | ✅ | ✅ |
| 237 | 服务设计与组织变革：以转译物达成平衡 | (Service) Design and Organisational Change: Balancing with Translation Objects | 安娜·塞拉瓦利、霍普·维特默 | IJDesign Vol.15 No.3, 2021 | ✅ | ✅ |
| 238 | 服务中断的设计师式探究：系统视角 | A Designerly Approach to Exploring Disruptions in Service: Insights from Employing a Systems Perspective | 瓦妮莎·罗德里格斯、斯特凡·霍尔姆利德、约翰·布隆克维斯特 | IJDesign Vol.15 No.3, 2021 | ✅ | ✅ |
| 239 | 复杂情境中的服务设计：多元与张力 | Service Design in the Context of Complexity: Moving between Plurality and Tension towards a Future Research Agenda | 英戈·O·卡彭、斯特凡·霍尔姆利德、尤恩·柳 | IJDesign Vol.15 No.3, 2021 | ✅ | ✅ |
| 240 | 创业中的设计管理能力：小米个案 | Design Management Capability in Entrepreneurship: A Case Study of Xiaomi | 刘希慧、艾莉森·里普尔 | IJDesign Vol.13 No.3, 2019 | ✅ | ✅ |
| 241 | 导航创新矩阵：设计主导创新的路径选择 | Navigating the Innovation Matrix: An Approach to Design-led Innovation | 史蒂文·凯芬、保罗·加迪恩 | IJDesign Vol.3 No.1, 2009 | ✅ | ✅ |
| 242 | 创新金字塔：产品设计领域创新现象的分类 | The Innovation Pyramid: A Categorization of the Innovation Phenomenon in the Product-design Field | 露西娅·兰皮诺 | IJDesign Vol.5 No.1, 2011 | ✅ | ✅ |
| 243 | 行为设计中的方法使用：用什么、怎么用与为什么 | Method Use in Behavioural Design: What, How, and Why? | 菲利普·卡什、谢妮娅·瓦莱斯·加蒙迪、伊达·埃克斯特伦、亚普·达尔赫伊森 | IJDesign Vol.16 No.1, 2022 | ✅ | ✅ |
| 244 | 产品干预的属性：促进亲环境行为的框架与即时反应 | Understanding the Attributes of Product Intervention for the Promotion of Pro-Environmental Behavior: A Framework and Its Effect on Immediate User Reactions | Minjung Sohn、Tek-Jin Nam | IJDesign Vol.9 No.2, 2015 | ✅ | ✅ |
| 245 | 共情形成罗盘：既有框架比较与共创设计导航 | A Comparison of Existing Frameworks Leading to an Empathic Formation Compass for Co-design | 维娜·斯敏克、雅尼恩克·斯图尔姆、贝里·埃根 | IJDesign Vol.13 No.3, 2019 | ✅ | ✅ |
| 246 | 混合视角：共情设计中的视角转换与视角簇 | A Systematic Analysis of Mixed Perspectives in Empathic Design: Not One Perspective Encompasses All | 维娜·斯敏克、奥斯卡·托米科、科恩·范·图恩豪特 | IJDesign Vol.10 No.2, 2016 | ✅ | ✅ |
| 247 | 共情设计的落地困境：来自产业界的八项挑战 | Challenges of Doing Empathic Design: Experiences from Industry | 卡罗琳·E·波斯特玛、埃莉·兹瓦特克赖斯—佩尔格林、埃尔克·达门、杜佳 | IJDesign Vol.6 No.1, 2012 | ✅ | ✅ |
| 248 | 建构式设计研究的多元可理解性：共情设计个案 | Multiple Intelligibility in Constructive Design Research: The Case of Empathic Design | 李贞珠、伊尔波·科斯基宁、杰克·惠伦 | IJDesign Vol.14 No.3, 2020 | ✅ | ✅ |
| 249 | 支持反思思维的物联网系统：一种关系性建模路径 | Designing IoT Systems that Support Reflective Thinking: A Relational Approach | 马利赫·加贾尔加尔、米凯尔·维贝里、埃里克·斯托尔特曼 | IJDesign Vol.12 No.1, 2018 | ✅ | ✅ |
| 250 | 为智能物体系而设计：物联网系统专辑导论 | Designing for Systems of Smart Things | 马蒂亚斯·芬克、贝里·埃根、许瑞君 | IJDesign Vol.12 No.1, 2018 | ✅ | ✅ |
| 251 | 智能家居是必需品还是幻想：主流用户的智能家电期待 | Is Smart Home a Necessity or a Fantasy for the Mainstream User? A Study on Users' Expectations of Smart Household Appliances | 阿伊库特·科什昆、居尔·卡内尔、伊迪尔·博斯坦 | IJDesign Vol.12 No.1, 2018 | ✅ | ✅ |
| 252 | 智能产品服务系统的设计：七项设计特征探析 | The Design of Smart Product-Service Systems (PSSs): An Exploration of Design Characteristics | 安娜·瓦伦西亚、露丝·穆赫、扬·P·L·斯霍尔曼斯、亨德里克·N·J·希弗斯坦 | IJDesign Vol.9 No.1, 2015 | ✅ | ✅ |
| 253 | 为服务而设计：服务设计的一条路径 | Designing for Service as One Way of Designing Services | 露西·金贝尔 | IJDesign Vol.5 No.2, 2011 | ✅ | ✅ |
| 254 | 门诊医疗服务场景的可服务性评估 | Evaluating Serviceability of Healthcare Servicescapes: Service Design Perspective | 李承海 | IJDesign Vol.5 No.2, 2011 | ✅ | ✅ |
| 255 | 以触点驱动的服务创新：新服务开发前端的创新工具包 | Service Innovation Through Touch-points: Development of an Innovation Toolkit for the First Stages of New Service Development | 西蒙·克拉特沃西 | IJDesign Vol.5 No.2, 2011 | ✅ | ✅ |
| 256 | 服务共创的障碍与使能因素 | The Barriers and Enablers of Co-design for Services | 安蒂·皮里宁 | IJDesign Vol.10 No.3, 2016 | ✅ | ✅ |
| 257 | 概念设计与技术：短距 RFID 作为设计材料 | Conceptual Designing and Technology: Short-Range RFID as Design Material | 谢蒂尔·诺德比 | IJDesign Vol.4 No.1, 2010 | ✅ | ✅ |
| 258 | 计算材料与时尚的交叉：时尚可穿戴的五条设计建议 | Exploring Computational Materials for Fashion: Recommendations for Designing Fashionable Wearables | 恰拉尔·根奇、奥乌兹·图兰·布鲁克、塞伊达·伊纳尔·耶尔马兹、凯末尔·詹、奥乌兹汉·厄兹詹 | IJDesign Vol.12 No.3, 2018 | ✅ | ✅ |
| 259 | 产品选材中的用户交互：MiPS 三件套工具 | Materials in Products Selection: Tools for Including User-Interaction in Materials Selection | 伊尔瑟·范凯斯特伦、彼得·扬·斯塔珀斯、斯赫夫·德布鲁因 | IJDesign Vol.1 No.3, 2007 | ✅ | ✅ |
| 260 | 用户—材料—产品关系中的意义归因 | User-Material-Product Interrelationships in Attributing Meanings | 埃尔文·卡拉纳、保罗·海克特 | IJDesign Vol.4 No.3, 2010 | ✅ | ✅ |
| 261 | 数字糖尿病实践的设计概念：探索、分享与伪装 | Design Concepts for Digital Diabetes Practice: Design to Explore, Share, and Camouflage Chronic Illness | 安妮·玛丽·坎斯特鲁普/Anne Marie Kanstrup | IJDesign Vol.8 No.3, 2014 | ✅ | ✅ |
| 262 | 超越治愈：癌症照护中的人本设计主张 | Thinking beyond the Cure: A Case for Human-Centered Design in Cancer Care | 塔拉·穆拉尼、海伦娜·佩特松、图夫韦·尼霍尔姆、埃里克·斯托尔特曼/Tara Mullaney, Helena Pettersson, Tufve Nyholm, Erik Stolterman | IJDesign Vol.6 No.3, 2012 | ✅ | ✅ |
| 263 | 想象东方：布罗德赫斯特壁纸集的文化挪用 | Imagining the Orient: Cultural Appropriation in the Florence Broadhurst Collection | 维姬·卡拉米纳斯/Vicki Karaminas | IJDesign Vol.1 No.2, 2007 | ✅ | ✅ |
| 264 | 以融合理论绘制交互设计中的文化框架转换 | Mapping Cultural Frame Shifting in Interaction Design with Blending Theory | 托马斯·马克森、彼得·加尔·克罗/Thomas Markussen, Peter Gall Krogh | IJDesign Vol.2 No.2, 2008 | ✅ | ✅ |
| 265 | 身体体验中的愉悦感：一项现象学探究 | Pleasantness in Bodily Experience: A Phenomenological Inquiry | 马尔科·C·罗森达尔、亨德里克·N·J·希弗斯坦 | IJDesign Vol.4 No.2, 2010 | ✅ | ✅ |
| 266 | 触摸陌生人：具身交互中的投入体验设计 | Touching a Stranger: Designing for Engaging Experience in Embodied Interaction | 马兹·霍比耶、约纳斯·勒夫格伦 | IJDesign Vol.5 No.3, 2011 | ✅ | ✅ |
| 267 | 超越惊讶：产品视觉—触觉不一致体验的纵向研究 | Beyond Surprise: A Longitudinal Study on the Experience of Visual-Tactual Incongruities in Products | 赫克·D·S·吕登、亨德里克·N·J·希弗斯坦、保罗·海克特 | IJDesign Vol.6 No.1, 2012 | ✅ | ✅ |
| 268 | 包装设计中的具身隐喻：遮蔽之下与近在手边 | Under Cover and Close at Hand: Embodied Metaphor in Packaging Design | 马农·C·特·瓦尔维克、托马斯·J·L·范龙佩、瓦妮莎·S·奥肯 | IJDesign Vol.9 No.1, 2015 | ✅ | ✅ |
| 269 | 视觉预期如何改写触感：表面纹理的预期效应评估法 | Effects of Visual Expectation on Perceived Tactile Perception: An Evaluation Method of Surface Texture with Expectation Effect | 柳泽英义、高辻健二 | IJDesign Vol.9 No.1, 2015 | ✅ | ✅ |
| 270 | 视觉与触觉输入如何左右牛仔裤评价 | The Influence of Visual and Tactile Inputs on Denim Jeans Evaluation | 奥斯穆德·拉赫曼 | IJDesign Vol.6 No.1, 2012 | ✅ | ✅ |
| 271 | 饼干盒该有饼干味吗：产品设计中的气味实验 | Should Mary Smell Like Biscuit? Investigating Scents in Product Design | 赫克·D·S·吕登、亨德里克·N·J·希弗斯坦 | IJDesign Vol.3 No.3, 2009 | ✅ | ✅ |
| 272 | 从气味到故事：气味记忆工具包的设计与评估 | From Smells to Stories: The Design and Evaluation of The Smell Memory Kit | 苏珊娜·卡马拉·莱雷特、瓦伦丁·维施 | IJDesign Vol.11 No.1, 2017 | ✅ | ✅ |
| 273 | 旅游社交性与场所：设计的三个挑战 | Tourism Sociabilities and Place: Challenges and Opportunities for Design | Mads Bødker、David Browning | IJDesign Vol.7 No.2, 2013 | ✅ | ✅ |
| 274 | 面向复杂情境的设计：驾驭关切之事 | Design for Complex Situations: Navigating ‘Matters of Concern’ | Nicholas Spencer、Mark Bailey | IJDesign Vol.14 No.3, 2020 | ✅ | ✅ |
| 275 | 日常公共空间中的游击战：设计师的反思与启发 | Guerrilla Wars in Everyday Public Spaces: Reflections and Inspirations for Designers | Kin Wai Michael Siu | IJDesign Vol.1 No.1, 2007 | ✅ | ✅ |
| 276 | 以设计协调社区合作：时间银行与志愿服务的整合 | Coordinating Community Cooperation: Integrating Timebanks and Nonprofit Volunteering by Design | John M. Carroll、Patrick C. Shih、Kyungsik Han、Jessica Kropczynski | IJDesign Vol.11 No.1, 2017 | ✅ | ✅ |
| 277 | 设计管理者胜任力模型：韩国中层管理者案例 | A Competence Model for Design Managers: A Case Study of Middle Managers in Korea | Hyo-Jin Kang、Kyung-won Chung、Ki-Young Nam | IJDesign Vol.9 No.2, 2015 | ✅ | ✅ |
| 278 | 环境不确定性下的时间基础战略与设计公司绩效 | Time-Based Strategy and Business Performance under Environmental Uncertainty: An Empirical Study of Design Firms in Taiwan | Tung-Jung Sung、Yi-Ta Lu、Shu-Shiuan Ho | IJDesign Vol.4 No.3, 2010 | ✅ | ✅ |
| 279 | 工业设计与企业绩效关系的研究议程 | An Agenda for Research on the Relationships between Industrial Design and Performance | Marina Candi、Gerda Gemser | IJDesign Vol.4 No.3, 2010 | ✅ | ✅ |
| 280 | 在不同创新实践中捕捉设计思维的价值 | Capturing the Value of Design Thinking in Different Innovation Practices | Maaike Kleinsmann、Rianne Valkenburg、Janneke Sluijs | IJDesign Vol.11 No.2, 2017 | ✅ | ✅ |
| 281 | 让服装更耐久：从弃置理由到设计策略 | Making Clothing Last: A Design Approach for Reducing the Environmental Impacts | 基尔西·莱塔拉 Kirsi Laitala、卡斯珀·博克斯 Casper Boks、英贡·格里姆斯塔德·克莱普 Ingun Grimstad Klepp | IJDesign Vol.9 No.2, 2015 | ✅ | ✅ |
| 282 | 以设计传递环保利他：绿色线索显著性 | Signaling Environmental Altruism through Design: The Role of Green Cue Prominence in Hybrid Cars | Jeongmin Lee、Bohee Jung、Wujin Chu | IJDesign Vol.9 No.2, 2015 | ✅ | ✅ |
| 283 | Switch!：日常生活中的能源生态 | Switch! Energy Ecologies in Everyday Life | Ramia Mazé、Johan Redström | IJDesign Vol.2 No.3, 2008 | ✅ | ✅ |
| 284 | 设计行为改变：行为问题—方案矩阵 | Designing Behaviour Change: A Behavioural Problem/Solution (BPS) Matrix | 菲利普·卡什 Philip Cash、普拉莫德·卡迪尔卡尔 Pramod Khadilkar、乔安娜·延森 Joanna Jensen、卡米拉·杜斯特迪希 Camilla Dusterdich、露丝·穆格 Ruth Mugge | IJDesign Vol.14 No.2, 2020 | ✅ | ✅ |
| 285 | 有分寸的物：儿童癌症家庭的敏感情境设计 | Designing Tactful Objects for Sensitive Settings: A Case Study on Families Dealing with Childhood Cancer | Patrizia D'Olivo、Kelly L. A. van Bindsbergen、Marco C. Rozendaal等 | IJDesign Vol.14 No.2, 2020 | ✅ | ✅ |
| 286 | 为乡村宫颈癌筛查而设计：HCD 的自发涌现 | Designing for Cervical Cancer Screening in Rural Nicaragua: A Case Study in the Informal Emergence of Complex Human-Centered Service Design | Julia Kramer、Vivek Rao、Alice M. Agogino | IJDesign Vol.16 No.2, 2022 | ✅ | ✅ |
| 287 | 填充建筑设计：住养项目中的情境化设计 | Populating Architectural Design: Introducing Scenario-Based Design in Residential Care Projects | Valerie van der Linden、Ann Heylighen、Hua Dong | IJDesign Vol.13 No.1, 2019 | ✅ | ✅ |
| 288 | 以现象学解释学理解医疗情境中的利益相关者 | Using Phenomenological Hermeneutics to Gain Understanding of Stakeholders in Healthcare Contexts | Marikken Høiseth、Martina M. Keitsch | IJDesign Vol.9 No.3, 2015 | ✅ | ✅ |
| 289 | 改进设计的挑战：可预测性不是设计的成功尺度 | The Challenge of Improving Designing | Erik Stolterman | IJDesign Vol.15 No.1, 2021 | ✅ | ✅ |
| 290 | 未言明的贡献：艺术探究如何滋养跨学科研究 | Unstated Contributions: How Artistic Inquiry Can Inform Interdisciplinary Research | Chris Rust | IJDesign Vol.1 No.3, 2007 | ✅ | ✅ |
| 291 | 工业设计师如何介入科学研究：三个协作案例的实证探索 | Exploring How Industrial Designers Can Contribute to Scientific Research | Alex Driver、Carlos Peralta、James Moultrie | IJDesign Vol.5 No.1, 2011 | ✅ | ✅ |
| 292 | 如何高效评定 100 个视觉刺激：两种计算机化评分法 | How to Rate 100 Visual Stimuli Efficiently | Yaliang Chuang、Lin-Lin Chen | IJDesign Vol.2 No.1, 2008 | ✅ | ✅ |
| 293 | 热成像、脑电与自陈：产品交互情感体验的三重测量 | Comparing Thermographic, EEG, and Subjective Measures of Affective Experience During Simulated Product Interactions | 肖恩·詹金斯、雷蒙德·布朗、尼尔·拉特福德 | IJDesign Vol.3 No.2, 2009 | ✅ | ✅ |
| 294 | 三合一用户研究：把三种方法压进一次联合会话 | Three-in-One User Study for Focused Collaboration | 特尔卡·凯诺宁、韦萨·耶斯科、图利·马特尔麦基 | IJDesign Vol.2 No.1, 2008 | ✅ | ✅ |
| 295 | 记忆探针：以珍爱之物的使用痕迹追问回溯体验 | Memory Probes: Exploring Retrospective User Experience Through Traces of Use on Cherished Objects | Wenn-Chieh Tsai、Elise van den Hoven | IJDesign Vol.12 No.3, 2018 | ✅ | ✅ |
| 296 | 建构格栅法：以个人构念测量设计中的文化差异 | The Repertory Grid Technique as a Method for the Study of Cultural Differences | 奥斯卡·托米科、埃万耶洛斯·卡拉帕诺斯、皮埃尔·莱维、水谷七海、山中敏正 | IJDesign Vol.3 No.3, 2009 | ✅ | ✅ |
| 297 | 网页地图缩放与平移操作的可用性评测 | A Usability Evaluation of Web Map Zoom and Pan Functions | Manlai You、Chun-wen Chen、Hantsai Liu、Hsuan Lin | IJDesign Vol.1 No.1, 2007 | ✅ | ✅ |
| 298 | 导航动画：屏幕界面中的时间、空间与运动 | Navimation: Exploring Time, Space & Motion in the Design of Screen-based Interfaces | 约恩·奥拉夫·H·艾克内斯、安德鲁·莫里森 | IJDesign Vol.4 No.1, 2010 | ✅ | ✅ |
| 299 | 小屏幕双任务中 RSVP 显示设计的视觉绩效 | Effects of RSVP Display Design on Visual Performance in Accomplishing Dual Tasks with Small Screens | Chien-Hsiung Chen、Yu-Hung Chien | IJDesign Vol.1 No.1, 2007 | ✅ | ✅ |
| 300 | 当心那道缝：增强现实数据可视化的混合演示 | Watch that Seam! Designing Hybrid Presentations with Data Visualisation in Augmented Reality | 安德烈亚·布拉沃、安雅·M·迈尔、菲利普·J·卡什 | IJDesign Vol.15 No.2, 2021 | ✅ | ✅ |
| 301 | 儿童身体活动促进的设计策略：游戏景观视角 | Design Strategies for Promoting Young Children's Physical Activity: A Playscapes Perspective | 布德韦因·布恩、马尔科·C·罗森达尔、玛丽·M·范登赫费尔-艾布林克、扬亚普·范德内特、马丁·范格罗特尔、彼得·扬·斯塔珀斯 | IJDesign Vol.14 No.3, 2020 | ✅ | ✅ |
| 302 | 空间可供性、适应反应与自闭症儿童的感知统合 | Space Affordances, Adaptive Responses and Sensory Integration by Autistic Children | 帕拉米塔·阿特莫迪维乔 | IJDesign Vol.8 No.3, 2014 | ✅ | ✅ |
| 303 | 老年人身体活动的动机画像与行为改变策略 | Identifying a Motivational Profile for Older Adults Towards Increased Physical Activity | 卡莱因·A·法尔克、彼得·洛维、于贝尔·科内利斯、庄雅量、托马斯·维瑟、Pearl Pu、卢元 | IJDesign Vol.15 No.1, 2021 | ✅ | ✅ |
| 304 | 老年人使用产品说明书的动机、模式与即兴策略 | Older Adults' Motivations, Patterns, and Improvised Strategies of Using Product Manuals | Wang-Chin Tsai、Wendy A. Rogers、Chang-Franw Lee | IJDesign Vol.6 No.2, 2012 | ✅ | ✅ |
| 305 | 受益人视角的行动者网络：服务共鸣与多元网络 | Beneficiaries' View of Actor Networks: Service Resonance for Pluralistic Actor Networks | Martina Čaić、Stefan Holmlid、Dominik Mahr、Gaby Odekerken-Schröder | IJDesign Vol.13 No.3, 2019 | ✅ | ✅ |
| 306 | 为正向关系讯息设计服务证据 | Designing Service Evidence for Positive Relational Messages | Kathy Pui Ying Lo 卢佩英 | IJDesign Vol.5 No.2, 2011 | ✅ | ✅ |
| 307 | 在逻辑多元中设计：精神健康服务的共创转向 | Designing as Negotiating Across Logic Multiplicity: The Case of Mental Healthcare Transformation Toward Co-design and Co-production | Daniela Sangiorgi、Josina Vink、Michelle Farr、Gillian Mulvale、Laura Warwick | IJDesign Vol.16 No.1, 2022 | ✅ | ✅ |
| 308 | 公共部门设计项目中的框架失败与再框定对话 | Frame Failures and Reframing Dialogues in the Public Sector Design Projects | Jung-Joo Lee 李贞珠 | IJDesign Vol.14 No.1, 2020 | ✅ | ✅ |
| 309 | 活着·能动·自适应：新兴材料的体验性知识 | Alive. Active. Adaptive: Experiential Knowledge and Emerging Materials | Elvin Karana、Nithikul Nimkulrat、Elisa Giaccardi、Kristina Niederer、Jeng-Neng Fan 范振能 | IJDesign Vol.13 No.2, 2019 | ✅ | ✅ |
| 310 | 活体人造物：把活性当作日常物的材料品质 | Living Artefacts: Conceptualizing Livingness as a Material Quality in Everyday Artefacts | Elvin Karana、Bahareh Barati、Elisa Giaccardi | IJDesign Vol.14 No.3, 2020 | ✅ | ✅ |
| 311 | 激进关系性工具：以具身过程探索材料的设计框架 | Radically Relational Tools: A Design Framework to Explore Materials through Embodied Processes | Bruna Petreca、Carmem Saito、Sharon Baurley、Douglas Atkinson、Xuemei Yu、Nadia Bianchi-Berthouze | IJDesign Vol.13 No.2, 2019 | ✅ | ✅ |
| 312 | 数字物质性、具身实践与软性可穿戴的时尚交互 | Digital Materiality, Embodied Practices and Fashionable Interactions in the Design of Soft Wearable Technologies | Frances Joseph、Miranda Smitheram、Donna Cleveland、Caroline Stephen、Hollee Fisher | IJDesign Vol.11 No.3, 2017 | ✅ | ✅ |
| 313 | 物联网空气净化器的使用适应：从低预期到最小使用 | How Do People Adapt to Use of an IoT Air Purifier: From Low Expectation to Minimal Use | 赵敏智 Minji Cho、李相洙 Sangsu Lee、李建杓 Kun-Pyo Lee | IJDesign Vol.13 No.3, 2019 | ✅ | ✅ |
| 314 | 惯例镜：协作惯例反思驱动的 DIY 智能家居 | Routinoscope: Collaborative Routine Reflection for Routine-Driven Do-It-Yourself Smart Homes | 禹钟范 Jong-bum Woo、林允京 Youn-kyung Lim | IJDesign Vol.14 No.3, 2020 | ✅ | ✅ |
| 315 | 为社会配置而设计：模式语言与普适计算 | Designing for Social Configurations: Pattern Languages to Inform the Design of Ubiquitous Computing | 塞巴斯蒂安·德内夫 Sebastian Denef、莱因哈德·奥珀曼 Reinhard Oppermann、大卫·V·基森 David V. Keyson | IJDesign Vol.5 No.3, 2011 | ✅ | ✅ |
| 316 | 框定智能消费技术：中介、物质性与设计材料 | Framing Smart Consumer Technology: Mediation, Materiality, and Material for Design | 苏米特·潘迪 Sumit Pandey | IJDesign Vol.12 No.1, 2018 | ✅ | ✅ |
| 317 | 听觉与视觉对产品情感品质的贡献 | Auditory and Visual Contributions to Affective Product Quality | 埃尔夫·厄兹詹 Elif Özcan、杰拉尔德·C·卡普奇克 Gerald C. Cupchik、亨德里克·N·J·希弗斯坦 Hendrik N. J. Schifferstein | IJDesign Vol.11 No.1, 2017 | ✅ | ✅ |
| 318 | 视听不一致对产品表达与惊讶的影响 | Effects of Visual-Auditory Incongruity on Product Expression and Surprise | 赫克·D·S·吕登 Geke D. S. Ludden、亨德里克·N·J·希弗斯坦 Hendrik N. J. Schifferstein | IJDesign Vol.1 No.3, 2007 | ✅ | ✅ |
| 319 | 通过操作隐喻产品考察「后发惊叹」 | Examining the “Later Wow” through Operating a Metaphorical Product | 林明宏 Ming Huang Lin、郑仕宏 Shih Hung Cheng | IJDesign Vol.8 No.3, 2014 | ✅ | ✅ |
| 320 | 恼人却善意：摩擦性反馈的体验探究 | Annoying, but in a Nice Way: An Inquiry into the Experience of Frictional Feedback | 马蒂亚斯·拉施克 Matthias Laschke、马克·哈森察尔 Marc Hassenzahl、莎拉·迪芬巴赫 Sarah Diefenbach | IJDesign Vol.9 No.2, 2015 | ✅ | ✅ |
| 321 | 家电能否支持低能耗使用：厨房小家电田野研究 | (How) Can Appliances be Designed to Support Less Energy-Intensive Use? Insights from a Field Study on Kitchen Appliances | Anneli Selvefors、Christian Marx、MariAnne I. C. Karlsson、Ulrike Rahe | IJDesign Vol.12 No.3, 2018 | ✅ | ✅ |
| 322 | 时尚思维：时尚实践与可持续交互设计 | Fashion Thinking: Fashion Practices and Sustainable Interaction Design | Yue Pan、David Roedl、Eli Blevis、John C. Thomas | IJDesign Vol.9 No.1, 2015 | ✅ | ✅ |
| 323 | 社会技术实验的设计如何促成激进可持续变革 | How the Design of Socio-technical Experiments Can Enable Radical Changes for Sustainability | Fabrizio Ceschin | IJDesign Vol.8 No.3, 2014 | ✅ | ✅ |
| 324 | 民主化设计的工作：搭建受主办的公民设计师社群 | The Work of Democratized Design in Setting-up a Hosted Citizen-Designer Community | Sampsa Hyysalo、Virve Hyysalo、Louna Hakkarainen | IJDesign Vol.13 No.1, 2019 | ✅ | ✅ |
| 325 | 参与式设计协作系统模型：规划与评估工具 | A Collaboration System Model for Planning and Evaluating Participatory Design Projects | 安德鲁·德雷恩 Andrew Drain、伊丽莎白·B-N·桑德斯 Elizabeth B.-N. Sanders | IJDesign Vol.13 No.3, 2019 | ✅ | ✅ |
| 326 | 平面设计共创中的张力：与澳洲哮喘教育者合作 | Tensions Facilitating Codesign in Graphic Design: Working with Asthma Educators in Australia | 西蒙娜·塔菲 Simone Taffe | IJDesign Vol.15 No.1, 2021 | ✅ | ✅ |
| 327 | 参与的工具：面向家庭的代际技术设计 | Tools for Participation: Intergenerational Technology Design for the Home | 索尼娅·佩德尔 Sonja Pedell、弗兰克·韦特里 Frank Vetere、蒂姆·米勒 Tim Miller、史蒂夫·霍华德 Steve Howard、莱昂·斯特林 Leon Sterling | IJDesign Vol.8 No.2, 2014 | ✅ | ✅ |
| 328 | 东亚焦点小组访谈的动力引导：跨文化实验与工具 | Facilitating Dynamics of Focus Group Interviews in East Asia: Evidence and Tools by Cross-Cultural Study | 李贞珠 Jung-Joo Lee、李建杓 Kun-Pyo Lee | IJDesign Vol.3 No.1, 2009 | ✅ | ✅ |
| 329 | 以叙事照看文化多元：服务设计主导叙事的解构 | Narrating Service Design to Account for Cultural Plurality | 段志鹏、Josina Vink、Simon Clatworthy | IJDesign Vol.15 No.3, 2021 | ✅ | ✅ |
| 330 | 为人的关系而设计：服务设计撬动社会系统变革 | Service Designing for Human Relationships to Positively Enable Social Systemic Change | Mieke van der Bijl-Brouwer | IJDesign Vol.16 No.1, 2022 | ✅ | ✅ |
| 331 | 恰切条件：设计在公共与第三部门产生影响力的前提 | The Goldilocks Conundrum: The ‘Just Right’ Conditions for Design to Achieve Impact in Public and Third Sector Projects | Joyce S. R. Yee、Hazel White | IJDesign Vol.10 No.1, 2016 | ✅ | ✅ |
| 332 | 应对复杂与陌生：离岸产业设计的三类挑战与策略 | Meeting the Complex and Unfamiliar: Lessons from Design in the Offshore Industry | Sigrun Lurås、Margareta Lützhöft、Birger Sevaldson | IJDesign Vol.9 No.2, 2015 | ✅ | ✅ |
| 333 | 愉悦产品形态的五种类型与十四项特征 | Exploring Types and Characteristics of Product Forms | 张文中、吴天佑 | IJDesign Vol.1 No.1, 2007 | ✅ | ✅ |
| 334 | 像丰田一样：视觉品牌识别的设计教学法 | It Looks Like a Toyota: Educational Approaches to Designing for Visual Brand Recognition | 托尼-马蒂·卡亚莱宁 | IJDesign Vol.1 No.1, 2007 | ✅ | ✅ |
| 335 | 几何制造质量对视觉产品体验的影响 | Impacts of Geometrical Manufacturing Quality on the Visual Product Experience | 卡琳·福斯隆德、玛丽安妮·卡尔松、里卡德·瑟德贝里 | IJDesign Vol.7 No.1, 2013 | ✅ | ✅ |
| 336 | 产品设计语义意图与实现的比对：高端家具印象研究 | Comparison of Semantic Intent and Realization in Product Design: A Study on High-End Furniture Impressions | 贾瓦德·哈拉吉、欧文·佩德格利 | IJDesign Vol.8 No.3, 2014 | ✅ | ✅ |
| 337 | 深情何以为深：物的赋魂与传家宝地位 | How Deep Is Your Love: Deep Narratives of Ensoulment and Heirloom Status | 郑希京、肖文·巴泽尔、伊莱·布莱维斯、詹姆斯·皮尔斯、埃里克·斯托尔特曼 | IJDesign Vol.5 No.1, 2011 | ✅ | ✅ |
| 338 | 情感耐久陶瓷：一次以茶杯为对象的商业设计个案 | Contemporary Ceramic Design for Meaningful Interaction and Emotional Durability: A Case Study | 艾玛·莱西 | IJDesign Vol.3 No.2, 2009 | ✅ | ✅ |
| 339 | 为物注入意义关联：以人生故事定制六件器物 | Designing Objects with Meaningful Associations | 丹尼尔·奥思、克莱门汀·瑟古德、埃莉斯·范登霍芬 | IJDesign Vol.12 No.2, 2018 | ✅ | ✅ |
| 340 | 为意外相遇而设计：作为被感受体验的机缘 | Designing for Unexpected Encounters with Digital Products: Case Studies of Serendipity as Felt Experience | 梁容辉 | IJDesign Vol.6 No.1, 2012 | ✅ | ✅ |
| 341 | 反馈干预的评估：可持续行为设计的三重入口 | Evaluating Feedback Interventions: A Design for Sustainable Behaviour Case Study | 加拉思·T·威尔逊、特雷西·巴姆拉、黛布拉·莉莉 | IJDesign Vol.10 No.2, 2016 | ✅ | ✅ |
| 342 | 理解日常设计行为：一项探索性实验 | Understanding Everyday Design Behaviour: An Exploratory Experiment | 金素英、亨利·克里斯蒂安斯、金彩中 | IJDesign Vol.15 No.1, 2021 | ✅ | ✅ |
| 343 | 生成性游戏：设计教育如何为社会创新而教 | How Design Education Can Use Generative Play to Innovate for Social Change: A Case Study on the Design of South African Children's Health Education Toolkits | 奥黛丽·G·班尼特、法蒂玛·卡西姆、玛格丽特·范德梅尔韦 | IJDesign Vol.11 No.2, 2017 | ✅ | ✅ |
| 344 | MOOC 中的在线设计教学：体验式学习的工具 | Pioneering Online Design Teaching in a MOOC Format: Tools for Facilitating Experiential Learning | 亚普·达尔赫伊森、扬·斯霍尔曼斯 | IJDesign Vol.12 No.2, 2018 | ✅ | ✅ |
| 345 | 认知风格与网页感知：中韩美用户的眼动比较 | A Cross-Cultural Comparative Study of Users' Perceptions of a Webpage: With a Focus on the Cognitive Styles of Chinese, Koreans and Americans | 董颖、李建杓 | IJDesign Vol.2 No.2, 2008 | ✅ | ✅ |
| 346 | 可用性测试中的手势：文化背景的影响 | Influence of Cultural Background on Non-verbal Communication in a Usability Testing Situation | 普拉迪普·亚米亚瓦尔、托基尔·克莱门森、乔蒂·库马尔 | IJDesign Vol.2 No.2, 2008 | ✅ | ✅ |
| 347 | 跨文化协作的设计模式：中国香港远程设计教学 | Design Patterns for Cross-cultural Collaboration | 妮可·沙德维茨 | IJDesign Vol.3 No.3, 2009 | ✅ | ✅ |
| 348 | 场所特定计算：面向数字设计的场所中心视角 | Place-Specific Computing: A Place-centric Perspective for Digital Designs | 约恩·梅塞特 | IJDesign Vol.3 No.1, 2009 | ✅ | ✅ |
| 349 | 产品暴露如何塑造时髦感与审美评价 | The Influence of Product Exposure on Trendiness and Aesthetic Appraisal | Janneke Blijlevens、Ruth Mugge、Pinpin Ye、Jan P. L. Schoormans | IJDesign Vol.7 No.1, 2013 | ✅ | ✅ |
| 350 | 曲率与专业背景如何影响移动设备审美偏好 | Influence of Curvature and Expertise on Aesthetic Preferences for Mobile Device Designs | Chun-Heng Ho、Yen-Nien Lu、Chun-Hsien Chen | IJDesign Vol.10 No.3, 2016 | ✅ | ✅ |
| 351 | 设计师意图知识如何改变产品评价 | How People's Appreciation of Products Is Affected by Their Knowledge of the Designers' Intentions | Odette da Silva、Paul Hekkert、Nathan Crilly | IJDesign Vol.9 No.2, 2015 | ✅ | ✅ |
| 352 | 感到安全时才欣赏创新：创新评价的情境依赖 | Innovation is Appreciated When We Feel Safe: On the Situational Dependence of the Appreciation of Innovation | Claus-Christian Carbon、Stella J. Faerber、Gernot Gerger、Michael Forster、Helmut Leder | IJDesign Vol.7 No.2, 2013 | ✅ | ✅ |
| 353 | 血色机器人：情感结构如何改写技术使用预期 | Bloody Robots as Emotional Design: How Emotional Structures May Change Expectations of Technology Use in Hospitals | 托马斯·马克森 | IJDesign Vol.3 No.2, 2009 | ✅ | ✅ |
| 354 | 亲密情感表情符的形态与状态初探 | A Preliminary Study of the Form and Status of Passionate Affection Emoticons | 林婷如、陈建雄 | IJDesign Vol.12 No.2, 2018 | ✅ | ✅ |
| 355 | 情感驱动设计：以关切冲突激励主观幸福感 | I Knew I Shouldn't, Yet I Did It Again! Emotion-Driven Design as a Means to Motivate Subjective Well-Being | 德格尔·厄兹卡拉曼勒、彼得·M·A·德斯梅特 | IJDesign Vol.6 No.1, 2012 | ✅ | ✅ |
| 356 | 情感化设计：消费者视角下的得失权衡 | Emotions by Design: A Consumer Perspective | 拉文德拉·奇图里 | IJDesign Vol.3 No.2, 2009 | ✅ | ✅ |
| 357 | 倾听即相信：音频剧桌游中的声音与未来想象 | Listening is Believing: Exploring the Value of Sounds in an Audio Drama Board Game for Shaping Technology Futures | 钟伟明、梁容辉／中国台湾科技大学 | IJDesign Vol.15 No.2, 2021 | ✅ | ✅ |
| 358 | 包豪斯遗产与研究型设计：基础声音交互设计 | Bauhaus Legacy in Research through Design: The Case of Basic Sonic Interaction Design | 斯特凡诺·德莱莫纳凯、达维德·罗凯索／威尼斯 IUAV 大学建筑与艺术系 | IJDesign Vol.8 No.3, 2014 | ✅ | ✅ |
| 359 | 具身故事设计：为日常交互产品注入游戏价值 | Design by Tangible Stories: Enriching Interactive Everyday Products with Ludic Value | 南 Tek-Jin Nam、金昌元／韩国科学技术院工业设计系 | IJDesign Vol.5 No.1, 2011 | ✅ | ✅ |
| 360 | 开放式游戏环境：社会互动的阶段演化与设计 | Designing for Social Interaction in Open-Ended Play Environments | 琳达·德瓦尔克、蒂尔德·贝克、贝里·埃根／埃因霍温理工大学工业设计系 | IJDesign Vol.9 No.1, 2015 | ✅ | ✅ |
| 361 | 老年移动技术采纳后的使用行为与用户感知 | Understanding Older Adults' Post-adoption Usage Behavior and Perceptions of Mobile Technology | Qingchuan Li、Yan Luximon | IJDesign Vol.12 No.3, 2018 | ✅ | ✅ |
| 362 | 为积极生活而设计：与失智症患者一起动起来 | Designing for Active Life: Moving and Being Moved Together with Dementia Patients | Helena Tobiasson、Yngve Sundblad、Åke Walldius、Anders Hedman | IJDesign Vol.9 No.3, 2015 | ✅ | ✅ |
| 363 | 二维与三维设计结合：面向老年人的新式包装 | Combining 2D and 3D Design for Novel Packaging for Older People | Yada Chavalkul、Andrew Saxon、Robert N. Jerrard | IJDesign Vol.5 No.1, 2011 | ✅ | ✅ |
| 364 | 主观幸福感在开放式辅具共创中的作用 | The Role of Subjective Well-Being in Co-Designing Open-Design Assistive Devices | Lieven De Couvreur、Walter Dejonghe、Jan Detand、Richard Goossens | IJDesign Vol.7 No.3, 2013 | ✅ | ✅ |
| 365 | 元胞自动机生成千鸟格：从涌现行为到时装系列 | Cellular Automata-Based Generative Design of Pied-de-poule Patterns using Emergent Behavior: Case Study of how Fashion Pieces can Help to Understand Modern Complexity | 洛・费斯、玛丽娜・图特斯 | IJDesign Vol.12 No.3, 2018 | ✅ | ✅ |
| 366 | 行为复杂性作为计算材料策略：五种编程模式 | Behavioral Complexity as a Computational Material Strategy | 马兹・霍比耶、玛雅・法格贝里・兰滕 | IJDesign Vol.13 No.2, 2019 | ✅ | ✅ |
| 367 | 计算式构图：美学、材料与交互设计 | Computational Compositions: Aesthetics, Materials, and Interaction Design | 米卡埃尔・维贝里、埃丽卡・罗布尔斯 | IJDesign Vol.4 No.2, 2010 | ✅ | ✅ |
| 368 | ML-Rapid：面向设计师的机器学习原型工具包 | Developing a Toolkit for Prototyping Machine Learning-Empowered Products: The Design and Evaluation of ML-Rapid | 孙凌云、Zhibin Zhou、Wenqi Wu、Yuyang Zhang、Rui Zhang、Wei Xiang | IJDesign Vol.14 No.2, 2020 | ✅ | ✅ |
| 369 | 为感知交叉而设计：设计概念的落地与检验 | Designing for Perceptual Crossing: Applying and Evaluating Design Notions | 伊娃・德克斯、皮埃尔・莱维、斯蒂芬・文斯维恩、勒内・安、基斯・奥弗贝克 | IJDesign Vol.6 No.3, 2012 | ✅ | ✅ |
| 370 | 以弹性运动表达复杂情感：银饰设计的新媒介 | Exploring Elastic Movement as a Medium for Complex Emotional Expression in Silver Design | 克里斯蒂娜・尼德雷尔 | IJDesign Vol.6 No.3, 2012 | ✅ | ✅ |
| 371 | 享乐触觉播放器：把振动写成皮肤的音乐 | The Hedonic Haptic Player | 安娜・瓦尔高、劳伦斯・博尔、本・卡希尔 | IJDesign Vol.11 No.3, 2017 | ✅ | ✅ |
| 372 | 迈向可穿戴与时尚交互的下一波 | Towards a Next Wave of Wearable and Fashionable Interactions | 奥斯卡・托米科、拉尔斯・哈尔奈斯、梁容辉、斯蒂芬・文斯维恩 | IJDesign Vol.11 No.3, 2017 | ✅ | ✅ |
| 373 | 换一把锤子：范式性创新对设计实践的含义 | Changing your Hammer: The Implications of Paradigmatic Innovation for Design Practice | Paul Gardien、Tom Djajadiningrat；Caroline Hummels、Aarnout Brombacher | IJDesign Vol.8 No.2, 2014 | ✅ | ✅ |
| 374 | 新产品开发中与设计团队的跨职能合作 | Cross-Functional Cooperation with Design Teams in New Product Development | Bo-Young Kim、Bum-Kyu Kang | IJDesign Vol.2 No.3, 2008 | ✅ | ✅ |
| 375 | 设计、风险与五家小型创意公司的新产品开发 | Design, Risk and New Product Development in Five Small Creative Companies | Robert N. Jerrard、Nick Barnes、Adele Reid | IJDesign Vol.2 No.1, 2008 | ✅ | ✅ |
| 376 | 设计创新光谱：设计对制造企业创新的影响 | The Design Innovation Spectrum: An Overview of Design Influences on Innovation for Manufacturing Companies | Jea Hoo Na、Youngok Choi、David Harrison | IJDesign Vol.11 No.2, 2017 | ✅ | ✅ |
| 377 | 影响中心设计：设计心理与行为效应的整合框架 | Impact-Centered Design: Introducing an Integrated Framework of the Psychological and Behavioral Effects of Design | Fokkinga、Desmet、Hekkert | IJDesign Vol.14 No.3, 2020 | ✅ | ✅ |
| 378 | 产品使用生命周期中的正向用户体验与人口因素 | Positive User Experience over Product Usage Life Cycle and the Influence of Demographic Factors | Yoon、Kim、Kang | IJDesign Vol.14 No.2, 2020 | ✅ | ✅ |
| 379 | 以造句法评估产品的象征意义 | Sentence Completion for Evaluating Symbolic Meaning | Kujala、Nurkka | IJDesign Vol.6 No.3, 2012 | ✅ | ✅ |
| 380 | 用户价值：竞争性理论与模型 | User Value: Competing Theories and Models | Boztepe | IJDesign Vol.1 No.2, 2007 | ✅ | ✅ |
| 381 | 非正式语境中的设计：恩卡尼尼卫生设施干预个案 | Designing for Informal Contexts: A Case Study of Enkanini Sanitation Intervention | 洛林·安博莱/ 马克·斯威林/ 穆根迪·K·姆里塔 | IJDesign Vol.10 No.3, 2016 | ✅ | ✅ |
| 382 | 泰国北部织造存续的设计路径与落地 | Potential Areas for Design and Its Implementation to Enable the Future Viability of Weaving Practices in Northern Thailand | 迪萨亚·楚达斯里/ 斯图尔特·沃克/ 马丁·埃文斯 | IJDesign Vol.14 No.1, 2020 | ✅ | ✅ |
| 383 | 面向低资源情境的整体性情境设计框架 | Towards A Framework for Holistic Contextual Design for Low-Resource Settings | 克拉拉·B·阿兰达-扬/ 桑托什·贾格塔普/ 詹姆斯·莫尔特里 | IJDesign Vol.10 No.3, 2016 | ✅ | ✅ |
| 384 | 把「网络化城市」的产品连根拔起 | Uprooting Products of the Networked City | 约恩·克努森 | IJDesign Vol.8 No.1, 2014 | ✅ | ✅ |
| 385 | 数字产品服务系统共创中原型的新角色 | The (New) Roles of Prototypes During the Co-Development of Digital Product Service Systems | 玛伊克·克莱因斯曼、马丁·滕·伯默 | IJDesign Vol.14 No.1, 2020 | ✅ | ✅ |
| 386 | 食物设计卡牌：为食物设计流程提供支撑 | Supporting Food Design Processes: Development of Food Design Cards | 李英实、卡罗拉·布罗伊尔、亨德里克·N·J·希弗斯坦 | IJDesign Vol.14 No.2, 2020 | ✅ | ✅ |
| 387 | 数字—实体工具包与外行设计的未开发可能 | Investigating the Unexplored Possibilities of Digital–Physical Toolkits in Lay Design | 吉多·赫尔曼斯 | IJDesign Vol.8 No.2, 2014 | ✅ | ✅ |
| 388 | 面向同步分布式产品设计评审的协作 3D 工作台 | Collaborative 3D Workspace and Interaction Techniques for Synchronous Distributed Product Design Reviews | 南 Tek-Jin、Kyung Sakong | IJDesign Vol.3 No.1, 2009 | ✅ | ✅ |
| 389 | 招聘广告中的平面设计师能力构成：英国文档分析 | Graphic Designer Wanted: A Document Analysis of the Described Skill Set of Graphic Designers in Job Advertisements from the United Kingdom | 保罗·罗伯托·尼科莱蒂·焦布琴斯基、奥斯卡·佩尔松 | IJDesign Vol.11 No.2, 2017 | ✅ | ✅ |
| 390 | 以活动理论培养学生为（交互）行动做准备 | Preparing Students for (Inter-)Action with Activity Theory | 苏珊娜·伯德克、克莱门斯·尼兰斯泰德·克洛克莫塞 | IJDesign Vol.6 No.3, 2012 | ✅ | ✅ |
| 391 | 默会的理解：设计师在采集与传递匠人技艺中的角色 | A Tacit Understanding: The Designer's Role in Capturing and Passing on the Skilled Knowledge of Master Craftsmen | 妮古拉·伍德、克里斯·拉斯特、格雷斯·霍恩 | IJDesign Vol.3 No.3, 2009 | ✅ | ✅ |
| 392 | 简报之外：芬兰工业设计咨询实践的访谈研究 | Briefing Beyond Documentation: An Interview Study on Industrial Design Consulting Practices in Finland | 朴胜浩、奥斯卡·佩尔松 | IJDesign Vol.12 No.3, 2018 | ✅ | ✅ |
| 393 | 信息型展览里的观众注意力与传播效果 | Visitor Attention and Communication in Information-Based Exhibitions | Soyeon Kim、Hyunju Lee | IJDesign Vol.10 No.2, 2016 | ✅ | ✅ |
| 394 | 概念表征的视觉质量与动画如何塑造用户反馈 | Effect of Visual Quality and Animation of Concept Representations on Users' Responses to Early Design Concepts: A Study on the Adaptive Patient Room Concept | Derya Ozcelik Buskermolen、Jacques Terken、Berry Eggen、Evert van Loenen | IJDesign Vol.9 No.1, 2015 | ✅ | ✅ |
| 395 | 建筑动画的电影技法及其对观者判断的影响 | Cinematographic Techniques in Architectural Animations and Their Effects on Viewers' Judgment | Eui-Jee Hah、Peter Schmutz、Alexandre N. Tuch、Klaus Opwis、Doris Agotai、Martin Wiedmer | IJDesign Vol.2 No.3, 2008 | ✅ | ✅ |
| 396 | 从抽象到可感：以体验地图支撑体验愿景的物质化 | From Abstract to Tangible: Supporting the Materialization of Experiential Visions with the Experience Map | Serena Camere、Hendrik N. J. Schifferstein、Monica Bordegoni | IJDesign Vol.12 No.2, 2018 | ✅ | ✅ |
| 397 | 店铺视觉复杂度与消费者情绪反应 | Store Design: Visual Complexity and Consumer Responses | Ju Yeun Jang、Eunsoo Baek、So-Yeon Yoon、Ho Jung Choo | IJDesign Vol.12 No.2, 2018 | ✅ | ✅ |
| 398 | 网站设计、自我一致性与心流对行为意图的影响 | The Effects of Website Designs, Self-Congruity, and Flow on Behavioral Intention | Erin Cho、Youn-Kyung Kim | IJDesign Vol.6 No.2, 2012 | ✅ | ✅ |
| 399 | 商务型产品人格与性能质量感知 | The Effect of a Business-like Personality on the Perceived Performance Quality of Products | Ruth Mugge | IJDesign Vol.5 No.3, 2011 | ✅ | ✅ |
| 400 | 驾驶者真正想要什么：汽车用户需求维度 | What Drivers Really Want: Investigating Dimensions in Automobile User Needs | Dimitrios Gkouskos、Carl Jörgen Normark、Sus Lundgren | IJDesign Vol.8 No.1, 2014 | ✅ | ✅ |
| 401 | 利益相关者对工业设计选材与制造的影响 | Influence of Stakeholders on Industrial Design Materials and Manufacturing Selection | 欧文·佩德格利 | IJDesign Vol.3 No.1, 2009 | ✅ | ✅ |
| 402 | 设计奖项的认知落差：从业者眼中的奖项 | Mind the Gap: Perceptions of Design Awards from the Wild | 詹姆斯·A·塞尔夫 | IJDesign Vol.8 No.3, 2014 | ✅ | ✅ |
| 403 | 保护与欣赏：用户中心设计的伦理正当性 | Protect and Appreciate - Notes on the Justification of User-Centered Design | 图尔卡·凯诺宁 | IJDesign Vol.4 No.1, 2010 | ✅ | ✅ |
| 404 | T 形的位移：第四工业时代的交互设计师 | T-Shifting Identities and Practices: Interaction Designers in the Fourth Industrial Age | 杰米·斯蒂恩、乔·布里格斯、乔伊·易 | IJDesign Vol.14 No.3, 2020 | ✅ | ✅ |
| 405 | 特教学校增强体育馆的共情设计与体感学习游戏 | An Empathic Design Approach to an Augmented Gymnasium in a Special Needs School Setting | Issey Takahashi、Mika Oki、Baptiste Bourreau、Itaru Kitahara、Kenji Suzuki | IJDesign Vol.12 No.3, 2018 | ✅ | ✅ |
| 406 | 用户知道设计师在想什么吗：说服意图的推断 | Do Users Know What Designers Are Up To? Product Experience and the Inference of Persuasive Intentions | 内森·克里利 Nathan Crilly | IJDesign Vol.5 No.3, 2011 | ✅ | ✅ |
| 407 | 流畅性：增强空间中的体验品质 | Fluency as an Experiential Quality in Augmented Spaces | 约纳斯·勒夫格伦 Jonas Löwgren | IJDesign Vol.1 No.3, 2007 | ✅ | ✅ |
| 408 | 吵闹的产品：外观还是声音主导吵闹感 | Noisy Products: Does Appearance Matter? | 安娜·芬科 Anna Fenko、亨德里克·N·J·希弗斯坦 Hendrik N. J. Schifferstein、保罗·海克特 Paul Hekkert | IJDesign Vol.5 No.3, 2011 | ✅ | ✅ |
| 409 | 接近性：自动门运动如何被读作手势 | Approachability: How People Interpret Automatic Door Movement as Gesture | 温迪·朱、莱拉·塔卡亚玛 | IJDesign Vol.3 No.2, 2009 | ✅ | ✅ |
| 410 | 交互中的行为设计：以审美体验为设计机制 | Designing Behavior in Interaction: Using Aesthetic Experience as a Mechanism for Design | 菲利普·R·罗斯、斯蒂芬·A·G·文斯维恩 | IJDesign Vol.4 No.2, 2010 | ✅ | ✅ |
| 411 | 行为启发式：以简单规则重框设计问题 | Exploring Problem-framing through Behavioural Heuristics | 丹·洛克顿、大卫·J·哈里森、丽贝卡·凯恩、内维尔·A·斯坦顿、保罗·詹宁斯 | IJDesign Vol.7 No.1, 2013 | ✅ | ✅ |
| 412 | 理解动态而多样的使用情境的设计 | Understanding Design for Dynamic and Diverse Use Situations | 米克·范德拜尔-布劳维尔、玛莎·范德福特 | IJDesign Vol.8 No.2, 2014 | ✅ | ✅ |
| 413 | 平衡游戏规则：小组头脑风暴的创意产出优化 | Balancing Game Rules for Improving Creative Output of Group Brainstorms | 尼科·维赫特、瓦伦丁·维施、阿诺德·维尔梅伦、胡布·德·里德、若尔特·海德／代尔夫特理工大学工业设计工程学院 | IJDesign Vol.13 No.1, 2019 | ✅ | ✅ |
| 414 | 以边界物促进匠人与设计师的知识交流与协作 | Enhancing Knowledge Exchange and Collaboration Between Craftspeople and Designers Using the Concept of Boundary Objects | 莎拉·S·S·B·苏伊卜、乔·M·L·范恩赫伦、马塞尔·R·M·克鲁尔 | IJDesign Vol.14 No.1, 2020 | ✅ | ✅ |
| 415 | 概念设计中的信息使用：既有分类与新方法 | Information Use in Conceptual Design: Existing Taxonomies and New Approaches | 安德鲁·J·沃德豪斯、威廉·J·艾恩／斯特拉思克莱德大学 | IJDesign Vol.4 No.3, 2010 | ✅ | ✅ |
| 416 | 网络自助服务中的创造力支持：九条设计原则 | Supporting Creativity Within Web-based Self-services | 伊丽莎白·M·格伯、凯特琳·K·马丁／西北大学 | IJDesign Vol.6 No.1, 2012 | ✅ | ✅ |
| 417 | 网站视觉信息不确定性与情绪的文化关系 | Exploration in Emotion and Visual Information Uncertainty of Websites in Culture Relations | 蔡子薇、张恬君、庄明振、王鼎铭 | IJDesign Vol.2 No.2, 2008 | ✅ | ✅ |
| 418 | 新复古风格：包装设计中的时髦与真实 | Hip and Authentic: Defining Neo-Retro Style in Package Design | 弗兰克·塞尔艾、丽丝·马尼耶、扬·斯库尔曼斯 | IJDesign Vol.14 No.1, 2020 | ✅ | ✅ |
| 419 | 设计师与营销者如何协作支撑消费者幸福 | How Designers and Marketers Can Work Together to Support Consumers' Happiness | 玛丽亚·赛克斯耶尔维、卡塔里娜·赫伦 | IJDesign Vol.7 No.3, 2013 | ✅ | ✅ |
| 420 | 产品图片与品牌名对中文隐喻广告记忆的影响 | Impact of Product Pictures and Brand Names on Memory of Chinese Metaphorical Advertisements | 林品章、杨朝明 | IJDesign Vol.4 No.1, 2010 | ✅ | ✅ |
| 421 | 正向描绘疼痛：以患者自绘图片确立情感化视觉品质 | Positively Picturing Pain? Using Patient-generated Pictures to Establish Affective Visual Design Qualities | 凯瑟琳·斯通斯 | IJDesign Vol.7 No.1, 2013 | ✅ | ✅ |
| 422 | 麻醉用药模板的实践中心设计：减少手术室用药差错 | Practice-Centered Design of an Anesthesia Medication Template to Reduce Medication Handling Errors in the Operating Room | 阿克塞尔·勒斯勒、艾略特·格里格、莉莎白·马丁等 | IJDesign Vol.13 No.1, 2019 | ✅ | ✅ |
| 423 | 物联网服务与系统设计成功的前因：制造业双案例 | The Antecedents of Successful IoT Service and System Design: Cases from the Manufacturing Industry | 德尼兹·萨亚尔、厄兹莱姆·埃尔 | IJDesign Vol.12 No.1, 2018 | ✅ | ✅ |
| 424 | 操作恼人电子产品时的用户特征与行为 | User Characteristics and Behaviour in Operating Annoying Electronic Products | 金彩中 | IJDesign Vol.8 No.1, 2014 | ✅ | ✅ |
| 425 | 感知与被感知：交互中的共享知觉与知觉交汇 | Perceiving While Being Perceived | 帕特里齐亚·马蒂 Patrizia Marti（意大利锡耶纳大学传播科学系） | IJDesign Vol.4 No.2, 2010 | ✅ | ✅ |
| 426 | 舞者研究：从身体经验走向交互设计 | Studies of Dancers: Moving from Experience to Interaction Design | 连·洛克 Lian Loke、托妮·罗伯逊 Toni Robertson（澳大利亚悉尼科技大学） | IJDesign Vol.4 No.2, 2010 | ✅ | ✅ |
| 427 | 耦合之美：一场不可能的婚姻 | The Aesthetics of Coupling: An Impossible Marriage | 卢卡斯·范·坎彭豪特 Lukas Van Campenhout、克里斯托弗·瓦埃斯 Kristof Vaes（安特卫普大学产品设计系）、约普·弗伦斯 Joep Frens、卡罗琳·胡梅尔斯 Caroline Hummels（埃因霍温理工大学工业设计系） | IJDesign Vol.14 No.2, 2020 | ✅ | ✅ |
| 428 | 交互性属性：面向表达导向的交互设计 | Interactivity Attributes for Expression-oriented Interaction Design | 林永景 Youn-kyung Lim、李相秀 Sang-Su Lee、金多贞 Da-jung Kim（韩国科学技术院 KAIST 工业设计系） | IJDesign Vol.5 No.3, 2011 | ✅ | ✅ |
| 429 | 幽默产品案例研究：Giggle Popper 原则贯穿设计过程的检验 | Products with A Sense of Humor: Case Study of Humorous Products with Giggle Popper | 余沇洙（Yeonsu Yu，白石大学）、南卓晋（Tek-Jin Nam，韩国科学技术院 KAIST） | IJDesign Vol.11 No.1, 2017 | ✅ | ✅ |
| 430 | 唤起性平衡：以互动赋权为目标的情感交互体验品质 | Evocative Balance: Designing for Interactional Empowerment | 安娜·斯托尔（Anna Ståhl，瑞典计算机科学研究所）、约纳斯·勒夫格伦（Jonas Löwgren，马尔默大学）、克里斯蒂娜·胡克（Kristina Höök，皇家理工学院 KTH） | IJDesign Vol.8 No.1, 2014 | ✅ | ✅ |
| 431 | 素描想象体验：经由生动人工物从操作走向反思 | Sketching Imaginative Experiences: From Operation to Reflection via Lively Interactive Artifacts | 周凯能（Kenny K. N. Chow，中国香港理工大学） | IJDesign Vol.12 No.2, 2018 | ✅ | ✅ |
| 432 | 从着迷到新意义：以自动驾驶汽车理解用户期待的时间层 | Travelling from Fascination to New Meanings: Understanding User Expectations Through a Case Study of Autonomous Cars | 英格丽德·彼得松（Ingrid Pettersson，查尔姆斯理工大学／沃尔沃汽车集团） | IJDesign Vol.11 No.2, 2017 | ✅ | ✅ |
| 433 | 产品生态：理解社会性产品使用与支撑设计文化 | The Product Ecology: Understanding Social Product Use and Supporting Design Culture | 乔迪·福利齐／Jodi Forlizzi（卡内基梅隆大学设计学院） | IJDesign Vol.2 No.1, 2007 | ✅ | ✅ |
| 434 | 通用产品设计的分析框架与表征 | A Framework and Representation for Universal Product Design | 丹尼尔·A·麦克亚当斯／Daniel A. McAdams、文森特·科斯托维奇／Vincent Kostovich（得克萨斯农工大学） | IJDesign Vol.5 No.1, 2011 | ✅ | ✅ |
| 435 | 用户—产品交互的感知信息：以吸尘器为例 | Perceptual Information for User-Product Interaction: Using Vacuum Cleaner as Example | 陈立豪／Li-Hao Chen、李昌范／Chang-Franw Lee（中国台湾云林科技大学设计研究所） | IJDesign Vol.2 No.1, 2008 | ✅ | ✅ |
| 436 | 高级驾驶辅助系统的设计要求：中瑞驾驶员差异 | Requirements for the Design of Advanced Driver Assistance Systems – The Differences between Swedish and Chinese Drivers | 安德斯·林格伦／Anders Lindgren、陈芳／Fang Chen、帕特里克·W·乔丹／Patrick W. Jordan、张海新／Haixin Zhang（查尔姆斯理工大学；大连海事大学中欧可用性中心） | IJDesign Vol.2 No.2, 2008 | ✅ | ✅ |
| 437 | 可穿戴健康技术的配饰路径：一个人本主义方案 | Wearable Health Technology Design: A Humanist Accessory Approach | 特丽娜·默勒（丹麦科灵设计学院）／莎拉·凯特利（英国爱丁堡大学） | IJDesign Vol.11 No.3, 2017 | ✅ | ✅ |
| 438 | "我可以穿这个吗"：穿着动态织物融合服装与数字表达 | "Can I Wear This?" Blending Clothing and Digital Expression by Wearing Dynamic Fabric | 安杰拉·麦基（埃因霍温理工大学／飞利浦照明研究）、罗恩·瓦卡里（埃因霍温理工／西蒙弗雷泽大学）、斯蒂芬·文斯维恩、奥斯卡·托米科（ELISAVA） | IJDesign Vol.11 No.3, 2017 | ✅ | ✅ |
| 439 | 首次机器人用户的适应画像：适应模式与设计启示 | Adaptation Profiles in First-Time Robot Users: Towards Understanding Adaptation Patterns and Their Implications for Design | 胡安·蒙塔尔万（韩国KAIST工业设计系）、申熙善（KAIST科技政策研究生院）、弗朗西斯科·库埃利亚尔（秘鲁PUCP先进制造中心）、李建杓（KAIST） | IJDesign Vol.11 No.1, 2017 | ✅ | ✅ |
| 440 | 走向女性偏好设计：一项探索性研究 | Towards Female Preferences in Design – A Pilot Study | 薛丽珊、严清泉（新加坡国立大学建筑系） | IJDesign Vol.1 No.3, 2007 | ✅ | ✅ |
| 441 | 群体音乐即兴系统：十年设计研究教育实践 | Designing Group Music Improvisation Systems: A Decade of Design Research in Education | 巴特·J·亨赫费尔德（Bart J. Hengeveld）、马蒂亚斯·芬克（Mathias Funk）（埃因霍温理工大学未来日常组） | IJDesign Vol.15 No.2, 2021 | ✅ | ✅ |
| 442 | 相同但更好：为渐进式创新而设计的实践 | The Same, but Better: Understanding the Practice of Designing for Incremental Innovation in Web Design | 迈克尔·莫泽·比斯克亚尔（Michael Mose Biskjaer）、彼得·达尔茨加德（Peter Dalsgaard）、金·哈尔斯科夫（Kim Halskov）（奥胡斯大学数字创意中心） | IJDesign Vol.13 No.3, 2019 | ✅ | ✅ |
| 443 | 以开放式挑衅把田野带进陈列室 | Designing to Bring the Field to the Showroom through Open-ended Provocation | 珍妮特·凯利（Janet Kelly）（南丹麦大学 SPIRE 中心）、斯蒂芬·A·G·文斯维恩（Stephan A. G. Wensveen）（埃因霍温理工大学工业设计系） | IJDesign Vol.8 No.2, 2014 | ✅ | ✅ |
| 444 | 观众知识：暴露型外行知识在类型动画制作中的应用 | Viewer Knowledge: Application of Exposure-based Layperson Knowledge in Genre-specific Animation Production | 瓦伦泰因·维施（Valentijn Visch）（代尔夫特理工大学）、埃德·坦（Ed Tan）（阿姆斯特丹大学）、丹尼尔·萨克斯（Daniel Saakes）（韩国科学技术院） | IJDesign Vol.9 No.1, 2015 | ✅ | ✅ |
| 445 | 装饰手册：迈耶的纹样体系与设计法则 | A Handbook of Ornament | Franz Sales Meyer | Internet Archive 公有领域扫描本，1898 年初版｜http://www.archive.org/details/handbookoforname00meye | ✅ | ✅ |
| 446 | 纹样及其应用：设计对材料与工艺的服从 | Ornament & Its Application | Lewis F. Day | Internet Archive 公有领域扫描本，1904 年初版｜Internet Archive 馆藏扫描本 | ✅ | ✅ |
| 447 | 印刷的技艺：莫里斯与凯尔姆斯科特出版社 | The Art and Craft of Printing | William Morris | Internet Archive 公有领域扫描本，1902 年 H. M. O'Kane 编本｜Internet Archive 扫描本（2007 年数字化） | ✅ | ✅ |
| 448 | 绘画基础分科教程：汉密尔顿的描形与明暗法则 | The Elements of Drawing in Its Various Branches | George Hamilton | Internet Archive 公有领域扫描本，1812 年初版｜Internet Archive 馆藏扫描本 | ✅ | ✅ |
| 449 | 日本住宅及其周边：莫尔斯的民居构造与装饰实录 | Japanese Homes and Their Surroundings | 爱德华·S·莫尔斯 | Internet Archive 公有领域扫描本，1885 年初版（1886 年第二版） | ✅ | ✅ |
| 450 | 家具上的艺术装饰：斯波福德的家具风格史与陈设指南 | Art Decoration Applied to Furniture | 哈丽特·普雷斯科特·斯波福德 | Internet Archive 公有领域扫描本，1878 年初版（archive.org/details/artdecorationapp00spof） | ✅ | ✅ |
| 451 | 橱柜匠与家具师制图册：谢拉顿附录卷家具图式详解 | The Cabinet-Maker and Upholsterer's Drawing-Book, Appendix | 托马斯·谢拉顿 | Internet Archive 公有领域扫描本，1793 年初版 | ✅ | ✅ |
| 452 | 美国柱式教程下卷：韦尔的拱券穹顶与楼梯作图法 | The American Vignola, Part II | 威廉·R·韦尔 | Internet Archive 公有领域扫描本，1906 年版权页（序言作于 1905 年） | ✅ | ✅ |
| 453 | 现代画家：罗斯金论艺术伟大性 | Modern Painters, Vols. I and II | 约翰·罗斯金 | Internet Archive 公有领域扫描本，1885 年纽约 John B. Alden 合卷版｜https://archive.org/details/modernpainters12rusk | ✅ | ✅ |
| 454 | 花园配色方案：杰基尔的色彩花境 | Colour Scheme in the Flower Garden | 格特鲁德·杰基尔 | Internet Archive 公有领域扫描本，1911 年 Country Life 版｜https://archive.org/details/colourschemeinf00jekygoog | ✅ | ✅ |
| 455 | 园林设计随笔：自然与规则之辨 | An Essay on Design in Gardening | 乔治·史密斯 | Internet Archive 公有领域扫描本，1768 年伦敦 Benjamin White 初版｜https://archive.org/details/anessayondesigni00masoiala | ✅ | ✅ |
| 456 | 透视绘画艺术：几何与机械方法 | The Art of Drawing in Perspective | 查尔斯·弗雷德里克·帕灵顿 | Internet Archive 公有领域扫描本，1797 年伦敦第六版｜https://archive.org/details/artdrawinginper00unkngoog | ✅ | ✅ |
| 457 | 宠物犬行为特质赋能车内情感交互 | Using Pet-Dog Behavior Traits to Enhance the Emotional Experience of In-Car Interaction | Yea-Kyung Row、Se-Young Kim、Tek-Jin Nam | IJDesign 14(1), 2020 | ✅ | ✅ |
| 458 | 零售环境顾客体验的整体概念框架 | A Holistic Framework for Conceptualizing Customer Experiences in Retail Environments | Ann Petermans、Wim Janssens、Koenraad Van Cleempoel | IJDesign 7(2), 2013 | ✅ | ✅ |
| 459 | 获取消费者共识的认知结构模型 | An Application of Implementing a Cognitive Structure Model to Obtain Consensus from Consumers | Ming-Hsuan Hsieh、Cheng-Yong Huang、Ding-Bang Luh、Shuo-Fang Liu、Chia-Hsiang Ma | IJDesign 7(2), 2013 | ✅ | ✅ |
| 460 | 支撑社会连接的雪球灯设计研究 | Designing to Support Social Connectedness: The Case of SnowGlobe | Thomas Visser、Martijn H. Vastenburg、David V. Keyson | IJDesign 5(3), 2011 | ✅ | ✅ |
| 461 | 情境·意图·偏好：智能家居的交互式意图编程 | Addressing the Need to Capture Scenarios, Intentions and Preferences: Interactive Intentional Programming in the Smart Home | Mathias Funk、Lin-Lin Chen、Shao-Wen Yang、Yen-Kuang Chen | IJDesign Vol.12 No.1, 2018 | ✅ | ✅ |
| 462 | 游戏引擎模拟用户情境：海事设计的实时探索 | Design and Computer Simulated User Scenarios: Exploring Real-time 3D Game Engines and Simulation in the Maritime Sector | Snorre Hjelseth、Andrew Morrison、Kjetil Nordby | IJDesign Vol.9 No.3, 2015 | ✅ | ✅ |
| 463 | 供应商网站能启发灯具设计师吗 | Supplier Websites: Could They be Inspiring to Lighting Designers? | Jarmila A. Kopecka、Sicco C. Santema、Erik Jan Hultink | IJDesign Vol.4 No.1, 2010 | ✅ | ✅ |
| 464 | 路径依赖：英格兰西北户外用品业的全球崛起 | Path-dependent Foundation of Global Design-driven Outdoor Trade in the Northwest of England | Mary B. Rose、Terence Love、Mike Parsons | IJDesign Vol.1 No.3, 2007 | ✅ | ✅ |
| 465 | 装饰书籍插画：克雷恩的书页装饰设计体系 | Of the Decorative Illustration of Books Old and New | 沃尔特·克莱恩 | Internet Archive 公有领域扫描本，1896｜https://archive.org/details/cu31924029555467 | ✅ | ✅ |
| 466 | 费索莱法则：罗斯金的素描与色彩教学体系 | The Laws of Fésole | 约翰·罗斯金 | Internet Archive 公有领域扫描本，1879｜https://archive.org/details/lawsoffesole0001john | ✅ | ✅ |
| 467 | 装饰艺术的主张：克莱恩论艺术与社会生活 | The Claims of Decorative Art | 沃尔特·克莱恩 | Internet Archive 公有领域扫描本，1892｜https://archive.org/details/claimsofdecoocad00cranuoft | ✅ | ✅ |
| 468 | 金属珐琅工艺：费舍尔的珐琅技法与配色手册 | The Art of Enamelling upon Metal | 亚历山大·费舍尔 | Internet Archive 公有领域扫描本，1906｜https://archive.org/details/the-art-of-enamelling-upon-metal-alexander-fisher-1906 | ✅ | ✅ |
| 469 | 建筑与绘画讲座：罗斯金论真实与高贵 | Lectures on Architecture and Painting | John Ruskin | Internet Archive 公有领域扫描本，1853 年爱丁堡讲演、1902 年第九千册｜https://archive.org/details/lecturesonarchi00ruskgoog | ✅ | ✅ |
| 470 | 民用建筑装饰论：古典秩序与比例 | A Treatise on the Decorative Part of Civil Architecture | William Chambers；Gwilt 编注 | Internet Archive 公有领域扫描本，1825 年 Gwilt 编注版｜https://archive.org/details/treatiseondecora02cham | ✅ | ✅ |
| 471 | 建筑史教程：文明与风格的通史 | A History of Architecture（A Text-book of the History of Architecture） | Alfred Dwight Foster Hamlin | Internet Archive 公有领域扫描本，1896 年｜https://archive.org/details/atextbookhistor01hamlgoog | ✅ | ✅ |
| 472 | 美国建筑故事：从殖民到摩天楼 | The Story of Architecture in America（The Story of Architecture） | Thomas E. Tallmadge | Internet Archive 公有领域扫描本，1927 年｜https://archive.org/details/storyofarchitect0000thom | ✅ | ✅ |
| 473 | 室内装饰的艺术：以线条与色调经营居住的舞台布景 | The Art of Interior Decoration | 格蕾丝·伍德、艾米莉·伯班克 | Internet Archive 公有领域扫描本，1917（1916 年版权）｜https://archive.org/details/artofinteriordec0000unse_h5m2 | ✅ | ✅ |
| 474 | 英国的规则式花园：建筑师的园林设计史论战 | The Formal Garden in England | 雷金纳德·布卢姆菲尔德；插图 F. 伊尼戈·托马斯 | Internet Archive 公有领域扫描本，1901（1892 年初版，本卷为第三版）｜https://archive.org/details/formalgardenine01thomgoog | ✅ | ✅ |
| 475 | 景观造园的艺术：雷普顿的红皮书与固定原则 | The Art of Landscape Gardening | 汉弗莱·雷普顿；约翰·诺伦编 | Internet Archive 公有领域扫描本，1907（诺伦编本，辑《草图与提示》《理论与实践》二书）｜https://archive.org/details/artoflandscapega00rept | ✅ | ✅ |
| 476 | 漫画的艺术：从蛋形比例到夸张的法则 | The Art of Caricature | 格兰特·赖特 | Internet Archive 公有领域扫描本，1903｜https://archive.org/details/artofcaricature00wrig_0 | ✅ | ✅ |
| 477 | 蚀刻与蚀刻家：针刻铜版的心智与技艺 | Etching and Etchers | Philip Gilbert Hamerton | Internet Archive 公有领域扫描本，1868 年初版（本扫描本为 1892 年第六版）｜https://archive.org/details/etchingetchers0000unse | ✅ | ✅ |
| 478 | 英语印刷简史：从卡克斯顿到凯尔姆斯科特 | A Short History of English Printing | Henry R. Plomer | Internet Archive 公有领域扫描本，1900 年初版（本为 1915 年第二版）｜https://archive.org/details/shorthistoryofen0000henr | ✅ | ✅ |
| 479 | 木雕艺术：业余者实用指南与艺术简史 | The Art of Wood-Carving | George Alfred Rogers | Internet Archive 公有领域扫描本，1867｜https://archive.org/details/artwoodcarving00rogegoog | ✅ | ✅ |
| 480 | 永恒的欢乐：艺术的政治经济学 | A Joy for Ever | John Ruskin | Internet Archive 公有领域扫描本，1857 年初版（曼彻斯特两讲，本为 1904 年 George Allen 版）｜https://archive.org/details/joyforever0000john_o6z9 | ✅ | ✅ |
| 481 | 美感论：审美价值的自然主义心理学体系 | The Sense of Beauty | George Santayana | Internet Archive 公有领域扫描本，1896｜https://archive.org/details/bwb_P9-AUQ-644 | ✅ | ✅ |
| 482 | 花卉的色彩：从雄蕊到花瓣的进化配色律 | The Colours of Flowers | Grant Allen | Internet Archive 公有领域扫描本，1882（1891 年重印）｜https://archive.org/details/in.ernet.dli.2015.110317 | ✅ | ✅ |
| 483 | 历代服饰：从古埃及到二十世纪的服装类型史 | Historic Costume | Katherine Morris Lester | Internet Archive 公有领域扫描本，1925｜https://archive.org/details/historiccostume0000kath_f3i2 | ✅ | ✅ |
| 484 | 建筑的诗学：一座建筑对心灵意味着什么 | The Poetry of Architecture | Frank Rutter | Internet Archive 公有领域扫描本，1924｜https://archive.org/details/poetryofarchitec0000fran | ✅ | ✅ |
| 485 | 旧瓷闲话：海登的英国瓷器收藏指南 | CHATS ON OLD CHINA | Arthur Hayden | Internet Archive 公有领域扫描本，1904 年初版｜https://archive.org/details/india.history.resource.100190 | ✅ | ✅ |
| 486 | 旧瓷之书：摩尔的英美蓝白瓷收藏指南 | THE OLD CHINA BOOK: INCLUDING STAFFORDSHIRE, WEDGWOOD, LUSTRE, AND OTHER ENGLISH POTTERY AND PORCELAIN | N. Hudson Moore | Internet Archive 公有领域扫描本，1903 年初版｜https://archive.org/details/in.ernet.dli.2015.156494 | ✅ | ✅ |
| 487 | 珐琅与珐琅工艺：釉料配制的实用手册 | ENAMELS AND ENAMELLING | Paul Randau | Internet Archive 公有领域扫描本，1912 年第二英文增订版｜https://archive.org/details/in.ernet.dli.2015.38388 | ✅ | ✅ |
| 488 | 旧锡器闲话：马塞的锡器收藏与辨伪指南 | CHATS ON OLD PEWTER | H. J. L. J. Massé | Internet Archive 公有领域扫描本，1911 年初版｜https://archive.org/details/chatsonoldpewter00mass | ✅ | ✅ |
| 489 | 珠宝闲话：达文波特的历代首饰形制分类指南 | Jewellery | Cyril Davenport | Internet Archive 公有领域扫描本，1905｜来源 URL：https://archive.org/details/jewellery00davegoog | ✅ | ✅ |
| 490 | 旧铜旧黄铜闲话：伯吉斯的金属古物收藏指南 | Chats on Old Copper and Brass | Fred W. Burgess | Internet Archive 公有领域扫描本，1914｜来源 URL：https://archive.org/details/chatsonoldcopper0000fred | ✅ | ✅ |
| 491 | 埃及装饰艺术：佩特里的纹样源流五讲 | Egyptian Decorative Art | W. M. Flinders Petrie | Internet Archive 公有领域扫描本，1895｜来源 URL：https://archive.org/details/in.gov.ignca.12725 | ✅ | ✅ |
| 492 | 旧银与旧谢菲尔德镀银：奥基的戳记鉴定大典 | Old Silver and Old Sheffield Plate | Howard Pitcher Okie | Internet Archive 公有领域扫描本，1928｜来源 URL：https://archive.org/details/oldsilveroldshef0000howa_y6i9 | ✅ | ✅ |
| 493 | 刺绣装帧：达文波特论英国刺绣书衣的源流与分类 | English Embroidered Bookbindings | 西里尔·达文波特 | Internet Archive 公有领域扫描本，1899｜来源 URL：https://archive.org/details/englishbookbindings00davenuoft | ✅ | ✅ |
| 494 | 旧蕾丝与针绣闲话：洛斯的蕾丝鉴别与英国刺绣史 | Chats on Old Lace and Needlework | 艾米莉·利·洛斯 | Internet Archive 公有领域扫描本，1908｜来源 URL：https://archive.org/details/cu31924014066298 | ✅ | ✅ |
| 495 | 手工织机：托德的小学织造教学手册 | Hand-Loom Weaving | 玛蒂·菲普斯·托德 | Internet Archive 公有领域扫描本，1902 年初版（本为 1914 年修订版）｜来源 URL：https://archive.org/details/handloomweaving0000matt | ✅ | ✅ |
| 496 | 印度工艺美术：伯德伍德的印度万神殿与百工图志 | The Industrial Arts of India | 乔治·克里斯托弗·莫尔斯沃思·伯德伍德 | Internet Archive 公有领域扫描本，1880｜来源 URL：https://archive.org/details/S0001967 | ✅ | ✅ |
| 497 | 现代插画：佩内尔的黑白画艺术与方法论 | Modern Illustration | 约瑟夫·佩内尔 | Internet Archive 公有领域扫描本，1895｜https://archive.org/details/modernillustrati00penn | ✅ | ✅ |
| 498 | 木刻大师：林顿以刻工之眼重写木版画史 | The Masters of Wood-Engraving | 威廉·詹姆斯·林顿 | Internet Archive 公有领域扫描本，1889｜https://archive.org/details/gri_33125010483309 | ✅ | ✅ |
| 499 | 木版印刷：以日本技法为本的木刻套色手册 | Wood-Block Printing | 弗兰克·莫利·弗莱彻 | Internet Archive 公有领域扫描本，1916｜https://archive.org/details/dli.bengal.10689.10473 | ✅ | ✅ |
| 500 | 日本彩色版画：按时代重排的浮世绘全史 | Japanese Colour Prints | 劳伦斯·比尼恩、J. J. 奥布莱恩·塞克斯顿 | Internet Archive 公有领域扫描本，1923｜https://archive.org/details/japanesecolourpr01biny | ✅ | ✅ |
| 501 | 家居装典：住宅营造、室内陈饰与庭院花木指南 | Our Homes and Their Adornments; or, How to Build, Finish, Furnish and Adorn a Home | 阿尔蒙·克洛瑟·瓦尼等多位分科作者执笔 | Internet Archive 公有领域扫描本，1884｜来源 URL：https://archive.org/details/ourhomestheirado01varn | ✅ | ✅ |
| 502 | 旧家具之书：从旧橡木到帝国式的鉴藏指南 | The Old Furniture Book | N.哈德森·摩尔 | Internet Archive 公有领域扫描本，1903｜来源 URL：https://archive.org/details/oldfurniturebook0000nhud_e8u6 | ✅ | ✅ |
| 503 | 服饰之史：从埃及到裁剪纸样的服装结构史 | A History of Costume | 卡尔·克勒原著，艾玛·冯·西哈尔特编订 | Internet Archive 公有领域扫描本，1928（克勒原著约成于 1870 年代前）｜来源 URL：https://archive.org/details/historyofcost00khle | ✅ | ✅ |
| 504 | 装饰字母谱：自古至今的书写图版与罗马字母解析 | The Book of Ornamental Alphabets, Ancient and Modern, from the Eighth to the Nineteenth Century; with Numerals | 弗里曼·盖奇·德拉莫特 | Internet Archive 公有领域扫描本，1859（第二版）｜来源 URL：https://archive.org/details/bookornamentala00delagoog | ✅ | ✅ |
| 505 | 戏剧的艺术：克雷论剧场统一与超级傀儡 | ON THE ART OF THE THEATRE | Edward Gordon Craig | Internet Archive 公有领域扫描本，1925（初版 1911）｜https://archive.org/details/onartoftheatre00crai_0 | ✅ | ✅ |
| 506 | 剧院建造论：小剧场舞台的规划与设备 | ON BUILDING A THEATRE: STAGE CONSTRUCTION AND EQUIPMENT FOR SMALL THEATRES, SCHOOLS AND COMMUNITY BUILDINGS | Irving Pichel | Internet Archive 公有领域扫描本，1920｜https://archive.org/details/onbuildingathea00pichgoog | ✅ | ✅ |
| 507 | 便士玩具之书：克雷的木玩具诗画集 | Gordon Craig's BOOK OF PENNY TOYS | Edward Gordon Craig | Internet Archive 公有领域扫描本，1899｜https://archive.org/details/gordoncraigsbook00crai | ✅ | ✅ |
| 508 | 海报的艺术：起源、演变与目的 | THE ART OF THE POSTER: ITS ORIGIN, EVOLUTION & PURPOSE | E. McKnight Kauffer | Internet Archive 公有领域扫描本，1924｜https://archive.org/details/artofposteritsor0000emck | ✅ | ✅ |
| 509 | 虚构与象征生物：英国纹章中的神异造像图志 | Fictitious & Symbolic Creatures in Art, with Special Reference to Their Use in British Heraldry | John Vinycomb | Internet Archive 公有领域扫描本，1906｜https://archive.org/details/fictitioussymbo00vinygoog | ✅ | ✅ |
| 510 | 纹章古今：从盾牌到王家纹章的纹章学全编 | Heraldry: Ancient and Modern (Including Boutell's Heraldry, Edited and Revised, with Additions) | Samuel T. Aveling | Internet Archive 公有领域扫描本，1891｜https://archive.org/details/heraldryancientm0000stav | ✅ | ✅ |
| 511 | 纹章解说：合法取得与正确使用纹章的指南 | Heraldry Explained | Arthur Charles Fox-Davies | Internet Archive 公有领域扫描本，1907｜https://archive.org/details/heraldryexplaine00foxd | ✅ | ✅ |
| 512 | 锤揲金属工艺：面向学校与业余者的薄板课程 | Repoussé Metalwork: A Scheme of Sheet Metalwork for Schools and Amateurs | Arthur Cawdron Horth | Internet Archive 公有领域扫描本，1905｜https://archive.org/details/repoussmetalwork00hort | ✅ | ✅ |
| 513 | 刺绣的艺术：针法体系与设计要义 | Art in Needlework: A Book About Embroidery | Lewis F. Day与 Mary Buckle | Internet Archive 公有领域扫描本，1900｜https://archive.org/details/artinneedleworkb0000lewi | ✅ | ✅ |
| 514 | 织造的历史与原理：从手织机到动力织机 | The History and Principles of Weaving by Hand and by Power | Alfred Barlow | Internet Archive 公有领域扫描本，1878｜https://archive.org/details/historyandprinc00barlgoog | ✅ | ✅ |
| 515 | 藤篮工艺实用手册：从篮底到篮口 | Cane Basket Work: A Practical Manual on Weaving Useful and Fancy Baskets | Annie Firth | Internet Archive 公有领域扫描本，1901｜https://archive.org/details/canebasketworka00firtgoog | ✅ | ✅ |
| 516 | 针法图案与刺绣设计：几何图尺法 | Stitch Patterns & Design for Embroidery | Anne Brandon-Jones | Internet Archive 公有领域扫描本，1929｜https://archive.org/details/stitchpatterns00bran | ✅ | ✅ |
| 517 | 银器与珠宝：金属工艺学徒的全流程实训教材 | Silverwork and Jewellery: A Text-Book for Students and Workers in Metal | 亨利·威尔逊 | Internet Archive 公有领域扫描本，1912 年第二版（初版 1903）｜来源 URL：https://archive.org/details/silverworkjewell00wils | ✅ | ✅ |
| 518 | 简明珠宝：以线材单元生长出设计的入门手册 | Simple Jewellery: A Practical Handbook Dealing with Certain Elementary Methods of Design and Construction | R. Ll. B. 拉思伯恩 | Internet Archive 公有领域扫描本，1914 年第二次印刷（初版 1909）｜来源 URL：https://archive.org/details/simplejewelleryp00rath | ✅ | ✅ |
| 519 | 儿童服饰四百年：从名画考据童装与戏装图式 | Four Hundred Years of Children's Costume from the Great Masters, 1400-1800 | 珀西·麦克夸德 | Internet Archive 公有领域扫描本，1925 年重印（初版 1923）｜来源 URL：https://archive.org/details/fourhundredyears00macq | ✅ | ✅ |
| 520 | 服饰与时尚第二卷：森拉克到博斯沃思的中世纪断代图志 | Costume & Fashion: Volume Two, Senlac to Bosworth 1066-1485 | 赫伯特·诺里斯 | Internet Archive 公有领域扫描本，1927｜来源 URL：https://archive.org/details/costumefashio02norr | ✅ | ✅ |
| 521 | 摄影的故事：从日光绘画到照相艺术的发明史 | The Story of Photography | Alfred T. Story | Internet Archive 公有领域扫描本，1904｜https://archive.org/details/storyofphotograp0000alfr | ✅ | ✅ |
| 522 | 艺术摄影入门：纯摄影的理论与技法问答 | The ABC of Artistic Photography in Theory and Practice | A. J. Anderson | Internet Archive 公有领域扫描本，1917（1910 年初版，本书为第三版）｜https://archive.org/details/cihm_97151 | ✅ | ✅ |
| 523 | 美的照明：一家电气公司的住宅灯具选用指南 | Beautiful Lighting | E.R. Beers Electric Co. | Internet Archive 公有领域扫描本，1941｜https://archive.org/details/beautifullightin00erbe_0 | ✅ | ✅ |
| 524 | 藏书票丛话：一位收藏家的书票随笔 | Ex Libris: Essays of a Collector | Charles Dexter Allen | Internet Archive 公有领域扫描本，1896｜https://archive.org/details/exlibrisessaysa02allegoog | ✅ | ✅ |
| 525 | 提琴与旧提琴制作家 | The Violin and Old Violin Makers | 克拉克（A. Mason Clarke） | Project Gutenberg 公有领域电子文本，#53785｜章节切分全文本（无 PDF） | ✅ | ✅ |
| 526 | 印第安篮编的艺术与传奇 | The Art and the Romance of Indian Basketry | 菲尔德（Clark Field） | Project Gutenberg 公有领域电子文本，#62285｜章节切分全文本（无 PDF） | ✅ | ✅ |
| 527 | 园林装饰 | Garden Ornaments | 诺森德（Mary Harrod Northend） | Project Gutenberg 公有领域电子文本，#34885｜章节切分全文本（无 PDF） | ✅ | ✅ |
| 528 | 园林设计之书 | The Book of Garden Design | 通格（Charles Thonger） | Project Gutenberg 公有领域电子文本，#74972｜章节切分全文本（无 PDF） | ✅ | ✅ |
| 529 | 手套古往今来 | Gloves, Past and Present | 史密斯（Willard M. Smith） | Project Gutenberg 公有领域电子文本，#58662｜章节切分全文本（无 PDF） | ✅ | ✅ |
| 530 | 布景绘画与舞台效果的秘密 | Secrets of Scene Painting and Stage Effects | 布朗（Van Dyke Browne） | Project Gutenberg 公有领域电子文本，#76304｜章节切分全文本（无 PDF） | ✅ | ✅ |
| 531 | 建造剧场 | On Building a Theatre | 皮切尔（Irving Pichel） | Project Gutenberg 公有领域电子文本，#67752｜章节切分全文本（无 PDF） | ✅ | ✅ |
| 532 | 欧陆舞台技巧 | Continental Stagecraft | 麦高恩（Kenneth Macgowan） | Project Gutenberg 公有领域电子文本，#72655｜章节切分全文本（无 PDF） | ✅ | ✅ |
| 533 | 哈里发的设计 | The Caliph's Design: Architects! Where is your Vortex? | 刘易斯（Wyndham Lewis） | Project Gutenberg 公有领域电子文本，#77565｜章节切分全文本（无 PDF） | ✅ | ✅ |
| 534 | 霍皮设计中的羽毛符号 | The Feather Symbol in Ancient Hopi Designs | 菲克斯（Jesse Walter Fewkes） | Project Gutenberg 公有领域电子文本，#70555｜章节切分全文本（无 PDF） | ✅ | ✅ |
| 535 | 海报：插图月刊纪事 | The poster : an illustrated monthly chronicle | 麦克利（Hugh MacLeay，编）（生平不详，活跃于19世纪末伦敦） | Internet Archive 公有领域扫描本，1898—1900（IA 著录 1898）｜https://archive.org/details/posterillustrate5262unse | ✅ | ✅ |
| 536 | 大理石纹饰大全：纸张、书口及装帧上的应用 | The whole art of marbling as applied to paper, bookedges, etc. | 伍尔诺（C. W. Woolnough）与贝尔（George Bell）（生平不详，19世纪末英国装帧工匠） | Internet Archive 公有领域扫描本，1881｜https://archive.org/details/wholeartofmarbli00wool | ✅ | ✅ |
| 537 | 低成本设备下的金属工艺 | Art metalwork with inexpensive equipment | 佩恩（Arthur F. Payne） | Internet Archive 公有领域扫描本，1929｜https://archive.org/details/artmetalworkwith0000unse | ✅ | ✅ |
| 538 | 如何制作珠宝 | How to make jewelry | 奥弗顿（George S. Overton，1870—，美国金工与珠宝工艺著作家） | Internet Archive 公有领域扫描本，1914｜https://archive.org/details/howtomakejewelry00over | ✅ | ✅ |
| 539 | 业余爱好者的玩具制作：家庭工坊指导 | Toy making for amateurs : being instructions for the home workshop | 卢金（James Lukin，19世纪末英国玩具制作著作家） | Internet Archive 公有领域扫描本，1889｜https://archive.org/details/toymakingforamat00luki | ✅ | ✅ |
| 540 | 男孩工坊的工艺训练玩具 | Manual training toys for the boy's workshop | 摩尔（Harris W. Moore，美国手工训练教育家，生卒不详） | Internet Archive 公有领域扫描本，1919｜https://archive.org/details/cu31924003590035 | ✅ | ✅ |
| 541 | 刺绣论：附二十幅原作彩色图版 | A treatise on embroidery; with twenty color illustrations from original models | 赫明韦丝绸公司（Heminway, M., & Sons Silk Co.，美国纺织企业，19世纪末） | Internet Archive 公有领域扫描本，1907｜https://archive.org/details/treatiseonembroi00hemi | ✅ | ✅ |
| 542 | 刺绣与装饰针法 | Embroidery and decorative stitches | 美国家政艺术学院妇女会（Woman's Institute of Domestic Arts and Sciences，20世纪初） | Internet Archive 公有领域扫描本，1916｜https://archive.org/details/CAT31314744 | ✅ | ✅ |
| 543 | 教会刺绣：古今考 | Church Embroidery: Ancient And Modern | 多尔比（Anastasia Marice Dolby，—1873，英国教会刺绣史家） | Internet Archive 公有领域扫描本，1867｜https://archive.org/details/ChurchEmbroideryAncientAndModern | ✅ | ✅ |
| 544 | 篮筐编织与设计：藤条、木珠、灯芯草与拉菲亚草编织 | Basketry Weaving and Design: Reed Weaving, the Use of Wood Beads, Reed and Raffia Basketry, etc. | 兰（Edwin Lang，20世纪初美国手工艺著作家） | Internet Archive 公有领域扫描本，1925｜https://archive.org/details/basketryweavingd0000edwi | ✅ | ✅ |
| 545 | 丝、棉、麻、毛等纤维织物史 | The history of silk, cotton, linen, wool, and other fibrous substances | 吉尔罗伊（Clinton G. Gilroy，19世纪美国纺织史著者） | Internet Archive 公有领域扫描本，1853｜https://archive.org/details/historyofsilkcot00gilr | ✅ | ✅ |
| 546 | 南印度地毯织造业专论 | Monograph on the carpet weaving industry of Southern India | 哈里斯（Henry T. Harris，20世纪初英属印度殖民行政官员与工艺调查员） | Internet Archive 公有领域扫描本，1908｜https://archive.org/details/monographoncarpe00harrrich | ✅ | ✅ |
| 547 | 丝绸织造理论：织物结构与织造论述 | Theory of silk weaving; a treatise on the construction and weaving of textiles | 沃尔芬斯伯格（Arnold Wolfensberger，19世纪末瑞士纺织技术教育家） | Internet Archive 公有领域扫描本，1896｜https://archive.org/details/theoryofsilkweav00wolf | ✅ | ✅ |
| 548 | 裁缝手册：含正确裁剪规则 | The hand-book of dress-making: Including Correct Rules for Cutting Out | 豪厄尔（Mary J. Howell，19世纪美国家政教育著作家） | Internet Archive 公有领域扫描本，1845｜https://archive.org/details/handbookdressma00howegoog | ✅ | ✅ |
| 549 | 古代民族服饰 | Costume des anciens peuples | 巴尔东（M. Dandre Bardon，19世纪法国服饰史家） | Internet Archive 公有领域扫描本，1872｜https://archive.org/details/costumedesancien0000unse_l9b3 | ✅ | ✅ |
| 550 | 法国服饰史：自上古至18世纪末 | Histoire du costume en France depuis les temps les plus reculés jusqu'à la fin du XVIIIe siècle | 基谢拉（J. E. J. Quicherat，1814—1882，法国考古学家与服饰史家） | Internet Archive 公有领域扫描本，1877｜https://archive.org/details/histoireducostu00goog | ✅ | ✅ |
| 551 | 古老的韦克菲尔德剧院 | The old Wakefield theatre | 塞尼尔（William Senior）与戈兹伯勒（George Hildred Goldsbrough，（1846—1924）），英国剧场史家 | Internet Archive 公有领域扫描本，1894｜https://archive.org/details/oldwakefieldthea00seniuoft | ✅ | ✅ |
| 552 | 罗伯特·亚当兄弟：生平、作品及其对英国建筑、装饰与景观的影响 | Robert Adam & his brothers : their lives, work & influence on English architecture, decoration and landscape | 斯沃布里克（John Swarbrick，1879—，英国建筑史家） | Internet Archive 公有领域扫描本，1915｜https://archive.org/details/robertadamhisbr00swar | ✅ | ✅ |
| 553 | 苏格兰纹章学：兼论《苏格兰纹章法》 | Heraldry in Scotland : including a recension of 'The law of arms in Scotland' | 史蒂文森（J. H. Stevenson，1855—1939，苏格兰纹章史家） | Internet Archive 公有领域扫描本，1914｜https://archive.org/details/heraldryinscotla01stev | ✅ | ✅ |
| 554 | 道格拉斯家族纹章：兼及家族男性成员考 | The heraldry of the Douglases; with notes on all the males of the family | 约翰斯顿（G. Harvey Johnston，1860—1925，苏格兰谱系与纹章学家） | Internet Archive 公有领域扫描本，1907｜https://archive.org/details/heraldryofdougla00john_0 | ✅ | ✅ |
| 555 | 纹章学通俗入门：以系列讲座解析纹章学之起源与发展 | A Familiar Introduction to Heraldry: Explaining in a Series of Lectures the Origin and Development of the Science | 巴林顿（Archibald Barrington，19世纪英国纹章著作家） | Internet Archive 公有领域扫描本，1848｜https://archive.org/details/afamiliarintrod00barrgoog | ✅ | ✅ |
| 556 | 教会装饰与服饰术语汇编 | A glossary of ecclesiastical ornament and costume, compiled from various authorities | 普金（Augustus Welby Northmore Pugin，1812—1852，英国哥特复兴建筑师与教会装饰理论家） | Internet Archive 公有领域扫描本，1868｜https://archive.org/details/cu31924020490383 | ✅ | ✅ |
| 557 | 英国历史时期家具术语汇编 | A glossary of English furniture of the historic periods | 彭德雷尔-布罗德赫斯特（J. Penderel-Brodhurst，1859—1934，英国家具史与装饰艺术著作家） | Internet Archive 公有领域扫描本，1925｜https://archive.org/details/glossaryofenglis00pend_0 | ✅ | ✅ |
| 558 | 装饰与服饰中的艺术 | Art in ornament and dress | 布朗（Charles Blanc，1813—1882，法国艺术批评家与艺术史家） | Internet Archive 公有领域扫描本，1877｜https://archive.org/details/artinornamentdre00blan | ✅ | ✅ |
| 559 | 世界设计史：第二卷 | World History of Design, Volume 2: World War I to World War II | 维克多·马格林 Victor Margolin（1941—2019） | 待补｜维克多·马格林. 世界设计史: 第二卷[M]. 汪芸, 译. 南京: 江苏凤凰美术出版社, 2020. 英文原版 Bloomsbury Academic, 2015（ISBN 9781472571854） | — | 书目登记 |
| 560 | 上海摩登：一种新都市文化在中国（1930—1945） | Shanghai Modern: The Flowering of a New Urban Culture in China, 1930—1945 | 李欧梵 Leo Ou-fan Lee | 待补｜李欧梵. 上海摩登: 一种新都市文化在中国（1930—1945）[M]. 毛尖, 译. 北京: 北京大学出版社, 2001. 英文原版 Harvard University Press, 1999 | — | 书目登记 |
| 561 | 今日的装饰艺术 | L'Art décoratif d'aujourd'hui | 勒·柯布西耶 Le Corbusier（1887—1965） | 待补｜LE CORBUSIER. L'Art décoratif d'aujourd'hui[M]. Paris: G. Crès, 1925. 英译 The Decorative Art of Today, MIT Press, 1987（James I. Dunnett 译）；中译 中国建筑工业出版社, 2009 | — | 书目登记 |
| 562 | 中国当代设计意识 | — | 杭间 | 待补｜杭间. 中国当代设计意识[M]. 北京: 商务印书馆, 2009. | — | 书目登记 |
| 563 | 张光宇年谱 | — | 唐薇、黄大刚 | 待补｜唐薇, 黄大刚. 张光宇年谱[M]. 北京: 生活·读书·新知三联书店, 2015. | — | 书目登记 |
| 564 | 中国现代平面设计史论 | — | 祝帅 | 待补｜祝帅. 中国现代平面设计史论[M]. 北京: 人民美术出版社, 2016. | — | 书目登记 |
| 565 | 从革命到共和：清末至民国时期文学、电影与文化的转型 | — | 陈建华 | 待补｜陈建华. 从革命到共和: 清末至民国时期文学、电影与文化的转型[M]. 桂林: 广西师范大学出版社, 2009. | — | 书目登记 |
| 566 | 打造消费天堂：百货公司与近代上海城市文化 | — | 连玲玲 | 待补｜连玲玲. 打造消费天堂: 百货公司与近代上海城市文化[M]. 北京: 社会科学文献出版社, 2018. | — | 书目登记 |
| 567 | 上海百年建筑史（1840—1949） | — | 伍江 | 待补｜伍江. 上海百年建筑史（1840—1949）[M]. 2版. 上海: 同济大学出版社, 2008. | — | 书目登记 |
| 568 | 销售幸福：二十世纪初上海的月份牌与视觉文化 | Selling Happiness: Calendar Posters and Visual Culture in Early-Twentieth-Century Shanghai | Ellen Johnston Laing（埃伦·约翰斯顿·莱恩） | 待补｜LAING E J. Selling Happiness: Calendar Posters and Visual Culture in Early-Twentieth-Century Shanghai[M]. Honolulu: University of Hawaii Press, 2004. | — | 书目登记 |
| 569 | 摩登上海的视觉现代性：1920—1930年代上海商业美术研究 | — | 曹伟智 | 待补｜曹伟智. 摩登上海的视觉现代性: 1920—1930年代上海商业美术研究[M]. 上海: 上海人民美术出版社, 2018. | — | 书目登记 |
| 570 | 字造：近代上海印刷字体设计与视觉文化 | — | 姜庆共、刘瑞樱 | 待补｜姜庆共, 刘瑞樱. 字造: 近代上海印刷字体设计与视觉文化[M]. 上海: 上海人民美术出版社, 2021. | — | 书目登记 |
| 571 | 中国制造：消费文化与国族的建构 | China Made: Consumer Culture and the Creation of the Nation | Karl Gerth（卡尔·格思） | 待补｜GERTH K. China Made: Consumer Culture and the Creation of the Nation[M]. Cambridge, MA: Harvard University Asia Center, 2003. | — | 书目登记 |
| 572 | 历史装饰手册 | A Manual of Historic Ornament | 格莱齐尔（Richard Glazier，1851—1918，英国设计教育家） | Internet Archive 公有领域扫描本，1906（3rd ed.）｜London: B. T. Batsford｜`manualofhistoric00glaz_0` | ✅ | ✅ |
| 573 | 设计构想 | Suggestions in Design | 莱顿（John Leighton，1822—1912）与科林（James Kellaway Colling） | Internet Archive 公有领域扫描本，1880｜London: Sampson Low, Marston, Searle & Rivington｜`suggestionsindes00leig` | ✅ | ✅ |
| 574 | 实用细木工与家具设计 | Practical Cabinet Making and Draughting | 霍奇森（Fred. T. Hodgson，1836—1919，英国技术教育著作家） | Internet Archive 公有领域扫描本，1910｜London: Bazaar Exchange & Mart｜`practicalcabinet00hodgiala` | ✅ | ✅ |
| 575 | 装饰手册 | A Handbook of Ornament | 迈耶（Franz Sales Meyer，1849—1927，德国装饰艺术教育家） | Internet Archive 公有领域扫描本，1900｜London: B. T. Batsford｜`handbookoforname1900meye` | ✅ | ✅ |
| 576 | 库萨克自由手绘装饰 | Cusack's Freehand Ornament | 阿姆斯特朗（Charles Armstrong，英国绘画教师） | Internet Archive 公有领域扫描本，1895｜London: Cusack｜`cusacksfreehando00armsrich` | ✅ | ✅ |
| 577 | 装饰轮廓 | Ornamental Outlines | 奥兹利（W. Audsley，1833—1907，英国建筑与装饰艺术著作家） | Internet Archive 公有领域扫描本，1881｜London: Sampson Low｜`gri_33125016374379` | ✅ | ✅ |
| 578 | 家具与住宅装饰设计集 | The Decorative Designs of William Bell Scott | 斯科特（William Bell Scott，1811—1890，英国画家与设计师） | Internet Archive 公有领域扫描本，1850｜London｜`gri_33125001409990` | ✅ | ✅ |
| 579 | 英国图像讽刺 | English Graphic Satire | 布斯（Robert William Buss，1804—1875，英国画家与版画家） | Internet Archive 公有领域扫描本，1874｜London｜`englishgraphicsa00buss` | ✅ | ✅ |
| 580 | 石版画与石版画家 | Lithography and Lithographers | 彭内尔夫妇（Elizabeth Robins Pennell，1855—1936；Joseph Pennell，1857—1926） | Internet Archive 公有领域扫描本，1915｜London: T. Fisher Unwin｜`lithographylitho00penn` | ✅ | ✅ |
| 581 | 书籍的艺术 | The Art of the Book | 霍尔姆编（Charles Holme，1848—1923）；纽迪盖特（Bernard H. Newdigate） | Internet Archive 公有领域扫描本，1914｜London: The Studio｜`cu31924029504408` | ✅ | ✅ |
| 582 | 纺织设计 | Textile Design | 昂普尔比（Fenwick Umpleby）；美国函授学校（American School of Correspondence） | Internet Archive 公有领域扫描本，1909｜Chicago: American School of Correspondence｜`textiledesignwor00amer` | ✅ | ✅ |
| 583 | 色彩对比法则 | The Laws of Contrast of Colour | 舍夫勒伊（M. E. Chevreul，1786—1889，法国化学家） | Internet Archive 公有领域扫描本，1861｜London: Routledge, Warne & Routledge｜`lawsofcontrastof00chev` | ✅ | ✅ |
| 584 | 爱尔兰蕾丝工艺的复兴 | The Revival of the Irish Lace Industry | 科尔（Alan S. Cole，1846—1934，英国工艺美术官员与著作家） | Internet Archive 公有领域扫描本，1888｜London｜`cu31924014557130` | ✅ | ✅ |
| 585 | 艺术刺绣 | Artistic Embroidery | 丘奇（Ella Rodman Church，1831—，美国作家） | Internet Archive 公有领域扫描本，1888｜New York｜`artisticembroide01chur` | ✅ | ✅ |
| 586 | 实用住宅装饰 | Practical House Decoration | 费西（James William Facey，英国装饰工匠与著作家） | Internet Archive 公有领域扫描本，1886｜London｜`practicalhousede00face` | ✅ | ✅ |
| 587 | 法国文艺复兴建筑 | The Architecture of the French Renaissance | 沃德（W. H. Ward，1865—1924，英国建筑史家） | Internet Archive 公有领域扫描本，1911｜London｜`architectureofre02wardiala` | ✅ | ✅ |
| 588 | 色彩和谐与对比原理 | The Principles of Harmony and Contrast of Colours | 舍夫勒伊（M. E. Chevreul，1786—1889） | Internet Archive 公有领域扫描本，1860｜London｜`principlesofharm00chev_0` | ✅ | ✅ |
| 589 | 设计的原理 | The Principles of Design | 里德（George Woolliscroft Rhead，1855—1920，英国装饰艺术家） | Internet Archive 公有领域扫描本，1905｜London: B. T. Batsford｜（**注**：本条目原登记为「赖斯」，2026-12-05 据题名页更正为 Rhead，目录名已由 `589_赖斯_设计的原理` 改为 `589_里德_设计的原理`） | ✅ | ✅ |
| 590 | 历史装饰 | Historic Ornament | 沃德（James Ward，1851—1924，英国装饰艺术著作家） | Internet Archive 公有领域扫描本，1897｜London: Chapman and Hall（卷上，386 幅插图）｜（**注**：与 587 的 W. H. Ward 同姓异人，须严格区分） | ✅ | ✅ |
| 591 | 意大利陶瓷艺术 | Italian Ceramic Art | 沃利斯（Henry Wallis，1830—1916，英国陶艺家与收藏家） | Internet Archive 公有领域扫描本，1905｜London: Bernard Quaritch｜`italianceramicar00wall` | ✅ | ✅ |
| 592 | 陶器制作与装饰 | Pottery: How It Is Made, Its Shape and Decoration | 尼科尔斯（George Ward Nichols，1837—1885，美国作家） | Internet Archive 公有领域扫描本，1878｜New York: G. P. Putnam's Sons｜`cu31924031224334` | ✅ | ✅ |
| 593 | 艺术娱乐指南 | Art Recreations | 戴（Henry Day，美国工艺著作家） | Internet Archive 公有领域扫描本，1873｜Boston: Shepard & Gill｜`artrecreationsbe00dayh` | ✅ | ✅ |
| 594 | 矿物与色淀颜料制造 | The Manufacture of Mineral and Lake Pigments | 贝尔施（Josef Bersch，1840—1907，奥地利工业化学家） | Internet Archive 公有领域扫描本，1901｜London: Scott, Greenwood & Co.｜`manufactureofmin00bersrich` | ✅ | ✅ |
| 595 | 新金属工样板书 | The New Metal Worker Pattern Book | 基特里奇（George Watson Kittredge，1856—；Anson O. Kittredge） | Internet Archive 公有领域扫描本，1896｜New York: David Williams Company｜`newmetalworkerpa00kittrich` | ✅ | ✅ |
| 596 | 装饰铁艺原创设计集 | Portfolio of Original Designs of Ornamental Iron Work | 罗伯特·伍德公司／伍德与佩罗（Robert Wood & Co. ／ Wood & Perot, Philadelphia） | Internet Archive 公有领域扫描本，1867（?）｜Philadelphia: Robert Wood｜`portfoliooforigi00robe` | ✅ | ✅ |
| 597 | 装饰铁艺 | Ornamental Iron | 温斯洛兄弟公司（The Winslow Bros. Co., Chicago） | Internet Archive 公有领域扫描本，1893—94｜Chicago: The Winslow Bros. Co.｜`ornamentalironre00wins` | ✅ | ✅ |

## 三、待补与后续

- **待补 PDF（5 项）**：04（版权原因不补）、35（换更完整扫描源）、39—41（2025 年论文，需作者/期刊开放版本）。其余 568 项均已备 `original.pdf`。
- **解析全文覆盖率**：**589 项全部**具备 `source.md`（2026-11-09 已把 01、02、08—10 五个早期条目的分章正文合并为单文件，不再依赖 `chapters/` 逐章查阅；2026-12-05 补齐 582 缺失目录）。
- **第 32 批累计统计（572—597，2026-12-05）**：

  | 指标 | 数值 |
  |---|---|
  | 本轮新增文献 | 25 篇（全部为 Internet Archive 公有领域扫描本） |
  | 解析全文合计 | 9,218,553 字符 |
  | 章节知识元合计 | 3,180 个（单篇 7—659 个，中位 76 个） |
  | PDF 合计 | 约 508 MB（507.6 MB） |
  | 主题分布 | 工艺美术通论 8 / 印刷与书籍 4 / 纺织服饰 4 / 建筑与室内 3 / 陶瓷玻璃 4 / 金属工艺 3 |
  | 一手文献占比 | 25 / 25（全部为同时代一手文献：教学专著、技术手册、厂商图录、科学论著） |
  | 分析报告 | 26 篇，均按 11 节标准模板，合计 **314,969 字符**，平均 12,114 字符（最短 6,256／572，最长 21,393） |
  | 引文核验 | 25 篇全部完成三段式核验，每篇附「引文核验注」 |
  | VLM 解析篇数 | **0**（网关不可用；实际为版面感知词级重建 v6 ＋ OCR，详见文首「受阻事项说明」） |
  | 库内累计 | 597 项；关系链 18 条（第 32 批新增 10 条） |

- **第 32 批单篇规模极值**：最长 595 基特里奇（1,050,642 字符 / 659 个章节单元 / PDF 52.5 MB）、594 贝尔施（720,770 字符，因扉页版权页成对重复而虚增）、588 舍夫勒伊（878,692 字符）；最短 596 伍德与佩罗（14,183 字符，图录体裁所致）、584 科尔（20,944 字符）、577 奥兹利（32,363 字符）。
- **第三批（2026-11-06）**：62—80 为 IJDesign Vol.17—20 各期开放获取论文，81—84 为 Internet Archive 公版典籍（莱瑟比 1892、戴 1892、伊斯特莱克 1872、普金 1836），均含分析报告＋解析全文＋PDF。
- **主题聚类建议**：可持续与材料（18、23、26、29、57、58）、体验与情绪（20、22、24、25、44、54）、社会与公共（21、27、31、42、46、47、59）、智能与交互（19、28、43、48、55、56）、方法与过程（30、51、52）、感官与具身（50、53）、装饰与纹样谱系（10、32—34、61）。
- **联读建议（新增链，2026-12-04）**：
  - 印刷与海报链：508《海报的艺术》→ 535《海报：插图月刊纪事》→ 478《英语印刷简史》→ 124《早期插图本》——从单幅海报批评走向期刊化媒体观察，再回溯印刷技术与插图文化底座。
  - 装饰技法链：536《大理石纹饰大全》→ 504《装饰字母谱》→ 61《历史装饰纹样手册》——装帧表面处理的工艺谱系。
  - 金属工艺链：512《锤揲金属工艺》→ 537《低成本设备下的金属工艺》→ 538《如何制作珠宝》→ 489《珠宝闲话》——从钣金成形到首饰制作的教学序列，兼与收藏鉴定类（492、490）对照。
  - 手工训练链：539《业余爱好者的玩具制作》→ 540《男孩工坊的工艺训练玩具》→ 507《便士玩具之书》→ 479《木雕艺术》——19世纪末至一战后「做中学」的业余工坊教育谱系。
  - 纺织·刺绣链：541《刺绣论》→ 542《刺绣与装饰针法》→ 543《教会刺绣》→ 513《刺绣的艺术》→ 516《针法图案与刺绣设计》→ 493《刺绣装帧》——从针法教程、宗教服饰到书衣装帧的刺绣知识网络。
  - 纤维与织造链：545《丝棉麻毛纤维织物史》→ 547《丝绸织造理论》→ 514《织造的历史与原理》→ 495《手工织机》→ 546《南印度地毯织造业专论》→ 494《旧蕾丝与针绣闲话》——纤维原料、组织结构、机械与地域产业四个层面互补。
  - 服饰史链：549《古代民族服饰》→ 550《法国服饰史》→ 483《历代服饰》→ 503《服饰之史》→ 519《儿童服饰四百年》——法文一手研究（549、550）与后出通史（483、503）构成「一手阐释—后世转述」对读关系。
  - 纹章链：553《苏格兰纹章学》→ 554《道格拉斯家族纹章》→ 555《纹章学通俗入门》→ 511《纹章解说》→ 510《纹章古今》——理论、断代族谱、入门与图解四个层次。
  - 家具与室内链：557《英国历史时期家具术语汇编》→ 502《旧家具之书》→ 473《室内装饰的艺术》→ 501《家居装典》——术语工具书与鉴藏指南互证。
  - 装饰理论链：558《装饰与服饰中的艺术》（布朗）→ 481《美感论》→ 32《装饰设计原理》→ 37《艺术的希望与恐惧》——19世纪装饰美学的法国—英国传播线及其手工运动落点。
- **联读建议（第 32 批新增链，2026-12-05）**：
  - **装饰母题库链**：575 迈耶《装饰手册》→ 572 格莱齐尔《历史装饰手册》→ 590 沃德《历史装饰》→ 577 奥兹利《装饰轮廓》→ 61《历史装饰纹样手册》——从"母题分类字典"到"风格通史"再到"跨文化轮廓抽取"，同一种装饰知识在四种体裁中的形态差异，可作为"知识载体如何改变知识本身"的范例。
  - **装饰教学法链**：576 阿姆斯特朗《库萨克自由手绘装饰》→ 589 里德《设计的原理》→ 574 霍奇森《实用细木工与家具设计》→ 573 莱顿《设计构想》——从"手眼分级训练"（描形）到"构图法则"（比例韵律）再到"工序化技术"（木作）与"母题启发"（构想），构成英国设计教育的四层阶梯。
  - **色彩科学进入设计链**：583 舍夫勒伊《色彩对比法则》（1861，普及本）→ 588 舍夫勒伊《色彩和谐与对比原理》（1860，完整本）→ 102 谢弗勒尔《色彩和谐与对比原理》→ 482《花卉的色彩》→ 586 费西《实用住宅装饰》——同一作者的两部英译（详本与简本）在库内并存，恰好呈现"科学理论如何被改写为工匠手册"，末尾落到住宅装饰的实际操作。
  - **印刷与书籍链**：578 斯科特《家具与住宅装饰设计集》→ 579 布斯《英国图像讽刺》→ 580 彭内尔《石版画与石版画家》→ 581 霍尔姆《书籍的艺术》→ 581 前接 447《印刷的技艺》、478《英语印刷简史》、124《早期插图本》——从单张设计稿、讽刺版画、石版工艺到书籍整体设计，串起 1850—1914 年英国印刷视觉文化的完整谱系。
  - **纺织与色彩链**：582 昂普尔比《纺织设计》→ 583 舍夫勒伊《色彩对比法则》→ 584 科尔《爱尔兰蕾丝工艺的复兴》→ 585 丘奇《艺术刺绣》→ 122《织物设计中的色彩》、513《刺绣的艺术》——"工业织物（582）—色彩原理（583）—产业救援（584）—家庭装饰刺绣（585）"四者并置，呈现同一时期纺织知识的四种社会用途：工厂、实验室、乡村、客厅。
  - **建筑与室内链**：586 费西《实用住宅装饰》→ 587 沃德《法国文艺复兴建筑》→ 588 舍夫勒伊《色彩原理》→ 473《室内装饰的艺术》、501《家居装典》、552《罗伯特·亚当兄弟》——"工匠做法（586）—风格史（587）—色彩科学（588）"三者构成建筑装饰的"手、眼、理"三层，可与 552 的亚当兄弟个案对读。
  - **陶业诊断与工艺链**：591 沃利斯《意大利陶瓷艺术》→ 592 尼科尔斯《陶器制作与装饰》→ 593 戴《艺术娱乐指南》→ 594 贝尔施《矿物与色淀颜料制造》→ 16 奥兹利《日本陶瓷艺术》、485—487 瓷与珐琅收藏类——"意大利断代研究（591）—美国产业诊断（592）—业余者百科（593）—色料化学（594）"四者横跨学术、产业、业余、化工四个场域，是理解 19 世纪陶瓷知识分工的最佳样本。
  - **金属工艺三层结构链**：596 伍德与佩罗《装饰铁艺原创设计集》（1867，产品层）→ 597 温斯洛兄弟《装饰铁艺》（1894，样式层）→ 595 基特里奇《新金属工样板书》（1896，方法层）→ 512《锤揲金属工艺》、537《低成本设备下的金属工艺》、538《如何制作珠宝》——**本轮最重要的发现**：三者的时间顺序（产品 → 样式 → 方法）说明美国金属工艺的知识化路径是"先有货、再有样子、最后才有原理"，与"理论先行"的通常假设相反。此为最终报告"知识发现实例"的首选案例。
  - **"反配方主义"链（跨材料）**：594 贝尔施（反对色料"配方崇拜"）→ 595 基特里奇（反对"死记步骤"）→ 592 尼科尔斯（反对按图样复制而不懂原理）——化学、几何、陶瓷三本技术书在方法论立场上高度一致，说明"以原理取代配方"是 19 世纪末技术教育的共同体共识。
  - **"手工话语"双重用法链**：584 科尔、585 丘奇（女性手工艺复兴，手工＝乡村自救与民族身份）↔ 597 温斯洛兄弟（重工业装饰，手工＝品质等级与诚实证明）→ 37 莫里斯《艺术的希望与恐惧》——同一个"手工"词，服务于两种截然不同的社会议程，是"概念流变"专题的核心材料。
  - **"四十条 vs 三十七命题"链（2026-12-05 复核新增）**：573 莱顿（1880，**40 条通则**，宣言"建立在最好时代的艺术实践之上"）↔ 010 欧文·琼斯《装饰的语法》（1856，**37 命题**，诉诸普遍法则）→ 575 迈耶（1900，**放弃命题形式**，改写为"元素—位置—对象"三分表）——装饰理论从"立命题"到"列分类"的四十四年转型，38 号可作中间环节。**条数之辨**本身即是一个可立题的发现：为何 37、为何 40，两套数目背后是"法则"与"实践"两种合法性来源。
  - **"合适性（fitness）"共识链（2026-12-05 复核新增）**：573 通则 18（"最合适于其目的的形式最美"）→ 574 三原则（合适／效用／正当）→ 589 里德（"Beauty in conjunction with Fitness"）→ 012 雷德格雷夫（适用—真实—统一）——**三个年代、两个国家、四部书**，措辞几乎同构，证明"合适性"是 1880—1910 年间英语设计论说的公共判据，而非任何一家独创。这是本库可用于"知识发现"的第三条硬证据。
  - **"提示（suggestion）"概念流变链（2026-12-05 复核新增）**：573 莱顿（1880，以 suggestion 为全书核心，图版定位为"类型而非肖像"）→ 574 霍奇森（1910，论求新之法：研究古作"可采集提示 suggestions，经精确复制或适当组合转用于现代"）——一条跨大西洋、跨三十年、跨门类（图集→家具手册）的概念承继，且霍奇森**未点名**莱顿，属隐性师承。
  - **"换算学"跨门类同构链（2026-12-05 复核新增）**：582 昂普尔比（图案→纹板与缩率的 drafting and reduction）→ 595 基特里奇（立体→平面样板的三角剖分）→ 576 阿姆斯特朗（母题→可教的笔序分解）——三本书分属纺织、金属、装饰绘画，却共享同一套"**从设计意图到机器/手法参数**"的换算范式，是 19 世纪末技术教育共同体最深的同构。
  - **色彩上游向下游的"磨平"链（2026-12-05 复核新增）**：588／583 舍夫勒伊（理论原文）→ 581 霍尔姆（史学转述）→ 582 昂普尔比（教材条列，**未点名 Chevreul**）——本库可据以标出"隐性师承"的典型样本：教材类文献常把理论源头磨平为常识条目，若不与上游对读，则来源不可见。
- **查重规则**：新增文献前，先在第二节表格按"原文题名 + 作者"检索；同题不同版本按"版本注记"追加，不新建目录。

**第 32 批查重与勘误记录**

| 项 | 情况 | 处理 |
|---|---|---|
| 589 | 原目录名 `589_赖斯_设计的原理` 与题名页作者 **Rhead** 不符 | 目录已改名 `589_里德_设计的原理`，清单行内加注说明 |
| 590 vs 587 | 590 作者 **James Ward**（1851—1924，装饰艺术著作家）与 587 作者 **W. H. Ward**（1865—1924，建筑史家）同姓异人 | 两处著录均已写明生卒与身份，避免混同 |
| 582 | 目录曾完全缺失 | 已补建，并从 `work/pdfs/11_*` 与 `work/parsed/11/` 复制 `original.pdf`（17.8 MB）、`source.md`（349,642 字符）、`chapters/`（80 个） |
| 583 vs 588 vs 102 | 均为舍夫勒伊色彩著作，但**版本不同**（1861 普及本／1860 完整本／1839 法文原本英译） | 按"版本注记"原则并存，不合并；三条目在总览中互为参照 |
| 590 卷次 | 本库所收为**卷上**（史前至文艺复兴），卷下未入 | 已在清单行内标注"卷上"，待后续补入 |
| 592 数据 | 表格数字在 OCR 中尽失（黏土化学成分表、进出口统计表） | 分析报告仅引用正文文字表述的数字，不引表格 |
| **582 串稿（重大）** | `582_昂普尔比_纺织设计` 的 `分析报告.md` 原为 **595 基特里奇《新金属工样板书》** 的内容（同轮相邻撰写致串稿），与本目录产物（Umpleby, *Textile Design*, 1909）完全不符 | 2026-12-05 投放前自检发现。经 `original.pdf` 页数（376 vs 446）、首页文本、`source.md` 全文三重比对确认归属后**整篇重写**，并已抽取 9 条引文重新核验；595 报告未受影响（其内容本就正确），仅删除 596 中一处误引 595 的 IA id |
| 596 IA id 误引 | 596 第九节引文核验注误将 595 的 `newmetalworkerpa00kittrich` 当作本书 id | 已改为 `portfoliooforigi00robe` |
| 573 缺章 | 原报告未覆盖**第二章「四十条设计通则」**——全书理论分量最重的一节 | 已补入第六节附论，逐条梳理 40 条并分八组，573 报告由 5,544 增至 32,449 字符 |
| 574 语义走偏 | 原报告将「没有哪个魔鬼比新奇之精神更不利于良好品味」单句抽出，易被误读为作者否定新奇；实际原文将**新奇与品味、实用并列为三要素**，并称新奇"始终是一种愉悦之源" | 已补入三要素完整结构与三原则（合适／效用／正当），并在核验注中明确警示该句不可断章取义 |
| 575 缺表 | 原报告未利用全书 **300 号图版编排表**（Div. I／II／III 的完整骨架） | 已补入第四节附论，复原三段十二组全部图版号段，并指出其三点方法论意义 |

## 四、入库记录

| 日期 | 新增 | 说明 |
|---|---|---|
| 2026-11-04 | 11 项 | 世界设计史文献首批（维特鲁威至卢斯 4 部经典 + 7 篇论文/文集） |
| 2026-11-05 | 20 项 | 6 部公有领域设计典籍（12—17）＋ 14 篇 International Journal of Design 开放获取论文（18—31）；同时把首批 11 项迁入本目录并统一编号 |
| 2026-11-05 | 10 项 | 并行批次产出（德雷瑟、克莱恩、罗斯金、冈仓天心、莫里斯、海登 7 部典籍 ＋ 3 篇论文）并入主文库，编号 32—41，消除根目录散落 |
| 2026-11-05 | 20 项 | 第二轮流水线（42—61）：18 篇 IJDesign 更早期号开放获取论文 ＋ 2 部公版典籍（乔治·穆尔《现代绘画》1893、格拉齐尔《历史装饰纹样手册》）。每条目含分析报告、解析全文与 PDF 源文件。注：60 号经版本考证为乔治·穆尔画评集（同名异书，非罗斯金《现代画家》） |
| 2026-11-06 | 23 项 | 第三轮流水线（62—84）：19 篇 IJDesign Vol.17—20 各期开放获取论文 ＋ 4 部 IA 公版典籍（莱瑟比《建筑、神秘主义与神话》1892、戴《自然与装饰》1892、伊斯特莱克《哥特复兴史》1872、普金《对比》1836）。查重中识别并剔除了 13 篇与既有条目同题的重复下载 |
| 2026-11-07 | 20 项 | 第四轮流水线（85—104）：12 篇 IJDesign 开放获取论文（幸福设计、产品依恋、设计研究、时间形式、超人类中心、算法抗辩、设计认知、品味区隔、外观属性、中国设计层级、工艺协作、体验设计）＋ 8 部 IA 公版典籍（琼斯中国纹样 1867、卡特日本装饰语法 1880、德雷瑟《装饰设计的艺术》1862、《日本》1882、拉西内《多彩装饰》1873、斯佩尔茨《装饰风格图典》1906、谢弗勒尔《色彩和谐与对比原理》1839、奥兹利《日本装饰艺术》1882）。每条目含中文结构分析、解析全文、PDF 源文件与解析报告；全部经题名查重（剔除 6 部与既有 10/12/13/14/32/33/34 号重复的典籍） |
| 2026-11-07 | 20 项 | 第五轮流水线（105—124）：12 篇 IJDesign 开放获取论文（公共部门设计专辑 8 篇：交付物、关系性适应、PSI 实验室、合法性稳定化、图书馆公私协作、常代村未来乡村、制度建构、异见设计；另 4 篇：数据饥饿的家、智障人士参与、安全鞋超个性化、参与式未来构建）＋ 8 部 IA 公版典籍（戴《新旧字母表》1910、《图案设计》1903、《窗》1909；约翰斯顿《书写、照明与字体》1906；雅克马尔《家具史》1878；博蒙特《织物设计中的色彩》1890；伍德伯里《木刻史》1883；波拉德《早期插图本》1893）。全部经题名归一化查重；剔除误抓的《Garden Design in Theory and Practice》并以戴《Pattern Design》替换 |
| 2026-11-07 | 20 项 | 第六轮流水线（125—144）：16 篇 IJDesign 开放获取论文（公共部门设计关系性转向、原住民图标共创、数据增强设计、产品依恋与封存悖论、3D 打印复合意向性、压力管理穿戴伙伴、动态材料张力—释放、可听警报框架、设计资本、实践伦理、活体人工物可栖居性、整合式共创、人道主义创客空间、设计进入城市、价值敏感设计生成、与机器共居的艺术）＋ 4 部 IA 公版典籍（罗斯金《威尼斯之石》卷一、戴《图案剖析》1887、纽迪盖特《书的艺术》1938、沃纳姆《装饰分析》1856）。扫描本经本地 RapidOCR 抽样复核通过；剔除 IA 错标误标件并更换候选 |
| 2026-11-08 | 20 项 | 第七轮流水线（145—164）：20 篇 International Journal of Design 开放获取论文，主题成组覆盖——体验与情绪 4 篇（产品体验框架、25 种正面情绪、负面情绪设计、情绪调节 20 策略）；材料与具身交互 3 篇（MDD 材料驱动设计、动作物质化、去物质世界的实体交互）；设计认识论与方法 3 篇（实用主义与设计思维、设计实践的本质、RtD 从原型到互联之物）；服务与社会创新 2 篇（转化性服务、参与式行动研究）；行为改变与可持续 2 篇（行为改变落地障碍、行为设计空间 BDS）；工艺与后人类 2 篇（手上智慧、游牧实践）；社会责任设计 1 篇（共情还是包容）；设计经济 1 篇（以设计创造经济价值）；感性工学 1 篇（感性设计的解放）；注意力与交互 1 篇（交互—注意力连续体）。每条目含十一章中文结构分析、解析全文（source.md）、PDF 源文件（original.pdf）与解析报告（parse_report.json）；解析采用版面感知双栏还原 + RapidOCR 全篇抽样复核（词集 F1 0.93—0.99）；同时修复主索引 84/85 行间的表格断行 |
| 2026-11-08 | 20 项 | 第八轮流水线（165—184）：20 篇 International Journal of Design 开放获取论文，主题成组覆盖——情绪与评价 4 篇（情绪评价模式、为兴趣而设计、心境颗粒度 20 类型、情绪颗粒度七机会）；声音设计 4 篇（产品声音基础语义、产品声音概念与类别、连续声音交互、声音修辞策略）；触觉与多感官 4 篇（网络零售触感、触觉感知与表面属性、言语化触觉体验、远距接触情感价值）；老龄与包容设计 4 篇（晚年厨房人因、老年用户即创新者、适老设计污名威胁、阿尔茨海默游戏体验）；色彩与设计过程 4 篇（白色的情绪特征、包装色彩和谐、设计解题隐喻、创意工作空间建筑学）。每条目含十一章中文结构分析、source.md 解析全文、original.pdf 与 parse_report.json；版面感知双栏还原＋RapidOCR 抽样复核（词集 F1 0.90—0.99，181 号低分页为图表页、正文页复核 0.986—0.993） |
| 2026-11-09 | 20 项 | 第九轮流水线（185—204）：20 篇 International Journal of Design 开放获取论文，主题成组——服务设计与社会系统 4 篇（尊严原则、权力素养、社会结构作为材料、系统变革落地）；材料与材料驱动设计 4 篇（未定型智能复合材料体验原型、表面瑕疵、毡制协商、菌丝体活体材料）；参与式设计与公众参与 4 篇（跨域转译、柬埔寨边缘群体、于默奥食品储藏室、参与的主体间性）；设计伦理与政治 4 篇（社会价值整合、责任设计普及障碍、乌托邦设计遗产、性别规范视觉化）；设计认识论与方法 4 篇（设计实践的建筑、设计问责、日常设计、探究的工具）。每条目含十一章中文结构分析、source.md 解析全文、original.pdf 与 parse_report.json；版面感知双栏还原＋RapidOCR 双重复核（2 页抽检 F1 0.932—0.990、4 页分段整页 OCR F1 0.918—0.991，20 篇均值 0.967；低分页集中在图表密集页）；入库前脚本自检通过（四件齐备、11 章节完整、引文逐字可回查、卷期年份与 PDF 页脚一致）。同一轮把 01、02、08—10 的 `chapters/` 合并为 `source.md`，全库解析全文覆盖率达 204/204 |
| 2026-11-10 | 20 项 | 第十轮流水线（205—224）：20 篇 International Journal of Design 开放获取论文，主题成组——意义、隐喻与符号 4 篇（产品隐喻源选择的显著性与相关性、符号意义整合、人工物作为媒介、「智能家居像母亲」的产品隐喻风险）；无障碍与辅助产品 4 篇（假肢审美与恐怖谷、辅具作为消费品呈现的情境效应、智能手杖可用性与设计导则、视障公交服务设计复杂性）；社会设计与公共空间 4 篇（社会设计导论、乌托邦/分子式/社会学式社会设计、柬埔寨陶艺社区创意装置、中国香港地铁公共空间边界）；文化语境与在地设计 4 篇（马来西亚网站族群表征、博茨瓦纳后殖民产品解码、中国台湾原住民文化转译、中国台湾茶事社会互动设计）；智能产品、隐私与信任 4 篇（儿童—机器人互动社交属性、美国隐私设计启示、暗黑模式的思辨扮演、Y 世代博客信任因素）。**解析方式升级**：首次恢复并全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR 并保留版面/表格/公式结构），20 篇全部成功；与 PDF 文本层做词集互校，F1 = 0.958—0.996（均值 0.978）；source.md 直接采用 VLM 还原稿，图片以 VLM 输出的图注保留。每条目含十一章中文结构分析、source.md、original.pdf 与 parse_report.json；97 条引文经脚本逐字回查全部可检索；查重同时用中文题名与英文原题两套基线，额外拦下 20 篇同文异名重复 |
| 2026-11-11 | 20 项 | 第十一轮流水线（225—244）：20 篇 International Journal of Design 开放获取论文，主题成组——材料与物质性 4 篇（可供性作为材料潜能、计算机的材料属性策略、建筑材料评估中视觉的支配、非物质/不可见材料的中介）；体验、情绪与审美 4 篇（新颖性维度与审美偏好、婴儿图式可爱效应、交互设计美学的形式与表达、设计中的具身类型）；共创与参与式设计 4 篇（服务设计项目协同设计收益类型、共创项目十项设计选择框架、与本地伙伴共享设计能动性、中国乡村社区参与驱动共创）；服务设计与组织变革 3 篇（转译物达成组织变革平衡、服务中断的设计师式系统探究、复杂情境中的服务设计）＋设计管理 1 篇（小米创业设计管理能力）；设计管理与创新 2 篇（导航创新矩阵、创新金字塔分类）；行为改变与可持续 2 篇（行为设计中的方法使用、产品干预促进亲环境行为）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校 F1 = 0.946—0.995（均值 0.978）；引文逐字回查全部通过；入库前自检通过（244 目录无缺号、四件齐备、11 章节完整） |
| 2026-11-12 | 20 项 | 第十二轮流水线（245—264）：20 篇 International Journal of Design 开放获取论文，主题成组——共情设计与用户理解 4 篇（共情形成罗盘、共情设计多视角系统分析、业界共情设计实践挑战、建构性设计研究中的多重可理解性）；智能产品与物联网 4 篇（支持反思性思维的物联网系统、智能物件系统设计、智能家居是必需还是幻想、智能产品服务系统设计特征）；服务设计方法与实施 4 篇（作为服务设计方式之一的Designing for Service、医疗场景可服务性评估、触点服务创新工具包、服务共创的障碍与使能因素）；材料与用户-材料关系 4 篇（RFID 作为设计材料、计算材料作为时尚材料、材料选择中的用户交互工具、用户-材料-产品关系与意义赋予）；健康与照护设计 2 篇（数字糖尿病实践设计概念、癌症照护的人本设计案例）；文化与跨文化设计 2 篇（Florence Broadhurst 收藏的文化挪用、混合理论映射文化框架转换）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校全部通过；引文逐字回查通过；入库前自检通过 |
| 2026-11-12 | 20 项 | 第十三轮流水线（265—284）：20 篇 International Journal of Design 开放获取论文，主题成组——具身体验与现象学 4 篇（身体体验愉悦的现象学探究、具身交互中触摸陌生人的投入体验、产品视觉-触觉不一致体验的纵向研究、包装设计中的具身隐喻）；多感官材料与感知 4 篇（视觉预期对触觉感知的影响与表面纹理评估、视觉触觉输入对牛仔裤评价、产品设计中的气味研究、气味记忆工具包）；社会设计与公共空间 4 篇（旅游社交性与场所、面向复杂情境驾驭关切之事、日常公共空间游击战、时间银行与志愿服务的社区合作设计）；设计管理与创新战略 4 篇（韩国设计管理者胜任力模型、环境不确定性下的时间基础战略、工业设计与企业绩效关系研究议程、不同创新实践中设计思维价值）；可持续与行为改变 4 篇（服装耐久设计、混合动力车绿色线索环保利他信号、Switch 日常能源生态、行为问题-方案 BPS 矩阵）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校 F1 = 0.921—0.992（均值 0.973）；引文逐字回查全部通过；入库前自检通过（284 目录无缺号、四件齐备、11 章节完整） |
| 2026-11-13 | 20 项 | 第十四轮流水线（285—304）：20 篇 International Journal of Design 开放获取论文，主题成组——医疗与照护场景的设计 4 篇（儿童癌症家庭的「得体物」设计、尼加拉瓜乡村宫颈癌筛查中 HCD 的自发涌现、住养项目中的情境化建筑设计、以现象学解释学理解医疗利益相关者）；设计研究方法与学科反思 4 篇（改进设计的挑战与可预测性批判、艺术探究对跨学科研究的未言明贡献、工业设计师介入科学研究的三个协作案例、100 个视觉刺激的高效评定法）；用户体验的测量与评价 4 篇（热成像/脑电/自陈三重情感测量、三合一联合会话式用户研究、以珍爱之物使用痕迹为线索的记忆探针、建构格栅法测文化差异）；屏幕界面与交互设计 4 篇（网页地图缩放平移可用性、导航动画的时间空间与运动、小屏幕双任务下的 RSVP 显示、增强现实数据可视化的混合演示）；儿童·老龄与身体多样性 4 篇（游戏景观视角下幼儿身体活动促进、自闭症儿童的空间可供性与感知统合、老年人身体活动动机画像、老年人使用产品说明书的即兴策略）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校 F1 = 0.954—0.986（均值 0.973）；引文逐字回查全部通过；入库前自检通过（304 目录无缺号、四件齐备、11 章节完整） |
| 2026-11-13 | 20 项 | 第十五轮流水线（305—324）：20 篇 International Journal of Design 开放获取论文，主题成组——服务设计与公共部门转型 4 篇（受益人自绘行动者网络与服务共鸣、正向关系讯息的服务证据、精神健康转型中的逻辑多元协商、公共部门项目的框架失败与再框定）；材料、具身与生命性 4 篇（活着·能动·自适应的新兴材料体验性知识、活体人造物的活性材料品质、以具身过程探索材料的激进关系性工具、软性可穿戴中的数字物质性与时尚交互）；智能产品·物联网·智能家居 4 篇（IoT 净化器的低预期到最小使用、惯例镜的协作惯例反思、面向社会配置的模式语言、智能消费技术的中介与物质性框定）；情感、愉悦与产品体验 4 篇（视听通道对情感品质的贡献、视听不一致与惊讶、隐喻产品的「后发惊叹」、摩擦性反馈的「恼人却善意」体验）；可持续·行为改变·社会创新 4 篇（厨房家电与低能耗使用、时尚思维与可持续交互设计、社会技术实验促成激进变革、公民设计师社群的民主化设计工作）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校 F1 = 0.935—0.994（均值 0.977）；引文逐字回查全部通过；入库前自检通过（324 目录无缺号、四件齐备、11 章节完整） |
| 2026-11-14 | 20 项 | 第十六轮流水线（325—344）：20 篇 International Journal of Design 开放获取论文，主题成组——参与式设计与协作方法 4 篇（参与式设计协作系统五构件模型、平面设计共创中的张力与角色协商、面向家庭的代际技术设计参与工具包、东亚焦点小组访谈动力引导的跨文化工具）；服务设计与社会系统 4 篇（以叙事照看文化多元的服务设计、为人的关系而设计的服务系统变革、公共与第三部门影响力的「恰切条件」、离岸产业中应对复杂与陌生的设计策略）；产品形态、美学与品牌识别 4 篇（愉悦产品形态的类型与特征、视觉品牌识别的设计教学法、几何制造质量对视觉体验的影响、高端家具语义意图与实现的比对）；意义、情感与物的持久性 4 篇（物的赋魂与传家宝地位的深层叙事、情感耐久陶瓷的商业个案、以人生故事注入意义关联的定制器物、作为被感受体验的机缘与意外相遇）；可持续、日常行为与设计教育 4 篇（可持续行为设计中反馈干预的评估、日常设计行为的探索性实验、生成性游戏与社会创新的设计教育、MOOC 形态的在线设计教学工具）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校 F1 = 0.951—0.994（均值 0.975）；引文逐字回查全部通过；入库前自检通过（344 目录无缺号、四件齐备、11 章节完整） |
| 2026-11-15 | 20 项 | 第十七轮流水线（345—364）：20 篇 International Journal of Design 开放获取论文，主题成组——跨文化与文化语境设计 4 篇（中韩美用户认知风格与网页感知的眼动比较、可用性测试中非言语沟通的文化差异、中国香港远程设计教学中的跨文化协作设计模式、场所特定计算的场所中心视角）；产品审美与用户评价 4 篇（产品暴露对时髦感与审美评价的影响、曲率与专业背景对移动设备审美偏好的作用、设计师意图知识如何改变产品评价、「感到安全时才欣赏创新」的情境依赖）；情感设计与技术物 4 篇（「血色机器人」的情感结构如何改写技术预期、亲密情感表情符的形态与状态、以关切冲突激励主观幸福感的情绪驱动设计、消费者视角下的情感化设计得失权衡）；声音·叙事与游戏化交互 4 篇（音频剧桌游中的声音价值与未来想象、包豪斯遗产与基础声音交互设计、具身故事为日常产品注入游戏价值、开放式游戏环境中的社会互动阶段演化）；老龄·辅具与包容设计 4 篇（老年移动技术采纳后的使用行为与感知、与失智症患者一起动起来的积极生活设计、面向老年人的 2D+3D 新式包装、主观幸福感在开放式辅具共创中的作用）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校 F1 = 0.834—0.991（均值 0.966；345 号偏低源于页面含大量眼动截图与网页样张，VLM 额外识别了图内文字）；88 条引文逐字回查全部通过；卷期年份 20/20 与 PDF 页脚一致；入库前自检通过（364 目录无缺号、四件齐备、11 章节完整） |
| 2026-11-15 | 20 项重写 | 历史薄条目分析重写（62—80、84）：这 20 个条目原为第 1—4 轮流水线留下的占位稿（「内容概要：（见 source.md 首页摘要）」），本轮按标准 11 节模板逐篇重写——文献信息／一句话定位／文本结构／论证链／核心观点／知识点／可复用方法／实践启示／原文摘录／库内文献关系／局限与延伸；每篇通读 source.md 全文，共 93 条英文摘句逐字回查通过；目录名、source.md、original.pdf 未改动，仅替换 README.md。标准模板覆盖 280 → 300 / 364 |
| 2026-11-15 | 20 项 | 第十八轮流水线（365—384）：20 篇 International Journal of Design 开放获取论文，主题成组——计算与生成式设计 4 篇（元胞自动机生成千鸟格纹样并以时装系列验证涌现复杂性、行为复杂性作为计算材料策略的五种编程模式、计算式构图的美学-材料-交互三元框架、ML-Rapid 机器学习产品原型工具包的设计与评估）；交互·触觉与具身 4 篇（感知交叉概念的设计落地与检验、以弹性运动表达复杂情感的银饰媒介、享乐触觉播放器、可穿戴与时尚交互的下一波议程）；设计驱动的创新与商业 4 篇（范式性创新对设计实践的重塑、新产品开发中与设计团队的跨职能合作、五家小型创意公司的设计·风险与新品开发、设计创新光谱综述）；体验·意义与价值 4 篇（影响中心设计的心理与行为效应整合框架、产品使用生命周期中的正向体验与人口因素、以造句法评估象征意义、用户价值的竞争性理论与模型）；社会创新与低资源语境 4 篇（Enkanini 非正式住区卫生设施干预、泰国北部织造实践存续的设计路径、低资源情境的整体性情境设计框架、网络化城市产品的「连根拔起」）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校 F1 = 0.949—0.989（均值 0.972）；引文逐字回查全部通过；入库前自检通过（384 目录无缺号、四件齐备、11 章节完整）。同批把 01—17 与 81—83 共 20 个历史条目由世界设计史五节格式重写为标准 11 节，引文逐字回查通过 |
| 2026-11-16 | 20 项 | 第十九轮流水线（385—404）：20 篇 International Journal of Design 开放获取论文，主题成组——共创·协作与原型方法 4 篇（数字产品服务系统协同开发中原型的新角色、食品设计卡片工具包、外行设计中的数字-物理工具包、同步分布式产品设计的协作 3D 工作空间）；设计教育与设计能力 4 篇（招聘文档中的平面设计师技能集、活动理论Prepare学生交互行动、设计师传递工匠隐性知识、工业设计咨询实践中的简报研究）；展示·展览与视觉呈现 4 篇（信息型展览的访客注意力与沟通、概念表征的视觉质量与动画对用户反应的影响、建筑动画中的电影技法与观众情绪、以草图与实物物化体验愿景）；消费情境中的体验与评价 4 篇（商店设计视觉复杂度与消费者反应、网站设计·自我一致性与心流对行为意向的影响、商业人格对感知性能品质的作用、汽车用户需求维度调查）；设计管理·职业与伦理 4 篇（利益相关者对材料与制造选择的影响、设计奖项的实地感知、用户中心设计的正当性辩护、第四次工业革命中交互设计师的 T 型身份转变）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校 F1 = 0.936—0.995（均值 0.971）；引文逐字回查全部通过；入库前自检通过（404 目录无缺号、四件齐备、11 章节完整）。同批把 18—37 共 20 个历史条目（14 篇论文＋6 部典籍）由世界设计史五节格式重写为标准 11 节，引文逐字回查通过 |
| 2026-11-25 | 20 项 | 第二十轮流水线（405—424）：20 篇 International Journal of Design 开放获取论文，主题成组——产品体验、情绪与审美感知 4 篇（特殊教育学校情境下增强体育馆的共情设计、产品体验中用户对说服意图的推断、增强空间中的流畅性体验质量、「噪声产品」外观是否影响评价）；交互行为、启发式与动态使用 4 篇（自动门运动作为手势的可接近性解读、以审美体验为机制设计交互行为、行为启发式下的问题框定、面向动态多样使用情境的设计理解）；创意协作与设计知识交流 4 篇（以游戏规则平衡提升团队头脑风暴产出、边界物视角下工匠与设计师的知识交换、概念设计中的信息使用分类学、网页自助服务中的创造力支持）；文化语境、消费与广告传播 4 篇（网站情绪与视觉信息不确定性中的文化关系、包装设计中「时髦而真实」的新复古风格、设计师与营销者共同支持消费者幸福、产品图片与品牌名对中文隐喻广告记忆的影响）；医疗健康与日常技术使用 4 篇（患者生成图片建立情感化视觉设计品质、麻醉用药模板的实践中心设计、制造业 IoT 服务与系统设计成功的前因、操作恼人电子产品时的用户特征与行为）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校 F1 = 0.944—0.995（均值 0.974）；引文逐字回查全部通过；入库前自检通过（424 目录无缺号、四件齐备、11 章节完整）。同批把 42—61 共 20 个历史条目（18 篇论文＋2 部典籍）由五节格式重写为标准 11 节，引文逐字回查通过 |
| 2026-11-27 | 20 项 | 第二十一轮流水线（425—444）：20 篇 International Journal of Design 开放获取论文，主题成组——A 交互美学与体验本体 4 篇（感知与被感知：交互中的共享知觉与知觉交汇、舞者研究：从身体经验走向交互设计 等）；B 产品情感、幽默与意义建构 4 篇（幽默产品案例研究：Giggle Popper 原则贯穿设计过程的检验、唤起性平衡：以互动赋权为目标的情感交互体验品质 等）；C 产品生态、通用性与人因约束 4 篇（产品生态：理解社会性产品使用与支撑设计文化、通用产品设计的分析框架与表征 等）；D 身体、穿戴与人群差异 4 篇（可穿戴健康技术的配饰路径：一个人本主义方案、"我可以穿这个吗"：穿着动态织物融合服装与数字表达 等）；E 设计研究、教育与产业创新 4 篇（群体音乐即兴系统：十年设计研究教育实践、相同但更好：为渐进式创新而设计的实践 等）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR），20 篇全部成功；与 PDF 文本层词集互校 F1 = 0.935—0.991（均值 0.969）；引文逐字回查全部通过；入库前自检通过（444 目录无缺号、四件齐备、11 章节完整） |
| 2026-11-28 | 20 项 | 第二十二轮流水线（445—464）：8 篇 International Journal of Design 开放获取论文＋12 部 Internet Archive 公有领域典籍，主题成组——A 装饰与图案设计经典 4 部（迈耶《装饰手册》、戴《纹样及其应用》、莫里斯《印刷的技艺》、哈密尔顿《绘画基础分科教程》）；B 住宅·家具·建筑经典 4 部（莫斯《日本住宅及其周边》、斯波福德《家具上的艺术装饰》、谢拉顿《橱柜匠与家具师制图册》附录卷、韦尔《美国柱式教程》下卷）；C 绘画·色彩·园林与制图传统 4 部（罗斯金《现代画家》一、二卷合卷、杰基尔《花园配色方案》、《园林设计随笔》（1772）、《透视绘画艺术》）；D 体验·共识·情感与社交情境 4 篇（宠物犬行为特质提升车内互动情感体验、零售环境顾客体验整体框架、认知结构模型获取消费者共识、SnowGlobe 社会联结支持设计）；E 情境·产业·灵感资源与设计模拟 4 篇（捕捉场景意图与偏好的交互智能、实时 3D 游戏引擎的计算机模拟用户场景、灯具设计师眼中的供应商网站、英格兰西北部设计驱动户外贸易的路径依赖基础）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR）；超 200 页扫描本按 ≤195 页分卷提交后合并，20/20 全部成功；词集 F1 互校：论文对 PDF 文本层、典籍对 IA 官方 OCR；引文逐字回查通过；入库前自检通过（464 目录无缺号、四件齐备、11 章节完整） |
| 2026-11-29 | 20 项 | 第二十五轮流水线（465—484）：20 部 Internet Archive 公有领域设计/装饰/建筑/工艺/美学典籍，主题成组——A 装饰纹样与图案理论 4 部（克雷恩《装饰书籍插画》、罗斯金《费索莱法则》、克雷恩《装饰艺术的主张》、费舍尔《金属珐琅工艺》）；B 建筑理论与建筑史 4 部（罗斯金《建筑与绘画讲座》、钱伯斯《民用建筑装饰论》、哈姆林《建筑史教程》、塔尔梅奇《美国建筑故事》）；C 园林·室内·工艺 4 部（伍德与伯班克《室内装饰的艺术》、布洛姆菲尔德《英国的规则式花园》、雷普顿《景观造园的艺术》、赖特《漫画的艺术》）；D 工艺技术·印刷·蚀刻 4 部（哈默顿《蚀刻与蚀刻家》、普洛默《英语印刷简史》、罗杰斯《木雕艺术》、罗斯金《永恒的欢乐》）；E 美学·色彩·服饰·建筑诗学 4 部（桑塔亚那《美感论》、艾伦《花卉的色彩》、莱斯特《历代服饰》、拉特《建筑的诗学》）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR）；超 200 页扫描本按 ≤190 页分卷提交后合并，38 个分卷全部成功（20/20）；词集 F1 互校典籍对 IA 官方 OCR，均值 0.919；引文逐字回查通过；入库前自检通过（484 目录无缺号、四件齐备、11 章节完整） |
| 2026-11-30 | 20 项 | 第二十六轮流水线（485—504）：20 部 Internet Archive 公有领域设计/装饰/工艺/收藏典籍，主题成组——A 陶瓷·珐琅·锡器收藏经典 4 部（海登《旧瓷闲话》、穆尔《旧瓷之书》、兰道《珐琅与珐琅工艺》、马塞《旧锡器闲话》）；B 珠宝·金属工艺·埃及装饰 4 部（达文波特《珠宝》、伯吉斯《旧铜器与黄铜闲话》、皮特里《埃及装饰艺术》、奥基《旧银器与旧谢菲尔德镀银器》）；C 纺织·蕾丝·织造·印度工艺 4 部（达文波特《英国刺绣书籍装帧》、洛斯《旧蕾丝与针线闲话》、托德《手工织布》、伯德伍德《印度工业艺术》）；D 版画·插画·日本浮世绘 4 部（彭内尔《现代插画》、林顿《木刻大师》、弗莱彻《木版印刷》、比尼恩《日本彩色版画》）；E 家居·家具·服饰·字母装饰 4 部（瓦尼《我们的家居及其装饰》、穆尔《旧家具之书》、克勒《服饰史》、德拉莫特《古今装饰字母》）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR）；超 200 页扫描本按 ≤190 页分卷提交后合并，43 个分卷全部成功（20/20）；词集 F1 互校典籍对 IA 官方 OCR，均值 0.830（低分项为图版密集书，RapidOCR 抽页复核确认内容完整）；引文逐字回查通过；入库前自检通过（504 目录无缺号、四件齐备、11 章节完整） |
| 2026-12-01 | 20 项 | 第二十七轮流水线（505—524）：20 部 Internet Archive 公有领域设计典籍，主题成组——A 舞台与戏剧设计 4 部（克雷《戏剧的艺术》、皮切尔《剧院建造》、克雷《便士玩具书》、考弗《海报的艺术》）；B 纹章与象征 4 部（温康姆《艺术中的虚构与象征生物》、阿夫林《纹章古今》、福克斯-戴维斯《纹章解说》、霍思《浮雕金属工艺》）；C 刺绣与织造 4 部（戴&巴克尔《刺绣艺术》、巴洛《手工与动力织造史》、弗思《藤篮工艺》、布兰登-琼斯《刺绣针法图案与设计》）；D 珠宝与服饰 4 部（威尔逊《银器与珠宝教材》、拉斯伯恩《简明珠宝手册》、麦夸伊德《儿童服饰四百年》、诺里斯《服饰与时尚·卷二》）；E 摄影·照明·藏书票 4 部（斯托里《摄影的故事》、安德森《艺术摄影ABC》、比尔斯《美丽照明》、艾伦《藏书票：收藏家随笔》）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR）；超 200 页扫描本按 ≤190 页分卷提交后合并，37 个分卷全部成功（20/20）；词集 F1 互校典籍对 IA 官方 OCR，均值 0.890；引文逐字回查通过；入库前自检通过（524 目录无缺号、四件齐备、11 章节完整） |
| 2026-12-01 | 10 项 | 平行流水线入库重整（525—534）：并行推送的 10 部 Project Gutenberg 公有领域设计典籍原编号 242—251，与库内 242—251（IJDesign 论文）编号冲突且置于仓库根部，本轮统一迁入「设计类知识积累/」并重编号为 525—534——克拉克《提琴与旧提琴制作家》、菲尔德《印第安篮编的艺术与传奇》、诺森德《园林装饰》、通格《园林设计之书》、史密斯《手套古往今来》、布朗《布景绘画与舞台效果的秘密》、皮切尔《建造剧场》（与 506 同书异源：IA 扫描 VLM 解析 vs PG 电子文本）、麦高恩《欧陆舞台技巧》、刘易斯《哈里发的设计》、菲克斯《霍皮设计中的羽毛符号》。均以章节切分全文本形式入库（无 PDF） |
| 2026-12-04 | 24 项 | 第二十八轮流水线（535—558）：24 部 Internet Archive 公有领域设计典籍，主题成组——A 海报与印刷 2 部（麦克利编《海报：插图月刊纪事》、伍尔诺《大理石纹饰大全》）；B 金属与珠宝 2 部（佩恩《低成本设备下的金属工艺》、奥弗顿《如何制作珠宝》）；C 玩具与手工训练 2 部（卢金《业余爱好者的玩具制作》、摩尔《男孩工坊的工艺训练玩具》）；D 纺织与服饰 10 部（赫明韦《刺绣论》、家政艺术学院《刺绣与装饰针法》、多尔比《教会刺绣：古今考》、兰《篮筐编织与设计》、吉尔罗伊《丝棉麻毛纤维织物史》、哈里斯《南印度地毯织造业专论》、沃尔芬斯伯格《丝绸织造理论》、豪厄尔《裁缝手册》、巴尔东《古代民族服饰》（法文）、基谢拉《法国服饰史》（法文））；E 舞台与建筑 2 部（塞尼尔《古老的韦克菲尔德剧院》、斯沃布里克《罗伯特·亚当兄弟》）；F 纹章与象征 4 部（史蒂文森《苏格兰纹章学》、约翰斯顿《道格拉斯家族纹章》、巴林顿《纹章学通俗入门》、普金《教会装饰与服饰术语汇编》）；G 家具与室内 2 部（彭德雷尔-布罗德赫斯特《英国历史时期家具术语汇编》、布朗《装饰与服饰中的艺术》）。全程使用 MinerU API v4 云端 VLM 高精度解析（model_version=vlm、is_ocr=true，强制 OCR）；超 200 页扫描本按 ≤115 页分卷提交后合并，43 个分卷全部成功（24/24）；词集 F1 互校典籍对 IA 官方 OCR，均值 0.904（538、556 两书 IA OCR 仅含声明页，VLM 全文完整、互校以 VLM 全文为准）；105 条引文经 Grep 逐字回查全部通过；537 作者按题名页由「未署」更正为 Arthur F. Payne；入库前自检通过；入库自检发现 538 与 512 为同一 IA 扫描源（repoussmetalwork00hort）重复，按「一文献一目录」原则剔除并将 539—559 顺延重编号为 538—558；自检通过（558 目录无缺号、四件齐备、11 章节完整） |
| 2026-12-04 | 13 项 | 用户指定 17 篇参考文献查重补全：4 篇已在库（卢斯 04、凡勃伦 08、莫里斯 09、Charnley 07，同文本异版本按查重规则不重建）；另 13 篇以**独立条目**登记（559—571），均为在版／待合规评估文献，仅含公开书目信息与 11 节模板占位，未获取全文、未做 VLM 解析与实质分析，待取得合法授权或开放全文后补齐 |
| 2026-12-05 | 25 项 | 第三十二轮流水线（572—597）：25 部 Internet Archive 公有领域设计典籍，主题成组——A 工艺美术通论 8 部（572 格莱齐尔《历史装饰手册》1906、573 莱顿《设计构想》1880、574 霍奇森《实用细木工与家具设计》1910、575 迈耶《装饰手册》1900、576 阿姆斯特朗《库萨克自由手绘装饰》1895、577 奥兹利《装饰轮廓》1881、589 里德《设计的原理》1905、590 沃德《历史装饰》1897）；B 印刷与书籍 4 部（578 斯科特《家具与住宅装饰设计集》1850、579 布斯《英国图像讽刺》1874、580 彭内尔《石版画与石版画家》1915、581 霍尔姆《书籍的艺术》1914）；C 纺织服饰 4 部（582 昂普尔比《纺织设计》1909、583 舍夫勒伊《色彩对比法则》1861、584 科尔《爱尔兰蕾丝工艺的复兴》1888、585 丘奇《艺术刺绣》1888）；D 建筑与室内 3 部（586 费西《实用住宅装饰》1886、587 沃德《法国文艺复兴建筑》1911、588 舍夫勒伊《色彩和谐与对比原理》1860）；E 陶瓷玻璃 4 部（591 沃利斯《意大利陶瓷艺术》1905、592 尼科尔斯《陶器制作与装饰》1878、593 戴《艺术娱乐指南》1873、594 贝尔施《矿物与色淀颜料制造》1901）；F 金属工艺 3 部（595 基特里奇《新金属工样板书》1896、596 伍德与佩罗《装饰铁艺原创设计集》1867(?)、597 温斯洛兄弟《装饰铁艺》1893—94）。**解析方式**：PyMuPDF 版面感知词级重建 v6（`get_text("words")` 取词 → block/line 归行 → y 中心聚行 → dict 层对齐字号，页眉页脚按 `y0 < H*0.085` 或 `y0 > H*0.93` 剔除并辅以跨页高频行判别）＋ 扫描件自带 OCR 文本层；**本轮未使用 VLM 云端解析**（MinerU API 网关本轮不可用，原因另见总览「受阻事项说明」），故不用 VLM 词集 F1 互校，改以三段式引文核验作为质量闸门。**规模**：解析全文合计 **9,218,553 字符**，章节知识元 **3,180 个**（单篇 7—659 个），PDF 合计约 508 MB（507.6 MB）。**体例**：25 篇全部按 11 节标准模板撰写分析报告，每篇第十节均构建与库内具体文献的关系链，第十一节均如实交代本文献自身局限与本次解析局限。**引文核验**：全篇采用本项目三段式核验法——①空白归一化后作 `in` 判断；②合并软连字符断行后复查；③仍不中者判定为 OCR 块级词序坍缩，只保留可逐字命中的连续片段作直接引文，不可命中者一律改为语义重述并在「引文核验注」中明示。本轮 OCR 质量分布极不均衡：583／588（Chevreul 两书）与 586／587 词序完整、仅需归一空白即可整句命中，为最优；582（Umpleby）词序完整但分行过度；595（105 万字符）、594（72 万字符）、590（36 万字符）呈重度碎片化；596（1.4 万字符）则属"原文本身即无文句"的图录体裁。**解析字符数不等于信息量**，582 即为反例。**勘误**：589 原登记作者"赖斯"据题名页更正为 Rhead 并改目录名；590 作者 James Ward 与 587 作者 W. H. Ward 同姓异人，两处著录已明确区分；582 目录原缺失，已补齐 `original.pdf`＋`source.md`＋`chapters/`。**知识发现**：596→597→595 的时间顺序（1867 产品 → 1894 样式 → 1896 方法）表明美国金属工艺的知识化路径为"先有货、再有样子、最后才有原理"；594／595／592 三书共同反对"配方崇拜／死记步骤"，显示"以原理取代配方"是 19 世纪末技术教育共同体的共识；584／585 与 597 对"手工"一词的两种用法（乡村自救 vs 品质等级）构成一组概念流变材料。**自检**：25 目录六件齐备（`original.pdf`／`source.md`／`chapters/`／`分析报告.md`／`parse_report.json`／`README.md`）、无缺号无重号、11 章节完整。**受阻事项**：①"百度网盘彭昕知识库"无法从本环境直传，全部产物留存于本地流水线目录并投放至 GitHub 仓库；②强制的 VLM 高精度解析本轮未能启用，实际实现为版面感知词级重建 v6 ＋ OCR，差异与影响已在各篇「局限与延伸」中逐条说明。 |
| 2026-12-05 | 修正 | **第 32 批复核与体例统一（投放前自检后的二次修订）**。一、**发现并修复一处重大错配**：582 号 `分析报告.md` 原系按 **595 基特里奇《新金属工样板书》** 撰写（因两篇在同一轮内相邻撰写而串稿），而 582 目录 `582_昂普尔比_纺织设计` 的实际产物为 Fenwick Umpleby《Textile Design》(1909, 376 页, 349,642 字符, 80 章节)。已据 `original.pdf` 页数与首页文本、`source.md` 全文重新确认归属，并**整篇重写** 582 报告（新增「设计＝工作计画」完备性判据、意匠纸至纹板的七级技术链、提花与纱罗机构、纤维对色的影响、配色与成本核算并列的方法论理由等，9 条引文经核验全部命中），同步修正 596 中误引的 IA id。二、**体例统一**：572—581 第八节标题「对设计实践的启示」统一为「对设计实践启示」；572—589 第九节末尾的括注式说明统一改写为以 **［引文核验注］** 开头的条目（内容不删不改，仅加标识并补入三段式核验的逐条判定结果，说明何处经第①②③段处理）。三、**实质性扩充**（针对篇幅与原文规模不匹配的三篇）：573 补入此前完全缺漏的 **第二章「四十条设计通则」** 全文梳理（构造从属、比例、几何基础、明暗、观看距离、色彩、材料差异、建筑两原则八组，含 Grace 十二组和谐对比与 Field 黄 3／红 5／蓝 8 中和比例），573 由 5,544 字符增至 32,449；574 补入 **「新奇—品味—实用」三要素**与三原则（合适／效用／正当）的完整结构，并纠正原报告把「新奇」单句抽出以致语义走偏的问题（原书明确称新奇「始终是一种愉悦之源」），补入「软包商永远在谋划革命」一段作为计划性淘汰的一手描述，574 由 5,293 增至 27,080；575 补入 **300 号图版完整编排表**（Div. I 元素 1–80／Div. II 构件 81–180／Div. III 对象 181–300）及其三点方法论意义，575 由 5,956 增至 26,084。四、**结构化**：26 个 `parse_report.json` 增补 `analysis` 字段（报告字符数、引文行数、核验方法、核验注存在性、模板节数）。五、**自检结果**：26 目录、**0 错误、0 提醒**（此前为 28 错误、3 提醒）。全批分析报告合计 **314,969 字符**，平均 12,114 字符，最短 6,256（572），最长 21,393。 |

## 2026-12-05 新增批次（第 33 批，598—622）

本批 **25 篇**，均为合法开放获取来源（OpenAlex 检出金色/绿色 OA、机构知识库），逐篇经高精度 VLM 页面 OCR 转录并按 11 节模板分析。

| 库内 ID | 文献题名 | 年份 | 主类 | 许可 | 解析字符数 |
|---|---|---|---|---|---|
| 598 | [On graphic memory as a strategy for design history](印刷与书籍/598_On graphic memory as a strategy for design history/README.md) | 2014 | 印刷与书籍 | other-oa | 20664 |
| 599 | [Messy History vs. Neat History: Toward an Expanded View of Women in Graphic Design.](印刷与书籍/599_Messy History vs. Neat History: Toward an Expanded View of W/README.md) | 1994 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13392 |
| 600 | [Título comercial: Evolución de las metodologías de diseño en el movimiento Arts and Crafts y de las escuelas Bauhaus, New Bauhaus y HFG Ulm](工艺美术通论/600_Título comercial: Evolución de las metodologías de diseño en/README.md) | 2011 | 工艺美术通论 | cc-by-nc-sa | 8962 |
| 601 | [Design frontiers: territories, concepts, technologies [=ICDHS 2012 - 8th Conference of the International Committee for Design History & Design Studies]](工艺美术通论/601_Design frontiers: territories, concepts, technologies [=ICDH/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 8310 |
| 602 | [An Alternative Approach to Teaching Architectural History: Redrawing the Pedagogical Boundaries between Architectural History and Design Studio with Flexible and Blended Methods](建筑与室内/602_An Alternative Approach to Teaching Architectural History: R/README.md) | 2021 | 建筑与室内 | cc-by-nc-sa | 21229 |
| 603 | [HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE MODERN TEXTILE INDUSTRY](纺织服饰/603_HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE/README.md) | 2025 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 20169 |
| 604 | [On The History Of The Uzbek National Design Of Textile Materials](纺织服饰/604_On The History Of The Uzbek National Design Of Textile Mater/README.md) | 2018 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 15963 |
| 605 | [History of the Armenian typography on the Former Polish Lands](印刷与书籍/605_History of the Armenian typography on the Former Polish Land/README.md) | 2026 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 23006 |
| 606 | [DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A FORM OF PRESERVATION AND EDUCATION OF INDONESIA'S CULTURE HISTORY](印刷与书籍/606_DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A/README.md) | 2023 | 印刷与书籍 | cc-by-nc-sa | 13195 |
| 607 | [A fundamental study for the development of a design history education method using the KJ method](设计史论方法/607_A fundamental study for the development of a design history/README.md) | 2022 | 设计史论方法 | cc-by-nc | 8423 |
| 608 | [Urban transformations: a history of design ideas](建筑与室内/608_Urban transformations: a history of design ideas/README.md) | 2000 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 24184 |
| 609 | [Design theory: history, state of the art and advancements](设计史论方法/609_Design theory: history, state of the art and advancements/README.md) | 2013 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 24377 |
| 610 | [Introduction: Professionalization as a Focus in Interior Design History](建筑与室内/610_Introduction: Professionalization as a Focus in Interior Des/README.md) | 2008 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 17935 |
| 611 | [Design history of China's gated cities and neighbourhoods: Prototype and evolution](工艺美术通论/611_Design history of China's gated cities and neighbourhoods: P/README.md) | 2009 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 8783 |
| 612 | [A New History of Temporal Typography: Towards Fluid Letterforms](印刷与书籍/612_A New History of Temporal Typography: Towards Fluid Letterfo/README.md) | 2013 | 印刷与书籍 | cc-by-nc-nd | 9516 |
| 613 | [Creative movement "Arts and Crafts" and its contribution to the development of design](工艺美术通论/613_Creative movement "Arts and Crafts" and its contribution to/README.md) | 2020 | 工艺美术通论 | cc-by | 14346 |
| 614 | [African Wax Print Fabric Design and Production History of Akosombo Textiles Limited in Ghana](印刷与书籍/614_African Wax Print Fabric Design and Production History of Ak/README.md) | 2025 | 印刷与书籍 | other-oa | 13059 |
| 615 | [Designer of the Canon: A Case Study of Swiss Graphic Design Historiography and Tastemaking](印刷与书籍/615_Designer of the Canon: A Case Study of Swiss Graphic Design/README.md) | 2014 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 18180 |
| 616 | [Book Design as Tegel Information Media and Its History in Indonesia](印刷与书籍/616_Book Design as Tegel Information Media and Its History in In/README.md) | 2023 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13799 |
| 617 | [Textile design: print of life in the history of art](印刷与书籍/617_Textile design: print of life in the history of art/README.md) | 2023 | 印刷与书籍 | cc-by-nc | 16541 |
| 618 | [Academic typography in the history of Russian art and enlightenment in the first half of the eighteenth century. In honour of the 300th anniversary of the russian academy of sciences](印刷与书籍/618_Academic typography in the history of Russian art and enligh/README.md) | 2024 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 20707 |
| 619 | [Coloured Lives of Plastic: A History of Colour in Plastic Furniture Design](建筑与室内/619_Coloured Lives of Plastic: A History of Colour in Plastic Fu/README.md) | 2025 | 建筑与室内 | cc-by | 14830 |
| 620 | [Design history: from service subject to discrete discipline](工艺美术通论/620_Design history: from service subject to discrete discipline/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 22808 |
| 621 | [Toward a horizontal historiography of design. Interiors as mediated sites of knowledge](建筑与室内/621_Toward a horizontal historiography of design. Interiors as m/README.md) | 2026 | 建筑与室内 | cc-by-nc-nd | 5613 |
| 622 | [HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE DESIGN IN THE PAN-EUROPEAN CONTEXT AND IN UKRAINE AT THE CURRENT STAGE OF DEVELOPMENT](建筑与室内/622_HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE/README.md) | 2026 | 建筑与室内 | cc-by | 25259 |

**主题分布**：印刷与书籍 10、工艺美术通论 5、建筑与室内 6、纺织服饰 2、设计史论方法 2

**解析统计**：VLM 解析 25 篇；OCR 启用 25 篇；解析字符数合计 403250；章节知识元 136 个；关系链 63 条。

**校验结果**：{"count": 25, "count_ok": true, "headings_all_ok": true, "quotes_total": 41, "quotes_verified": 28, "sources_compliant": true, "relations_total": 63, "relations_dangling": 63, "blocked_count": 0}

**联读建议**：见 [联读建议_2026-12-05.md](联读建议_2026-12-05.md)。

**受阻说明**：百度网盘写入通道未配置，本批未上传；13 项在版书目（559—571）无合法开放全文，保持书目登记状态，未作全文分析。

## 2026-12-05 新增批次（第 33 批，598—622）

本批 **25 篇**，均为合法开放获取来源（OpenAlex 检出金色/绿色 OA、机构知识库），逐篇经高精度 VLM 页面 OCR 转录并按 11 节模板分析。

| 库内 ID | 文献题名 | 年份 | 主类 | 许可 | 解析字符数 |
|---|---|---|---|---|---|
| 598 | [On graphic memory as a strategy for design history](印刷与书籍/598_On graphic memory as a strategy for design history/README.md) | 2014 | 印刷与书籍 | other-oa | 20664 |
| 599 | [Messy History vs. Neat History: Toward an Expanded View of Women in Graphic Design.](印刷与书籍/599_Messy History vs. Neat History: Toward an Expanded View of W/README.md) | 1994 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13392 |
| 600 | [Título comercial: Evolución de las metodologías de diseño en el movimiento Arts and Crafts y de las escuelas Bauhaus, New Bauhaus y HFG Ulm](工艺美术通论/600_Título comercial: Evolución de las metodologías de diseño en/README.md) | 2011 | 工艺美术通论 | cc-by-nc-sa | 8962 |
| 601 | [Design frontiers: territories, concepts, technologies [=ICDHS 2012 - 8th Conference of the International Committee for Design History & Design Studies]](工艺美术通论/601_Design frontiers: territories, concepts, technologies [=ICDH/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 8310 |
| 602 | [An Alternative Approach to Teaching Architectural History: Redrawing the Pedagogical Boundaries between Architectural History and Design Studio with Flexible and Blended Methods](建筑与室内/602_An Alternative Approach to Teaching Architectural History: R/README.md) | 2021 | 建筑与室内 | cc-by-nc-sa | 21229 |
| 603 | [HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE MODERN TEXTILE INDUSTRY](纺织服饰/603_HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE/README.md) | 2025 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 20169 |
| 604 | [On The History Of The Uzbek National Design Of Textile Materials](纺织服饰/604_On The History Of The Uzbek National Design Of Textile Mater/README.md) | 2018 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 15963 |
| 605 | [History of the Armenian typography on the Former Polish Lands](印刷与书籍/605_History of the Armenian typography on the Former Polish Land/README.md) | 2026 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 23006 |
| 606 | [DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A FORM OF PRESERVATION AND EDUCATION OF INDONESIA'S CULTURE HISTORY](印刷与书籍/606_DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A/README.md) | 2023 | 印刷与书籍 | cc-by-nc-sa | 13195 |
| 607 | [A fundamental study for the development of a design history education method using the KJ method](设计史论方法/607_A fundamental study for the development of a design history/README.md) | 2022 | 设计史论方法 | cc-by-nc | 8423 |
| 608 | [Urban transformations: a history of design ideas](建筑与室内/608_Urban transformations: a history of design ideas/README.md) | 2000 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 24184 |
| 609 | [Design theory: history, state of the art and advancements](设计史论方法/609_Design theory: history, state of the art and advancements/README.md) | 2013 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 24377 |
| 610 | [Introduction: Professionalization as a Focus in Interior Design History](建筑与室内/610_Introduction: Professionalization as a Focus in Interior Des/README.md) | 2008 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 17935 |
| 611 | [Design history of China's gated cities and neighbourhoods: Prototype and evolution](工艺美术通论/611_Design history of China's gated cities and neighbourhoods: P/README.md) | 2009 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 8783 |
| 612 | [A New History of Temporal Typography: Towards Fluid Letterforms](印刷与书籍/612_A New History of Temporal Typography: Towards Fluid Letterfo/README.md) | 2013 | 印刷与书籍 | cc-by-nc-nd | 9516 |
| 613 | [Creative movement "Arts and Crafts" and its contribution to the development of design](工艺美术通论/613_Creative movement "Arts and Crafts" and its contribution to/README.md) | 2020 | 工艺美术通论 | cc-by | 14346 |
| 614 | [African Wax Print Fabric Design and Production History of Akosombo Textiles Limited in Ghana](印刷与书籍/614_African Wax Print Fabric Design and Production History of Ak/README.md) | 2025 | 印刷与书籍 | other-oa | 13059 |
| 615 | [Designer of the Canon: A Case Study of Swiss Graphic Design Historiography and Tastemaking](印刷与书籍/615_Designer of the Canon: A Case Study of Swiss Graphic Design/README.md) | 2014 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 18180 |
| 616 | [Book Design as Tegel Information Media and Its History in Indonesia](印刷与书籍/616_Book Design as Tegel Information Media and Its History in In/README.md) | 2023 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13799 |
| 617 | [Textile design: print of life in the history of art](印刷与书籍/617_Textile design: print of life in the history of art/README.md) | 2023 | 印刷与书籍 | cc-by-nc | 16541 |
| 618 | [Academic typography in the history of Russian art and enlightenment in the first half of the eighteenth century. In honour of the 300th anniversary of the russian academy of sciences](印刷与书籍/618_Academic typography in the history of Russian art and enligh/README.md) | 2024 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 20707 |
| 619 | [Coloured Lives of Plastic: A History of Colour in Plastic Furniture Design](建筑与室内/619_Coloured Lives of Plastic: A History of Colour in Plastic Fu/README.md) | 2025 | 建筑与室内 | cc-by | 14830 |
| 620 | [Design history: from service subject to discrete discipline](工艺美术通论/620_Design history: from service subject to discrete discipline/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 22808 |
| 621 | [Toward a horizontal historiography of design. Interiors as mediated sites of knowledge](建筑与室内/621_Toward a horizontal historiography of design. Interiors as m/README.md) | 2026 | 建筑与室内 | cc-by-nc-nd | 5613 |
| 622 | [HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE DESIGN IN THE PAN-EUROPEAN CONTEXT AND IN UKRAINE AT THE CURRENT STAGE OF DEVELOPMENT](建筑与室内/622_HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE/README.md) | 2026 | 建筑与室内 | cc-by | 25259 |

**主题分布**：印刷与书籍 10、工艺美术通论 5、建筑与室内 6、纺织服饰 2、设计史论方法 2

**解析统计**：VLM 解析 25 篇；OCR 启用 25 篇；解析字符数合计 403250；章节知识元 136 个；关系链 63 条。

**校验结果**：{"count": 25, "count_ok": true, "headings_all_ok": true, "quotes_total": 54, "quotes_verified": 54, "sources_compliant": true, "relations_total": 63, "relations_dangling": 33, "blocked_count": 0}

**联读建议**：见 [联读建议_2026-12-05.md](联读建议_2026-12-05.md)。

**受阻说明**：百度网盘写入通道未配置，本批未上传；13 项在版书目（559—571）无合法开放全文，保持书目登记状态，未作全文分析。

## 2026-12-05 新增批次（第 33 批，598—622）

本批 **25 篇**，均为合法开放获取来源（OpenAlex 检出金色/绿色 OA、机构知识库），逐篇经高精度 VLM 页面 OCR 转录并按 11 节模板分析。

| 库内 ID | 文献题名 | 年份 | 主类 | 许可 | 解析字符数 |
|---|---|---|---|---|---|
| 598 | [On graphic memory as a strategy for design history](印刷与书籍/598_On graphic memory as a strategy for design history/README.md) | 2014 | 印刷与书籍 | other-oa | 20664 |
| 599 | [Messy History vs. Neat History: Toward an Expanded View of Women in Graphic Design.](印刷与书籍/599_Messy History vs. Neat History: Toward an Expanded View of W/README.md) | 1994 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13392 |
| 600 | [Título comercial: Evolución de las metodologías de diseño en el movimiento Arts and Crafts y de las escuelas Bauhaus, New Bauhaus y HFG Ulm](工艺美术通论/600_Título comercial: Evolución de las metodologías de diseño en/README.md) | 2011 | 工艺美术通论 | cc-by-nc-sa | 8962 |
| 601 | [Design frontiers: territories, concepts, technologies [=ICDHS 2012 - 8th Conference of the International Committee for Design History & Design Studies]](工艺美术通论/601_Design frontiers: territories, concepts, technologies [=ICDH/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 8310 |
| 602 | [An Alternative Approach to Teaching Architectural History: Redrawing the Pedagogical Boundaries between Architectural History and Design Studio with Flexible and Blended Methods](建筑与室内/602_An Alternative Approach to Teaching Architectural History: R/README.md) | 2021 | 建筑与室内 | cc-by-nc-sa | 21229 |
| 603 | [HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE MODERN TEXTILE INDUSTRY](纺织服饰/603_HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE/README.md) | 2025 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 20169 |
| 604 | [On The History Of The Uzbek National Design Of Textile Materials](纺织服饰/604_On The History Of The Uzbek National Design Of Textile Mater/README.md) | 2018 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 15963 |
| 605 | [History of the Armenian typography on the Former Polish Lands](印刷与书籍/605_History of the Armenian typography on the Former Polish Land/README.md) | 2026 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 23006 |
| 606 | [DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A FORM OF PRESERVATION AND EDUCATION OF INDONESIA'S CULTURE HISTORY](印刷与书籍/606_DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A/README.md) | 2023 | 印刷与书籍 | cc-by-nc-sa | 13195 |
| 607 | [A fundamental study for the development of a design history education method using the KJ method](设计史论方法/607_A fundamental study for the development of a design history/README.md) | 2022 | 设计史论方法 | cc-by-nc | 8423 |
| 608 | [Urban transformations: a history of design ideas](建筑与室内/608_Urban transformations: a history of design ideas/README.md) | 2000 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 24184 |
| 609 | [Design theory: history, state of the art and advancements](设计史论方法/609_Design theory: history, state of the art and advancements/README.md) | 2013 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 24377 |
| 610 | [Introduction: Professionalization as a Focus in Interior Design History](建筑与室内/610_Introduction: Professionalization as a Focus in Interior Des/README.md) | 2008 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 17935 |
| 611 | [Design history of China's gated cities and neighbourhoods: Prototype and evolution](工艺美术通论/611_Design history of China's gated cities and neighbourhoods: P/README.md) | 2009 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 8783 |
| 612 | [A New History of Temporal Typography: Towards Fluid Letterforms](印刷与书籍/612_A New History of Temporal Typography: Towards Fluid Letterfo/README.md) | 2013 | 印刷与书籍 | cc-by-nc-nd | 9516 |
| 613 | [Creative movement "Arts and Crafts" and its contribution to the development of design](工艺美术通论/613_Creative movement "Arts and Crafts" and its contribution to/README.md) | 2020 | 工艺美术通论 | cc-by | 14346 |
| 614 | [African Wax Print Fabric Design and Production History of Akosombo Textiles Limited in Ghana](印刷与书籍/614_African Wax Print Fabric Design and Production History of Ak/README.md) | 2025 | 印刷与书籍 | other-oa | 13059 |
| 615 | [Designer of the Canon: A Case Study of Swiss Graphic Design Historiography and Tastemaking](印刷与书籍/615_Designer of the Canon: A Case Study of Swiss Graphic Design/README.md) | 2014 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 18180 |
| 616 | [Book Design as Tegel Information Media and Its History in Indonesia](印刷与书籍/616_Book Design as Tegel Information Media and Its History in In/README.md) | 2023 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13799 |
| 617 | [Textile design: print of life in the history of art](印刷与书籍/617_Textile design: print of life in the history of art/README.md) | 2023 | 印刷与书籍 | cc-by-nc | 16541 |
| 618 | [Academic typography in the history of Russian art and enlightenment in the first half of the eighteenth century. In honour of the 300th anniversary of the russian academy of sciences](印刷与书籍/618_Academic typography in the history of Russian art and enligh/README.md) | 2024 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 20707 |
| 619 | [Coloured Lives of Plastic: A History of Colour in Plastic Furniture Design](建筑与室内/619_Coloured Lives of Plastic: A History of Colour in Plastic Fu/README.md) | 2025 | 建筑与室内 | cc-by | 14830 |
| 620 | [Design history: from service subject to discrete discipline](工艺美术通论/620_Design history: from service subject to discrete discipline/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 22808 |
| 621 | [Toward a horizontal historiography of design. Interiors as mediated sites of knowledge](建筑与室内/621_Toward a horizontal historiography of design. Interiors as m/README.md) | 2026 | 建筑与室内 | cc-by-nc-nd | 5613 |
| 622 | [HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE DESIGN IN THE PAN-EUROPEAN CONTEXT AND IN UKRAINE AT THE CURRENT STAGE OF DEVELOPMENT](建筑与室内/622_HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE/README.md) | 2026 | 建筑与室内 | cc-by | 25259 |

**主题分布**：印刷与书籍 10、工艺美术通论 5、建筑与室内 6、纺织服饰 2、设计史论方法 2

**解析统计**：VLM 解析 25 篇；OCR 启用 25 篇；解析字符数合计 403250；章节知识元 136 个；关系链 63 条。

**校验结果**：{"count": 25, "count_ok": true, "headings_all_ok": true, "quotes_total": 54, "quotes_verified": 54, "sources_compliant": true, "relations_total": 63, "relations_dangling": 27, "blocked_count": 0}

**联读建议**：见 [联读建议_2026-12-05.md](联读建议_2026-12-05.md)。

**受阻说明**：百度网盘写入通道未配置，本批未上传；13 项在版书目（559—571）无合法开放全文，保持书目登记状态，未作全文分析。

## 2026-12-05 新增批次（第 33 批，598—622）

本批 **25 篇**，均为合法开放获取来源（OpenAlex 检出金色/绿色 OA、机构知识库），逐篇经高精度 VLM 页面 OCR 转录并按 11 节模板分析。

| 库内 ID | 文献题名 | 年份 | 主类 | 许可 | 解析字符数 |
|---|---|---|---|---|---|
| 598 | [On graphic memory as a strategy for design history](印刷与书籍/598_On graphic memory as a strategy for design history/README.md) | 2014 | 印刷与书籍 | other-oa | 20664 |
| 599 | [Messy History vs. Neat History: Toward an Expanded View of Women in Graphic Design.](印刷与书籍/599_Messy History vs. Neat History: Toward an Expanded View of W/README.md) | 1994 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13392 |
| 600 | [Título comercial: Evolución de las metodologías de diseño en el movimiento Arts and Crafts y de las escuelas Bauhaus, New Bauhaus y HFG Ulm](工艺美术通论/600_Título comercial: Evolución de las metodologías de diseño en/README.md) | 2011 | 工艺美术通论 | cc-by-nc-sa | 8962 |
| 601 | [Design frontiers: territories, concepts, technologies [=ICDHS 2012 - 8th Conference of the International Committee for Design History & Design Studies]](工艺美术通论/601_Design frontiers: territories, concepts, technologies [=ICDH/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 8310 |
| 602 | [An Alternative Approach to Teaching Architectural History: Redrawing the Pedagogical Boundaries between Architectural History and Design Studio with Flexible and Blended Methods](建筑与室内/602_An Alternative Approach to Teaching Architectural History: R/README.md) | 2021 | 建筑与室内 | cc-by-nc-sa | 21229 |
| 603 | [HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE MODERN TEXTILE INDUSTRY](纺织服饰/603_HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE/README.md) | 2025 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 20169 |
| 604 | [On The History Of The Uzbek National Design Of Textile Materials](纺织服饰/604_On The History Of The Uzbek National Design Of Textile Mater/README.md) | 2018 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 15963 |
| 605 | [History of the Armenian typography on the Former Polish Lands](印刷与书籍/605_History of the Armenian typography on the Former Polish Land/README.md) | 2026 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 23006 |
| 606 | [DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A FORM OF PRESERVATION AND EDUCATION OF INDONESIA'S CULTURE HISTORY](印刷与书籍/606_DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A/README.md) | 2023 | 印刷与书籍 | cc-by-nc-sa | 13195 |
| 607 | [A fundamental study for the development of a design history education method using the KJ method](设计史论方法/607_A fundamental study for the development of a design history/README.md) | 2022 | 设计史论方法 | cc-by-nc | 8423 |
| 608 | [Urban transformations: a history of design ideas](建筑与室内/608_Urban transformations: a history of design ideas/README.md) | 2000 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 24184 |
| 609 | [Design theory: history, state of the art and advancements](设计史论方法/609_Design theory: history, state of the art and advancements/README.md) | 2013 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 24377 |
| 610 | [Introduction: Professionalization as a Focus in Interior Design History](建筑与室内/610_Introduction: Professionalization as a Focus in Interior Des/README.md) | 2008 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 17935 |
| 611 | [Design history of China's gated cities and neighbourhoods: Prototype and evolution](工艺美术通论/611_Design history of China's gated cities and neighbourhoods: P/README.md) | 2009 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 8783 |
| 612 | [A New History of Temporal Typography: Towards Fluid Letterforms](印刷与书籍/612_A New History of Temporal Typography: Towards Fluid Letterfo/README.md) | 2013 | 印刷与书籍 | cc-by-nc-nd | 9516 |
| 613 | [Creative movement "Arts and Crafts" and its contribution to the development of design](工艺美术通论/613_Creative movement "Arts and Crafts" and its contribution to/README.md) | 2020 | 工艺美术通论 | cc-by | 14346 |
| 614 | [African Wax Print Fabric Design and Production History of Akosombo Textiles Limited in Ghana](印刷与书籍/614_African Wax Print Fabric Design and Production History of Ak/README.md) | 2025 | 印刷与书籍 | other-oa | 13059 |
| 615 | [Designer of the Canon: A Case Study of Swiss Graphic Design Historiography and Tastemaking](印刷与书籍/615_Designer of the Canon: A Case Study of Swiss Graphic Design/README.md) | 2014 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 18180 |
| 616 | [Book Design as Tegel Information Media and Its History in Indonesia](印刷与书籍/616_Book Design as Tegel Information Media and Its History in In/README.md) | 2023 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13799 |
| 617 | [Textile design: print of life in the history of art](印刷与书籍/617_Textile design: print of life in the history of art/README.md) | 2023 | 印刷与书籍 | cc-by-nc | 16541 |
| 618 | [Academic typography in the history of Russian art and enlightenment in the first half of the eighteenth century. In honour of the 300th anniversary of the russian academy of sciences](印刷与书籍/618_Academic typography in the history of Russian art and enligh/README.md) | 2024 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 20707 |
| 619 | [Coloured Lives of Plastic: A History of Colour in Plastic Furniture Design](建筑与室内/619_Coloured Lives of Plastic: A History of Colour in Plastic Fu/README.md) | 2025 | 建筑与室内 | cc-by | 14830 |
| 620 | [Design history: from service subject to discrete discipline](工艺美术通论/620_Design history: from service subject to discrete discipline/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 22808 |
| 621 | [Toward a horizontal historiography of design. Interiors as mediated sites of knowledge](建筑与室内/621_Toward a horizontal historiography of design. Interiors as m/README.md) | 2026 | 建筑与室内 | cc-by-nc-nd | 5613 |
| 622 | [HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE DESIGN IN THE PAN-EUROPEAN CONTEXT AND IN UKRAINE AT THE CURRENT STAGE OF DEVELOPMENT](建筑与室内/622_HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE/README.md) | 2026 | 建筑与室内 | cc-by | 25259 |

**主题分布**：印刷与书籍 10、工艺美术通论 5、建筑与室内 6、纺织服饰 2、设计史论方法 2

**解析统计**：VLM 解析 25 篇；OCR 启用 25 篇；解析字符数合计 403250；章节知识元 136 个；关系链 63 条。

**校验结果**：{"count": 25, "count_ok": true, "headings_all_ok": true, "quotes_total": 54, "quotes_verified": 54, "sources_compliant": true, "relations_total": 63, "relations_dangling": 0, "blocked_count": 0}

**联读建议**：见 [联读建议_2026-12-05.md](联读建议_2026-12-05.md)。

**受阻说明**：百度网盘写入通道未配置，本批未上传；13 项在版书目（559—571）无合法开放全文，保持书目登记状态，未作全文分析。

## 2026-12-05 新增批次（第 33 批，598—622）

本批 **25 篇**，均为合法开放获取来源（OpenAlex 检出金色/绿色 OA、机构知识库），逐篇经高精度 VLM 页面 OCR 转录并按 11 节模板分析。

| 库内 ID | 文献题名 | 年份 | 主类 | 许可 | 解析字符数 |
|---|---|---|---|---|---|
| 598 | [On graphic memory as a strategy for design history](印刷与书籍/598_On graphic memory as a strategy for design history/README.md) | 2014 | 印刷与书籍 | other-oa | 20664 |
| 599 | [Messy History vs. Neat History: Toward an Expanded View of Women in Graphic Design.](印刷与书籍/599_Messy History vs. Neat History: Toward an Expanded View of W/README.md) | 1994 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13392 |
| 600 | [Título comercial: Evolución de las metodologías de diseño en el movimiento Arts and Crafts y de las escuelas Bauhaus, New Bauhaus y HFG Ulm](工艺美术通论/600_Título comercial: Evolución de las metodologías de diseño en/README.md) | 2011 | 工艺美术通论 | cc-by-nc-sa | 8962 |
| 601 | [Design frontiers: territories, concepts, technologies [=ICDHS 2012 - 8th Conference of the International Committee for Design History & Design Studies]](工艺美术通论/601_Design frontiers: territories, concepts, technologies [=ICDH/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 8310 |
| 602 | [An Alternative Approach to Teaching Architectural History: Redrawing the Pedagogical Boundaries between Architectural History and Design Studio with Flexible and Blended Methods](建筑与室内/602_An Alternative Approach to Teaching Architectural History: R/README.md) | 2021 | 建筑与室内 | cc-by-nc-sa | 21229 |
| 603 | [HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE MODERN TEXTILE INDUSTRY](纺织服饰/603_HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE/README.md) | 2025 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 20169 |
| 604 | [On The History Of The Uzbek National Design Of Textile Materials](纺织服饰/604_On The History Of The Uzbek National Design Of Textile Mater/README.md) | 2018 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 15963 |
| 605 | [History of the Armenian typography on the Former Polish Lands](印刷与书籍/605_History of the Armenian typography on the Former Polish Land/README.md) | 2026 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 23006 |
| 606 | [DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A FORM OF PRESERVATION AND EDUCATION OF INDONESIA'S CULTURE HISTORY](印刷与书籍/606_DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A/README.md) | 2023 | 印刷与书籍 | cc-by-nc-sa | 13195 |
| 607 | [A fundamental study for the development of a design history education method using the KJ method](设计史论方法/607_A fundamental study for the development of a design history/README.md) | 2022 | 设计史论方法 | cc-by-nc | 8423 |
| 608 | [Urban transformations: a history of design ideas](建筑与室内/608_Urban transformations: a history of design ideas/README.md) | 2000 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 24184 |
| 609 | [Design theory: history, state of the art and advancements](设计史论方法/609_Design theory: history, state of the art and advancements/README.md) | 2013 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 24377 |
| 610 | [Introduction: Professionalization as a Focus in Interior Design History](建筑与室内/610_Introduction: Professionalization as a Focus in Interior Des/README.md) | 2008 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 17935 |
| 611 | [Design history of China's gated cities and neighbourhoods: Prototype and evolution](纺织服饰/611_Design history of China's gated cities and neighbourhoods: P/README.md) | 2009 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 8783 |
| 612 | [A New History of Temporal Typography: Towards Fluid Letterforms](纺织服饰/612_A New History of Temporal Typography: Towards Fluid Letterfo/README.md) | 2013 | 纺织服饰 | cc-by-nc-nd | 9516 |
| 613 | [Creative movement "Arts and Crafts" and its contribution to the development of design](工艺美术通论/613_Creative movement "Arts and Crafts" and its contribution to/README.md) | 2020 | 工艺美术通论 | cc-by | 14346 |
| 614 | [African Wax Print Fabric Design and Production History of Akosombo Textiles Limited in Ghana](印刷与书籍/614_African Wax Print Fabric Design and Production History of Ak/README.md) | 2025 | 印刷与书籍 | other-oa | 13059 |
| 615 | [Designer of the Canon: A Case Study of Swiss Graphic Design Historiography and Tastemaking](印刷与书籍/615_Designer of the Canon: A Case Study of Swiss Graphic Design/README.md) | 2014 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 18180 |
| 616 | [Book Design as Tegel Information Media and Its History in Indonesia](印刷与书籍/616_Book Design as Tegel Information Media and Its History in In/README.md) | 2023 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13799 |
| 617 | [Textile design: print of life in the history of art](印刷与书籍/617_Textile design: print of life in the history of art/README.md) | 2023 | 印刷与书籍 | cc-by-nc | 16541 |
| 618 | [Academic typography in the history of Russian art and enlightenment in the first half of the eighteenth century. In honour of the 300th anniversary of the russian academy of sciences](印刷与书籍/618_Academic typography in the history of Russian art and enligh/README.md) | 2024 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 20707 |
| 619 | [Coloured Lives of Plastic: A History of Colour in Plastic Furniture Design](建筑与室内/619_Coloured Lives of Plastic: A History of Colour in Plastic Fu/README.md) | 2025 | 建筑与室内 | cc-by | 14830 |
| 620 | [Design history: from service subject to discrete discipline](工艺美术通论/620_Design history: from service subject to discrete discipline/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 22808 |
| 621 | [Toward a horizontal historiography of design. Interiors as mediated sites of knowledge](建筑与室内/621_Toward a horizontal historiography of design. Interiors as m/README.md) | 2026 | 建筑与室内 | cc-by-nc-nd | 5613 |
| 622 | [HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE DESIGN IN THE PAN-EUROPEAN CONTEXT AND IN UKRAINE AT THE CURRENT STAGE OF DEVELOPMENT](建筑与室内/622_HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE/README.md) | 2026 | 建筑与室内 | cc-by | 25259 |

**主题分布**：印刷与书籍 9、工艺美术通论 4、建筑与室内 6、纺织服饰 4、设计史论方法 2

**解析统计**：VLM 解析 25 篇；OCR 启用 25 篇；解析字符数合计 403250；章节知识元 136 个；关系链 63 条。

**校验结果**：{"count": 25, "count_ok": true, "headings_all_ok": true, "quotes_total": 54, "quotes_verified": 54, "sources_compliant": true, "relations_total": 63, "relations_dangling": 0, "blocked_count": 0}

**联读建议**：见 [联读建议_2026-12-05.md](联读建议_2026-12-05.md)。

**受阻说明**：百度网盘写入通道未配置，本批未上传；13 项在版书目（559—571）无合法开放全文，保持书目登记状态，未作全文分析。

## 2026-12-05 新增批次（第 33 批，598—622）

本批 **25 篇**，均为合法开放获取来源（OpenAlex 检出金色/绿色 OA、机构知识库），逐篇经高精度 VLM 页面 OCR 转录并按 11 节模板分析。

| 库内 ID | 文献题名 | 年份 | 主类 | 许可 | 解析字符数 |
|---|---|---|---|---|---|
| 598 | [On graphic memory as a strategy for design history](印刷与书籍/598_On graphic memory as a strategy for design history/README.md) | 2014 | 印刷与书籍 | other-oa | 20664 |
| 599 | [Messy History vs. Neat History: Toward an Expanded View of Women in Graphic Design.](印刷与书籍/599_Messy History vs. Neat History: Toward an Expanded View of W/README.md) | 1994 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13392 |
| 600 | [Título comercial: Evolución de las metodologías de diseño en el movimiento Arts and Crafts y de las escuelas Bauhaus, New Bauhaus y HFG Ulm](工艺美术通论/600_Título comercial: Evolución de las metodologías de diseño en/README.md) | 2011 | 工艺美术通论 | cc-by-nc-sa | 8962 |
| 601 | [Design frontiers: territories, concepts, technologies [=ICDHS 2012 - 8th Conference of the International Committee for Design History & Design Studies]](工艺美术通论/601_Design frontiers: territories, concepts, technologies [=ICDH/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 8310 |
| 602 | [An Alternative Approach to Teaching Architectural History: Redrawing the Pedagogical Boundaries between Architectural History and Design Studio with Flexible and Blended Methods](建筑与室内/602_An Alternative Approach to Teaching Architectural History: R/README.md) | 2021 | 建筑与室内 | cc-by-nc-sa | 21229 |
| 603 | [HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE MODERN TEXTILE INDUSTRY](纺织服饰/603_HISTORY OF DEVELOPMENT AND VALUE OF ECOLOGICAL DESIGN IN THE/README.md) | 2025 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 20169 |
| 604 | [On The History Of The Uzbek National Design Of Textile Materials](纺织服饰/604_On The History Of The Uzbek National Design Of Textile Mater/README.md) | 2018 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 15963 |
| 605 | [History of the Armenian typography on the Former Polish Lands](印刷与书籍/605_History of the Armenian typography on the Former Polish Land/README.md) | 2026 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 23006 |
| 606 | [DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A FORM OF PRESERVATION AND EDUCATION OF INDONESIA'S CULTURE HISTORY](印刷与书籍/606_DESIGN OF A VISUAL BOOK OF GORONTALO CULTURAL HERITAGE AS A/README.md) | 2023 | 印刷与书籍 | cc-by-nc-sa | 13195 |
| 607 | [A fundamental study for the development of a design history education method using the KJ method](设计史论方法/607_A fundamental study for the development of a design history/README.md) | 2022 | 设计史论方法 | cc-by-nc | 8423 |
| 608 | [Urban transformations: a history of design ideas](建筑与室内/608_Urban transformations: a history of design ideas/README.md) | 2000 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 24184 |
| 609 | [Design theory: history, state of the art and advancements](设计史论方法/609_Design theory: history, state of the art and advancements/README.md) | 2013 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 24377 |
| 610 | [Introduction: Professionalization as a Focus in Interior Design History](建筑与室内/610_Introduction: Professionalization as a Focus in Interior Des/README.md) | 2008 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 17935 |
| 611 | [Design history of China's gated cities and neighbourhoods: Prototype and evolution](纺织服饰/611_Design history of China's gated cities and neighbourhoods: P/README.md) | 2009 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 8783 |
| 612 | [A New History of Temporal Typography: Towards Fluid Letterforms](纺织服饰/612_A New History of Temporal Typography: Towards Fluid Letterfo/README.md) | 2013 | 纺织服饰 | cc-by-nc-nd | 9516 |
| 613 | [Creative movement "Arts and Crafts" and its contribution to the development of design](工艺美术通论/613_Creative movement "Arts and Crafts" and its contribution to/README.md) | 2020 | 工艺美术通论 | cc-by | 14346 |
| 614 | [African Wax Print Fabric Design and Production History of Akosombo Textiles Limited in Ghana](纺织服饰/614_African Wax Print Fabric Design and Production History of Ak/README.md) | 2025 | 纺织服饰 | other-oa | 13059 |
| 615 | [Designer of the Canon: A Case Study of Swiss Graphic Design Historiography and Tastemaking](印刷与书籍/615_Designer of the Canon: A Case Study of Swiss Graphic Design/README.md) | 2014 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 18180 |
| 616 | [Book Design as Tegel Information Media and Its History in Indonesia](印刷与书籍/616_Book Design as Tegel Information Media and Its History in In/README.md) | 2023 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13799 |
| 617 | [Textile design: print of life in the history of art](纺织服饰/617_Textile design: print of life in the history of art/README.md) | 2023 | 纺织服饰 | cc-by-nc | 16541 |
| 618 | [Academic typography in the history of Russian art and enlightenment in the first half of the eighteenth century. In honour of the 300th anniversary of the russian academy of sciences](印刷与书籍/618_Academic typography in the history of Russian art and enligh/README.md) | 2024 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 20707 |
| 619 | [Coloured Lives of Plastic: A History of Colour in Plastic Furniture Design](建筑与室内/619_Coloured Lives of Plastic: A History of Colour in Plastic Fu/README.md) | 2025 | 建筑与室内 | cc-by | 14830 |
| 620 | [Design history: from service subject to discrete discipline](工艺美术通论/620_Design history: from service subject to discrete discipline/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 22808 |
| 621 | [Toward a horizontal historiography of design. Interiors as mediated sites of knowledge](建筑与室内/621_Toward a horizontal historiography of design. Interiors as m/README.md) | 2026 | 建筑与室内 | cc-by-nc-nd | 5613 |
| 622 | [HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE DESIGN IN THE PAN-EUROPEAN CONTEXT AND IN UKRAINE AT THE CURRENT STAGE OF DEVELOPMENT](建筑与室内/622_HISTORIOGRAPHY OF SCIENTIFIC RESEARCH PROBLEMS IN FURNITURE/README.md) | 2026 | 建筑与室内 | cc-by | 25259 |

**主题分布**：印刷与书籍 7、工艺美术通论 4、建筑与室内 6、纺织服饰 6、设计史论方法 2

**解析统计**：VLM 解析 25 篇；OCR 启用 25 篇；解析字符数合计 403250；章节知识元 136 个；关系链 63 条。

**校验结果**：{"count": 25, "count_ok": true, "headings_all_ok": true, "quotes_total": 54, "quotes_verified": 54, "sources_compliant": true, "relations_total": 63, "relations_dangling": 0, "blocked_count": 0}

**联读建议**：见 [联读建议_2026-12-05.md](联读建议_2026-12-05.md)。

**受阻说明**：百度网盘写入通道未配置，本批未上传；13 项在版书目（559—571）无合法开放全文，保持书目登记状态，未作全文分析。

## 2026-12-05 新增批次（第 34 批，623—647）

本批 **25 篇**，均为合法开放获取来源（OpenAlex 检出金色/绿色 OA、机构知识库），逐篇经高精度 VLM 页面 OCR 转录并按 11 节模板分析。

| 库内 ID | 文献题名 | 年份 | 主类 | 许可 | 解析字符数 |
|---|---|---|---|---|---|
| 623 | [Narrative Problems of Graphic Design History.](印刷与书籍/623_Narrative Problems of Graphic Design History./README.md) | 1994 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13444 |
| 624 | [Notes for a Graphic Design History in Brazil - the case of Para State - Survey of printing companies in Pará - 1820 and 1850](印刷与书籍/624_Notes for a Graphic Design History in Brazil - the case of P/README.md) | 2013 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 8731 |
| 625 | [The Role of Visible Language in Building and Critiquing a Canon of Graphic Design History](印刷与书籍/625_The Role of Visible Language in Building and Critiquing a Ca/README.md) | 2016 | 印刷与书籍 | other-oa | 11495 |
| 626 | [Visualizing the independent printed books: an analytical approach at the intersection of material culture and information design](印刷与书籍/626_Visualizing the independent printed books: an analytical app/README.md) | 2026 | 印刷与书籍 | cc-by | 16524 |
| 627 | [Art inheritance: Revitalizing traditional material culture motifs through innovative graphic design and artistic expression](印刷与书籍/627_Art inheritance: Revitalizing traditional material culture m/README.md) | 2024 | 印刷与书籍 | cc-by | 19011 |
| 628 | [History and Evolution of Fashion and Design in Different Regions and Periods in France](纺织服饰/628_History and Evolution of Fashion and Design in Different Reg/README.md) | 2024 | 纺织服饰 | cc-by | 14180 |
| 629 | [Embracing History and Cultural Heritage Through the Chinese Hanfu Costume Tourism](纺织服饰/629_Embracing History and Cultural Heritage Through the Chinese/README.md) | 2025 | 纺织服饰 | cc-by-nc-nd | 24112 |
| 630 | [A Formative Beauty of Chinese Foot-Binding Shoes and the Meaning of Chinese Costume History -Focused on Collection of Tianjin Huaxia Shoes Culture Museum-](纺织服饰/630_A Formative Beauty of Chinese Foot-Binding Shoes and the Mea/README.md) | 2015 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 9925 |
| 631 | [Masculinity, Fashion, and Design History](纺织服饰/631_Masculinity, Fashion, and Design History/README.md) | 2023 | 纺织服饰 | other-oa | 12382 |
| 632 | [Archaeological Textile Fragments in the Light of Costume History: the Case of Archaeological Clothing Fragments from Medieval Turku](纺织服饰/632_Archaeological Textile Fragments in the Light of Costume His/README.md) | 2026 | 纺织服饰 | cc-by-nc-nd | 8186 |
| 633 | [Stage costume and the representation of history in Britain, 1776-1834](纺织服饰/633_Stage costume and the representation of history in Britain,/README.md) | 2026 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 9795 |
| 634 | [Beyond Distinction‐Based Narratives. Interior Design's Educational History as a Knowledge Base](建筑与室内/634_Beyond Distinction‐Based Narratives. Interior Design's Educa/README.md) | 2021 | 建筑与室内 | other-oa | 20165 |
| 635 | [Interior design history and timeline](建筑与室内/635_Interior design history and timeline/README.md) | 2024 | 建筑与室内 | cc-by | 14729 |
| 636 | [The Role of Material Culture in Interior Design: A Contemporary Design Approach for Sustainable Interior Wall Finishes](建筑与室内/636_The Role of Material Culture in Interior Design: A Contempor/README.md) | 2026 | 建筑与室内 | cc-by-nc | 19037 |
| 637 | [FROM THE HISTORY OF EARLY MEDIEVAL POTTERY CRAFT](陶瓷玻璃/637_FROM THE HISTORY OF EARLY MEDIEVAL POTTERY CRAFT/README.md) | 2022 | 陶瓷玻璃 | cc-by-nc-nd | 6992 |
| 638 | [Unpacking Ceramic History in Asia and Europe: Contribution to New Reusable Packaging Design](陶瓷玻璃/638_Unpacking Ceramic History in Asia and Europe: Contribution t/README.md) | 2024 | 陶瓷玻璃 | cc-by-nc-sa | 7188 |
| 639 | [THE RICH HISTORY AND UNIQUE CHARACTERISTICS OF UZBEKISTAN'S TRADITIONAL POTTERY AND CERAMICS INDUSTRY](陶瓷玻璃/639_THE RICH HISTORY AND UNIQUE CHARACTERISTICS OF UZBEKISTAN'S/README.md) | 2023 | 陶瓷玻璃 | cc-by | 20566 |
| 640 | [Geometric Pottery from Elateia-Alonaki. The End of a Long History](陶瓷玻璃/640_Geometric Pottery from Elateia-Alonaki. The End of a Long Hi/README.md) | 2020 | 陶瓷玻璃 | cc-by-nc-nd | 9950 |
| 641 | [Analysis of the Chinese Ceramics Section in Joseph Marryat's a History of Pottery and Porcelain](陶瓷玻璃/641_Analysis of the Chinese Ceramics Section in Joseph Marryat's/README.md) | 2025 | 陶瓷玻璃 | cc-by | 16682 |
| 642 | [Depletion gilding, innovation and life-histories: the changing colours of Nahuange metalwork](金属工艺/642_Depletion gilding, innovation and life-histories: the changi/README.md) | 2017 | 金属工艺 | 未提供（开放获取位置未标注许可） | 20931 |
| 643 | [Considerations On The History Of Metalworking Crafts In Khorezm (Based On The Example Of The Ancient Period)](金属工艺/643_Considerations On The History Of Metalworking Crafts In Khor/README.md) | 2025 | 金属工艺 | 未提供（开放获取位置未标注许可） | 15797 |
| 644 | [A BRIEF ESSAY ON THE HISTORY OF RESEARCH INTO KYIV RUS NON-FERROUS METALWORKING](金属工艺/644_A BRIEF ESSAY ON THE HISTORY OF RESEARCH INTO KYIV RUS NON-F/README.md) | 2025 | 金属工艺 | cc-by-nc-nd | 28763 |
| 645 | [Is there an ethical role for the history of design? Redeeming through history the possibility of a humane world](工艺美术通论/645_Is there an ethical role for the history of design? Redeemin/README.md) | 2014 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 17655 |
| 646 | [Designing Worlds: National Design Histories in the Age of Globalization](工艺美术通论/646_Designing Worlds: National Design Histories in the Age of Gl/README.md) | 2018 | 工艺美术通论 | cc-by-nc-nd | 14366 |
| 647 | [Tangible Design Histories: Constructing Historical Knowledge through Vacuum Cleaner Product Lineage](工艺美术通论/647_Tangible Design Histories: Constructing Historical Knowledge/README.md) | 2026 | 工艺美术通论 | cc-by-nc-nd | 16594 |

**主题分布**：印刷与书籍 5、纺织服饰 6、建筑与室内 3、陶瓷玻璃 5、金属工艺 3、工艺美术通论 3

**解析统计**：VLM 解析 25 篇；OCR 启用 25 篇；解析字符数合计 377200；章节知识元 135 个；关系链 43 条。

**校验结果**：{"count": 25, "count_ok": true, "headings_all_ok": true, "quotes_total": 74, "quotes_verified": 74, "sources_compliant": true, "relations_total": 43, "relations_dangling": 0, "blocked_count": 0}

**联读建议**：见 [联读建议_2026-12-05_第二批.md](联读建议_2026-12-05_第二批.md)。

**受阻说明**：百度网盘写入通道未配置，本批未上传；13 项在版书目（559—571）无合法开放全文，保持书目登记状态，未作全文分析。

## 2026-12-06 新增批次（第 35 批，648—672）

本批 **25 篇**，均为合法开放获取来源（OpenAlex 检出的金色／绿色 OA、DOAJ 期刊、机构知识库；严禁影子图书馆）。逐篇经**高精度 VLM 逐页 OCR**（PyMuPDF 150dpi 渲染 + kinfra-office-agent 转录），按 11 节标准模板分析，并逐篇登记来源 URL、DOI／OpenAlex ID 与许可类型。

| 库内 ID | 文献题名 | 年份 | 主类 | 许可 | 解析字符数 |
|---|---|---|---|---|---|
| 648 | [Digital Approaches to Paleography and Book History: Some Challenge](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/648_Digital%20Approaches%20to%20Paleography%20and%20Book%20History%20Some%20Chal/README.md) | 2015 | 印刷与书籍 | cc-by | 18989 |
| 649 | [William Bolts and his contributory role in the history of printing](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/649_William%20Bolts%20and%20his%20contributory%20role%20in%20the%20history%20of%20pr/README.md) | 2026 | 印刷与书籍 | cc-by | 19149 |
| 650 | [Diseño, rotulación y tipografía comercial en Zaragoza (1880-1889):](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/650_Dise%C3%B1o%2C%20rotulaci%C3%B3n%20y%20tipograf%C3%ADa%20comercial%20en%20Zaragoza%20%281880-/README.md) | 2021 | 印刷与书籍 | cc-by | 33700 |
| 651 | [MUVAP (2001- 2016): museo virtual que documenta la historia de la ](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/651_MUVAP%20%282001-%202016%29%20museo%20virtual%20que%20documenta%20la%20historia%20d/README.md) | 2017 | 印刷与书籍 | cc-by | 29032 |
| 652 | [Experiencing the History of Typography Learning and Creativity at ](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/652_Experiencing%20the%20History%20of%20Typography%20Learning%20and%20Creativi/README.md) | 2025 | 印刷与书籍 | cc-by | 18708 |
| 653 | [The Application of Chinese Traditional Cultural Graphic Elements i](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/653_The%20Application%20of%20Chinese%20Traditional%20Cultural%20Graphic%20Elem/README.md) | 2023 | 印刷与书籍 | cc-by | 30926 |
| 654 | [THE ROLE OF HISTORICAL COSTUMES IN CONTEMPORARY FASHION](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/654_THE%20ROLE%20OF%20HISTORICAL%20COSTUMES%20IN%20CONTEMPORARY%20FASHION/README.md) | 2026 | 纺织服饰 | cc-by | 12306 |
| 655 | [Crafting Illusions: Fashion as a Means of Decoding Social and Cult](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/655_Crafting%20Illusions%20Fashion%20as%20a%20Means%20of%20Decoding%20Social%20and/README.md) | 2019 | 纺织服饰 | cc-by | 9729 |
| 656 | [An Overview of the Furniture Design Education and the Furniture In](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/656_An%20Overview%20of%20the%20Furniture%20Design%20Education%20and%20the%20Furnit/README.md) | 2005 | 建筑与室内 | cc-by | 28171 |
| 657 | [Recycling Agricultural Waste as a Part of Interior Design and Arch](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/657_Recycling%20Agricultural%20Waste%20as%20a%20Part%20of%20Interior%20Design%20an/README.md) | 2017 | 建筑与室内 | cc-by | 19463 |
| 658 | [Beyond networks and macro-scale analysis: unravelling micro-histor](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/658_Beyond%20networks%20and%20macro-scale%20analysis%20unravelling%20micro-h/README.md) | 2020 | 陶瓷玻璃 | cc-by-nc-nd | 35010 |
| 659 | [Ganja’s clay memory: the history and present of the art of pottery](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/659_Ganja%E2%80%99s%20clay%20memory%20the%20history%20and%20present%20of%20the%20art%20of%20po/README.md) | 2026 | 陶瓷玻璃 | 未提供（开放获取位置未标注许可） | 16370 |
| 660 | [THE HISTORY OF CERAMIC DECORATIONS APPLIED TO CULTURAL HERITAGE OB](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/660_THE%20HISTORY%20OF%20CERAMIC%20DECORATIONS%20APPLIED%20TO%20CULTURAL%20HERIT/README.md) | 2023 | 陶瓷玻璃 | cc-by | 17906 |
| 661 | [The Impact of Religion, Science, Economy and Politics on Seljuq Dy](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/661_The%20Impact%20of%20Religion%2C%20Science%2C%20Economy%20and%20Politics%20on%20Sel/README.md) | 2016 | 金属工艺 | cc-by | 26059 |
| 662 | [W.B. Yeats in the Irish arts and crafts movement](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/662_W.B.%20Yeats%20in%20the%20Irish%20arts%20and%20crafts%20movement/README.md) | 2016 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 10010 |
| 663 | [A socioeconomic essay on Mingei movement with some reference to th](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/663_A%20socioeconomic%20essay%20on%20Mingei%20movement%20with%20some%20reference/README.md) | 2010 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 30097 |
| 664 | [The Arts and Crafts Movement at St. Thomas's Anglican Church, Toro](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/664_The%20Arts%20and%20Crafts%20Movement%20at%20St.%20Thomas%27s%20Anglican%20Church/README.md) | 2026 | 工艺美术通论 | cc-by | 14235 |
| 665 | [Thinking about the Bauhaus from the Other Side: the History of the](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/665_Thinking%20about%20the%20Bauhaus%20from%20the%20Other%20Side%20the%20History%20o/README.md) | 2013 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 35661 |
| 666 | [“You will see the logic of the design of this”: From Historiograph](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/666_%E2%80%9CYou%20will%20see%20the%20logic%20of%20the%20design%20of%20this%E2%80%9D%20From%20Historio/README.md) | 2013 | 设计史论方法 | cc-by-nc-nd | 18113 |
| 667 | [A history of design education in Brazil](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/667_A%20history%20of%20design%20education%20in%20Brazil/README.md) | 2022 | 设计史论方法 | cc-by-nc-nd | 21806 |
| 668 | [Rethinking Art, Design, and Cultural History for the Indonesian De](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/668_Rethinking%20Art%2C%20Design%2C%20and%20Cultural%20History%20for%20the%20Indones/README.md) | 2019 | 工艺美术通论 | cc-by-sa | 55953 |
| 669 | [Conjunto Metodológico para Pesquisa em História do Design a partir](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/669_Conjunto%20Metodol%C3%B3gico%20para%20Pesquisa%20em%20Hist%C3%B3ria%20do%20Design%20a/README.md) | 2016 | 设计史论方法 | cc-by | 20040 |
| 670 | [Teaching Design History through Plural Narratives. A Conversation ](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/670_Teaching%20Design%20History%20through%20Plural%20Narratives.%20A%20Convers/README.md) | 2026 | 设计史论方法 | cc-by-nc-nd | 12991 |
| 671 | [‘Closer from a distance’: Auras of Factory Records in Design, Plac](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/671_%E2%80%98Closer%20from%20a%20distance%E2%80%99%20Auras%20of%20Factory%20Records%20in%20Design%2C/README.md) | 2015 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 13717 |
| 672 | [COLLECTING PLASTICS IS COLLECTING DESIGN HISTORY: Conservation Pra](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/672_COLLECTING%20PLASTICS%20IS%20COLLECTING%20DESIGN%20HISTORY%20Conservatio/README.md) | 2022 | 设计史论方法 | cc-by | 34636 |

**主题分布**：印刷与书籍 6、纺织服饰 2、建筑与室内 2、陶瓷玻璃 3、金属工艺 1、工艺美术通论 5、设计史论方法 6

**解析统计**：VLM 解析 25 篇；OCR 启用 25 篇；解析字符数合计 582,777；章节／页知识元 191 个；关系链 61 条。

**投放前检查**：{"count": 25, "count_ok": true, "headings_all_ok": true, "placeholder_free": true, "quotes_total": 73, "quotes_verified": 73, "sources_compliant": true, "relations_total": 61, "relations_dangling": 0, "all_pass": true}

**联读建议**：见 [联读建议_2026-12-06.md](联读建议_2026-12-06.md)。

**受阻说明**：
1. 百度网盘「彭昕知识库」上传**受阻**：本机 `~/.config/bdpan/config.json` 中 access_token / refresh_token 均为空，无可用凭证与写入通道；本批全部产物仅留存本地工作区与本 GitHub 仓库，未声称上传。
2. 本轮新下载**部分受阻**：GitHub 仓库经全局 git 代理不可达（改用环境变量代理后 `git fetch` 成功、仓库为最新）；开放获取站点 www.mdpi.com、zenodo.org、journals.uc.edu、www.tandfonline.com 返回 403，journals.openedition.org 直连超时，OpenAlex 部分 best_oa_location 返回 404 或 HTML 落地页。本批 6 篇为本轮新下载，其余 19 篇复用本流水线历轮从同一合规 OA 来源已下载并核验的全文（均有 OpenAlex ID／DOI／来源 URL）。
3. 4 篇无 DOI（653、656、660、671），5 篇开放获取位置未标注许可（659、662、663、665、671），均按「未提供」如实登记，未臆造许可。
4. 存量 backlog 共 256 项（有 README 但无 parse_report），其中绝大多数为早期五节稿或在版书目、无合法全文；本轮 25 篇 VLM 配额全部用于新增，未对存量条目编造分析，列入后续批次优先对象。
5. OCR 覆盖：每篇取封面／正文／末页等代表性页（≤10 页），非全页逐字转录；各篇 `parse_report.json` 已注明 OCR 页码与 PDF 总页数。

## 累计统计（截至 2026-12-06）

- 唯一库内 ID：**672**（最大 672）；`parse_report.json` 672 份
- 解析字符数累计：**1,363,227**；VLM 解析 75 篇；OCR 启用 75 篇
- 章节知识元累计：**462** 个
- 已登记关系链累计：**167** 条（第 33 批 63、第 34 批 43、本批 61；`parse_report.json` 中仅本批写入 `relation_count` 字段）
- 分类分布（带 `primary_category` 的条目）：未提供（早期条目未标注分类） 597、印刷与书籍 18、工艺美术通论 12、建筑与室内 11、纺织服饰 14、设计史论方法 8、金属工艺 4、陶瓷玻璃 8

> 注：上方「一、总览」表格为第 32 批（截至 597）历史快照，与后续批次存在编号重叠与合计口径差异；**当前累计以本节为准**。根目录早期条目与主题目录存在 280 个重复数字 ID，统计按唯一 ID 口径去重。


## 2026-12-06 增补批次（第 36 批 · 产品/工业设计方向 · ID 673—772）

> 本批在 648—672 基础上新增 **100 篇**，以产品／工业设计史为主；全部经高精度 VLM+OCR 解析、11 节分析、投放前检查后投放。

**主题分布**：工业设计与产品 64、印刷与书籍 13、工艺美术通论 6、设计史论方法 4、陶瓷玻璃 4、建筑与室内 3、金属工艺 3、纺织服饰 3

**解析统计**：VLM 解析 100 篇；OCR 启用 100 篇；解析字符数合计 1,714,863；章节／页知识元 563 个；关系链 121 条。

**投放前检查**：16/16 项通过；⑨摘录逐字命中 296/296；关系悬空 0。

| ID | 题名（原文缩写） | 年份 | 主类 | 许可 | 解析字符 |
|---|---|---|---|---|---|
| 673 | [An interdisciplinary urban furniture design model](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/673_An%20interdisciplinary%20urban%20furniture%20design%20model/README.md) | 2022 | 工业设计与产品 | 未提供 | 19341 |
| 674 | [The Influence of Scandinavian Furniture Design in th](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/674_The%20Influence%20of%20Scandinavian%20Furniture%20Design%20in%20the%20Development%20of%20Modern%20Ratt/README.md) | 2018 | 工业设计与产品 | cc-by | 19277 |
| 675 | [Factors Of Successful Wooden Furniture Design Proces](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/675_Factors%20Of%20Successful%20Wooden%20Furniture%20Design%20Process/README.md) | 2012 | 工业设计与产品 | cc-by | 24429 |
| 676 | [Reimagining Indigenous Material Culture: Exploration](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/676_Reimagining%20Indigenous%20Material%20Culture%20Exploration%20and%20Utilizing%20Bamboo%20as%20a%20Su/README.md) | 2025 | 工业设计与产品 | cc-by-nc-nd | 24810 |
| 677 | [Materiality of Mid-Century Modern Furniture in Turke](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/677_Materiality%20of%20Mid-Century%20Modern%20Furniture%20in%20Turkey/README.md) | 2021 | 工业设计与产品 | cc-by-nc | 14523 |
| 678 | [Craft Study and Product Design Interventions: Soapst](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/678_Craft%20Study%20and%20Product%20Design%20Interventions%20Soapstone%20Craft%20Cluster%20of%20Dhakotha/README.md) | 2017 | 工业设计与产品 | 未提供 | 15676 |
| 679 | [Cultural Concept in Furniture Design: Perceptions, I](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/679_Cultural%20Concept%20in%20Furniture%20Design%20Perceptions%2C%20Issues%20and%20Challenges/README.md) | 2021 | 工业设计与产品 | 未提供 | 11163 |
| 680 | [From ancient adaptations to modern innovations: A hi](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/680_From%20ancient%20adaptations%20to%20modern%20innovations%20A%20historical%20perspective%20of%20disab/README.md) | 2024 | 工业设计与产品 | cc-by-nc-nd | 31154 |
| 681 | [A CONSTRAINT-BASED FURNITURE DESIGN CRITIC](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/681_A%20CONSTRAINT-BASED%20FURNITURE%20DESIGN%20CRITIC/README.md) | 2010 | 工业设计与产品 | cc-by-nc-nd | 17997 |
| 682 | [Furniture design development trends late XX – beginn](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/682_Furniture%20design%20development%20trends%20late%20XX%20%E2%80%93%20beginning%20XXI%20century/README.md) | 2021 | 工业设计与产品 | cc-by | 27766 |
| 683 | [Learning from Turkish modern furniture design](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/683_Learning%20from%20Turkish%20modern%20furniture%20design/README.md) | 2016 | 工业设计与产品 | cc-by | 22375 |
| 684 | [Analyzing the Development History of Chinese Ceramic](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/684_Analyzing%20the%20Development%20History%20of%20Chinese%20Ceramic%20Packaging%20Containers%20and%20Th/README.md) | 2024 | 工业设计与产品 | cc-by | 17279 |
| 685 | [Interpretation of Prior Design in Furniture Design](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/685_Interpretation%20of%20Prior%20Design%20in%20Furniture%20Design/README.md) | 2023 | 工业设计与产品 | cc-by-nc-sa | 19071 |
| 686 | [Material culture as a design and functional organopr](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/686_Material%20culture%20as%20a%20design%20and%20functional%20organoprojection/README.md) | 2021 | 工业设计与产品 | cc-by-nc | 20060 |
| 687 | [THE FORMATION OF CHINESE FURNITURE ART TRADITIONS (O](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/687_THE%20FORMATION%20OF%20CHINESE%20FURNITURE%20ART%20TRADITIONS%20%28ON%20THE%20SEATING%20FURNITURE%20HIST/README.md) | 2023 | 工业设计与产品 | 未提供 | 21955 |
| 688 | [The beginnings of printing in the Ottoman capital](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/688_The%20beginnings%20of%20printing%20in%20the%20Ottoman%20capital/README.md) | 2015 | 印刷与书籍 | cc-by-nc-nd | 16712 |
| 689 | [The impact on the development of the tapped furnitur](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/689_The%20impact%20on%20the%20development%20of%20the%20tapped%20furniture%20on%20the%20design%20and%20the%20mate/README.md) | 2019 | 工业设计与产品 | cc-by | 11306 |
| 690 | [Application and Innovation of Haptics in Ceramic Bra](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/690_Application%20and%20Innovation%20of%20Haptics%20in%20Ceramic%20Brand%20Packaging%20Design/README.md) | 2023 | 工业设计与产品 | cc-by | 14950 |
| 691 | [Digital Computational Design: Towards A Material Cul](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/691_Digital%20Computational%20Design%20Towards%20A%20Material%20Culture/README.md) | 2019 | 工业设计与产品 | cc-by | 17796 |
| 692 | [A Design of Ottchil Molded Furniture with Chinese Qi](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/692_A%20Design%20of%20Ottchil%20Molded%20Furniture%20with%20Chinese%20Qing%20Dynasty%20Ceramic%20Vase/README.md) | 2019 | 工业设计与产品 | 未提供 | 11023 |
| 693 | [Design Education in Brazil: History, Critic and New ](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/693_Design%20Education%20in%20Brazil%20History%2C%20Critic%20and%20New%20Approaches%20for%20Design%20Innovat/README.md) | 2017 | 工艺美术通论 | cc-by | 9368 |
| 694 | [Beyond the Trinket: Narrative and Authenticity in Co](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/694_Beyond%20the%20Trinket%20Narrative%20and%20Authenticity%20in%20Contemporary%20Ceramic%20Cultural%20P/README.md) | 2025 | 工业设计与产品 | cc-by | 15087 |
| 695 | [Contemporary Exhibition Hall and Office Space Design](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/695_Contemporary%20Exhibition%20Hall%20and%20Office%20Space%20Design%20of%20Ming%20Style%20Furniture/README.md) | 2024 | 工业设计与产品 | 未提供 | 6889 |
| 696 | [CYPRIOT FURNITURE REFLECTION OF HERITAGE, CRAFTSMANS](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/696_CYPRIOT%20FURNITURE%20REFLECTION%20OF%20HERITAGE%2C%20CRAFTSMANSHIP%2C%20AND%20CULTURAL%20DESIGN%20THE/README.md) | 2026 | 工业设计与产品 | 未提供 | 16816 |
| 697 | [Digital Textile Manufacturing and Computational Desi](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/697_Digital%20Textile%20Manufacturing%20and%20Computational%20Design%20The%20Future%20of%20Textile%20Pro/README.md) | 2023 | 工业设计与产品 | cc-by | 22968 |
| 698 | [Explore the Practicality and Aesthetics of Furniture](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/698_Explore%20the%20Practicality%20and%20Aesthetics%20of%20Furniture/README.md) | 2024 | 工业设计与产品 | cc-by-nc | 19897 |
| 699 | [FEATURES OF MODERN FURNITURE, CONSTRUCTION AND FURNI](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/699_FEATURES%20OF%20MODERN%20FURNITURE%2C%20CONSTRUCTION%20AND%20FURNITURE%20DESIGN%20DEVELOPMENT/README.md) | 2025 | 工业设计与产品 | cc-by-sa | 9263 |
| 700 | [Kemal Beydilli, Two İbrahims: Müteferrika and His Su](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/700_Kemal%20Beydilli%2C%20Two%20%C4%B0brahims%20M%C3%BCteferrika%20and%20His%20Successor%20%E2%80%93%20Off%20The%20Founders%20of/README.md) | 2020 | 印刷与书籍 | 未提供 | 7392 |
| 701 | [History of Design: Decorative Arts and Material Cult](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/701_History%20of%20Design%20Decorative%20Arts%20and%20Material%20Culture%201400-2000%20%28Kirkham%20and%20We/README.md) | 2015 | 工业设计与产品 | cc-by-nc-sa | 4354 |
| 702 | [In Search of Identity: Rethinking Balinese Product D](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/702_In%20Search%20of%20Identity%20Rethinking%20Balinese%20Product%20Design%20through%20Cultural%20Histor/README.md) | 2026 | 工业设计与产品 | cc-by-nc-sa | 19025 |
| 703 | [Information Design: Methods, Material Culture, and C](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/703_Information%20Design%20Methods%2C%20Material%20Culture%2C%20and%20Communication/README.md) | 2026 | 工业设计与产品 | cc-by | 6434 |
| 704 | [Layers of Invisibility in Portuguese State Furniture](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/704_Layers%20of%20Invisibility%20in%20Portuguese%20State%20Furniture%20Design%2C%201940-1974/README.md) | 2015 | 工业设计与产品 | cc-by | 12977 |
| 705 | [Nicolae Ghica-Budești – A Pioneer of Furniture Desig](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/705_Nicolae%20Ghica-Bude%C8%99ti%20%E2%80%93%20A%20Pioneer%20of%20Furniture%20Design%20in%20Romania/README.md) | 2025 | 工业设计与产品 | 未提供 | 18764 |
| 706 | [Plastic Arts and Space Decoration in the Contemporar](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/706_Plastic%20Arts%20and%20Space%20Decoration%20in%20the%20Contemporary%20Paradigm%20of%20Training%20Decor/README.md) | 2026 | 工业设计与产品 | cc-by | 24427 |
| 707 | [Pride, prejudice, and working-class furniture – A hi](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/707_Pride%2C%20prejudice%2C%20and%20working-class%20furniture%20%E2%80%93%20A%20history%20of%20Gelsenkirchener%20Bar/README.md) | 2024 | 工业设计与产品 | cc-by | 17416 |
| 708 | [Research on the Similarity of Furniture Design of Ta](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/708_Research%20on%20the%20Similarity%20of%20Furniture%20Design%20of%20Table%20Furniture%20in%20the%20Later%20J/README.md) | 2020 | 工业设计与产品 | 未提供 | 11613 |
| 709 | [Seating as Material Culture: The Design of Power and](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/709_Seating%20as%20Material%20Culture%20The%20Design%20of%20Power%20and%20Production%20of%20Identity%20acros/README.md) | 2026 | 工业设计与产品 | public-domain | 14404 |
| 710 | [Su Furniture of the Ming Dynasty in the History of C](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/710_Su%20Furniture%20of%20the%20Ming%20Dynasty%20in%20the%20History%20of%20Chinese%20Furniture%20Art.%20Charac/README.md) | 2024 | 工业设计与产品 | 未提供 | 41505 |
| 711 | [The aesthetics of Mesopotamian furniture and its ref](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/711_The%20aesthetics%20of%20Mesopotamian%20furniture%20and%20its%20reflections%20in%20contemporary%20fur/README.md) | 2024 | 工业设计与产品 | cc-by | 15916 |
| 712 | [THE IMPACT OF URBAN HISTORY ON URBAN IDENTITY THROUG](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/712_THE%20IMPACT%20OF%20URBAN%20HISTORY%20ON%20URBAN%20IDENTITY%20THROUGH%20URBAN%20FURNITURE%20ELEMENTS%20T/README.md) | 2025 | 工业设计与产品 | 未提供 | 15971 |
| 713 | [Unholstered furniture in interior design](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/713_Unholstered%20furniture%20in%20interior%20design/README.md) | 2022 | 工业设计与产品 | cc-by | 5972 |
| 714 | [The Role of Material Culture in Product Design](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/714_The%20Role%20of%20Material%20Culture%20in%20Product%20Design/README.md) | 2026 | 工业设计与产品 | 未提供 | 16670 |
| 715 | [PRODUCT ENGINEERING AND PERFORMANCE TESTING IN RELAT](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/715_PRODUCT%20ENGINEERING%20AND%20PERFORMANCE%20TESTING%20IN%20RELATION%20TO%20STRENGTH%20DESIGN%20OF%20FU/README.md) | 2004 | 工业设计与产品 | 未提供 | 21463 |
| 716 | ['Laughs and Legends', or the Furniture That Glows?: ](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/716_%27Laughs%20and%20Legends%27%2C%20or%20the%20Furniture%20That%20Glows%20Television%20As%20History/README.md) | 2007 | 工业设计与产品 | 未提供 | 11013 |
| 717 | [History of children's furniture and interior.](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/717_History%20of%20children%27s%20furniture%20and%20interior/README.md) | 2019 | 工业设计与产品 | cc-by-nc-nd | 17691 |
| 718 | [Confluences between design and crafts Minas Gerais: ](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/718_Confluences%20between%20design%20and%20crafts%20Minas%20Gerais%20mapping%20and%20analysis%20of%20craft/README.md) | 2023 | 工业设计与产品 | other-oa | 8810 |
| 719 | [FURNITURE DESIGN AND INTERVAL PRODUCTION IN ART-CRAF](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/719_FURNITURE%20DESIGN%20AND%20INTERVAL%20PRODUCTION%20IN%20ART-CRAFT-INDUSTRY/README.md) | 2021 | 工业设计与产品 | 未提供 | 19670 |
| 720 | [Furniture Design Out Of Waste Paper](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/720_Furniture%20Design%20Out%20Of%20Waste%20Paper/README.md) | 2020 | 工业设计与产品 | 未提供 | 11941 |
| 721 | [Exoticism in furniture design.](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/721_Exoticism%20in%20furniture%20design/README.md) | 2018 | 工业设计与产品 | cc-by-nc-nd | 15148 |
| 722 | [FROM THE HISTORY OF SHORCHI FURNITURE FACTORY](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/722_FROM%20THE%20HISTORY%20OF%20SHORCHI%20FURNITURE%20FACTORY/README.md) | 2024 | 工业设计与产品 | cc-by-nd | 13195 |
| 723 | [FURNITURE IN THE RENAISSANCE - BULGARIAN DESIGN OR N](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/723_FURNITURE%20IN%20THE%20RENAISSANCE%20-%20BULGARIAN%20DESIGN%20OR%20NOT/README.md) | 2013 | 工业设计与产品 | cc-by-nc-nd | 12483 |
| 724 | [Print in the CAM Age: Digital Manufacture of Relief ](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/724_Print%20in%20the%20CAM%20Age%20Digital%20Manufacture%20of%20Relief%20Blocks%20for%20Printing/README.md) | 2015 | 工业设计与产品 | 未提供 | 15572 |
| 725 | [The of Utilizing Biomimicry in Furniture Design on t](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/725_The%20of%20Utilizing%20Biomimicry%20in%20Furniture%20Design%20on%20the%20Design%20Process/README.md) | 2025 | 工业设计与产品 | 未提供 | 16512 |
| 726 | [ANALYSIS OF THE ASSIGNMENTS IN THE ARCHITECTURE DESI](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/726_ANALYSIS%20OF%20THE%20ASSIGNMENTS%20IN%20THE%20ARCHITECTURE%20DESIGN%20STUDIO%20History%20of%20archite/README.md) | 2006 | 建筑与室内 | 未提供 | 14535 |
| 727 | [Charisma's Birth from the Bottom Up: Lula, ABC's Met](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/727_Charisma%27s%20Birth%20from%20the%20Bottom%20Up%20Lula%2C%20ABC%27s%20Metalworkers%E2%80%99%20Strikes%20and%20the%20So/README.md) | 2022 | 金属工艺 | cc-by | 18594 |
| 728 | [General Design Education Practice: History of Design](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/728_General%20Design%20Education%20Practice%20History%20of%20Design%20Materials/README.md) | 2019 | 设计史论方法 | cc-by | 15166 |
| 729 | [Visual Adaptation of Batik Sunda Ornaments in Sundan](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/729_Visual%20Adaptation%20of%20Batik%20Sunda%20Ornaments%20in%20Sundanese%20Cultural%20Expressions%20on/README.md) | 2025 | 纺织服饰 | cc-by | 11011 |
| 730 | [Contribution of the first academicians of the Belaru](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/730_Contribution%20of%20the%20first%20academicians%20of%20the%20Belarusian%20Academy%20of%20Sciences%20to/README.md) | 2014 | 印刷与书籍 | cc-by | 20639 |
| 731 | [Icon Design For Artifact Collection Classification A](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/731_Icon%20Design%20For%20Artifact%20Collection%20Classification%20At%20The%20Sri%20Baduga%20Museum%2C%20Ban/README.md) | 2025 | 设计史论方法 | cc-by-sa | 14590 |
| 732 | [Illuminating Letters: Typography and Literary Interp](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/732_Illuminating%20Letters%20Typography%20and%20Literary%20Interpretation.%20Eds.%20Paul%20C.%20Gutjah/README.md) | 2002 | 印刷与书籍 | cc-by-nc | 12784 |
| 733 | [Tangible Design Histories: Constructing Historical K](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/733_Tangible%20Design%20Histories%20Constructing%20Historical%20Knowledge%20through%20Vacuum%20Clean/README.md) | 2026 | 工业设计与产品 | cc-by-nc-nd | 19307 |
| 734 | [РЕЦЕНЗУВАННЯ КНИГ НА СТОРІНКАХ ЖУРНАЛУ “COSTUME” (20](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/734_%D0%A0%D0%95%D0%A6%D0%95%D0%9D%D0%97%D0%A3%D0%92%D0%90%D0%9D%D0%9D%D0%AF%20%D0%9A%D0%9D%D0%98%D0%93%20%D0%9D%D0%90%20%D0%A1%D0%A2%D0%9E%D0%A0%D0%86%D0%9D%D0%9A%D0%90%D0%A5%20%D0%96%D0%A3%D0%A0%D0%9D%D0%90%D0%9B%D0%A3%20%E2%80%9CCOSTUME%E2%80%9D%20%282017%E2%80%932020%29%20%D0%92%20%D0%9E%D0%A0%D0%93%D0%90%D0%9D%D0%86%D0%97%D0%90%D0%A6%D0%86%D0%87%20%D0%94%D0%9E%D0%A1%D0%9B%D0%86/README.md) | 2026 | 纺织服饰 | cc-by | 20397 |
| 735 | [BJHS special section: book history and the sciences ](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/735_BJHS%20special%20section%20book%20history%20and%20the%20sciences%20Introduction/README.md) | 2000 | 印刷与书籍 | 未提供 | 12956 |
| 736 | [NEW USES OF INSTAGRAM IN DESIGN HISTORY EDUCATION](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/736_NEW%20USES%20OF%20INSTAGRAM%20IN%20DESIGN%20HISTORY%20EDUCATION/README.md) | 2019 | 设计史论方法 | 未提供 | 24421 |
| 737 | [Epi-Centres of the World Wide Web: 30 years of Itali](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/737_Epi-Centres%20of%20the%20World%20Wide%20Web%2030%20years%20of%20Italian%20Web%20Interface%20Design%20Histo/README.md) | 2024 | 工艺美术通论 | 未提供 | 14266 |
| 738 | [Design History Education in the Netherlands: the His](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/738_Design%20History%20Education%20in%20the%20Netherlands%20the%20Historic%2C%20the%20Cultural%2C%20and%20the/README.md) | 2016 | 设计史论方法 | other-oa | 3995 |
| 739 | [From the History of the Study of the Early Medieval ](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/739_From%20the%20History%20of%20the%20Study%20of%20the%20Early%20Medieval%20Rural%20Areas%20and%20Pottery%20of%20U/README.md) | 2023 | 陶瓷玻璃 | cc-by | 17266 |
| 740 | [World History of Design (recensione del libro di Vic](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/740_World%20History%20of%20Design%20%28recensione%20del%20libro%20di%20Victor%20Margolin%29/README.md) | 2017 | 工艺美术通论 | cc-by-nc-sa | 10263 |
| 741 | [A Study on Zeybek Costume Collections Through Oral H](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/741_A%20Study%20on%20Zeybek%20Costume%20Collections%20Through%20Oral%20History%20And%20Visual%20Documentat/README.md) | 2025 | 纺织服饰 | cc-by | 8342 |
| 742 | [Vintage Collections Museum (VCM): A Museum of Vintag](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/742_Vintage%20Collections%20Museum%20%28VCM%29%20A%20Museum%20of%20Vintage%20Collections%20and%20Knowledge%20f/README.md) | 2026 | 工业设计与产品 | cc-by | 6309 |
| 743 | [The New Russian Book: A Graphic Cultural History, by](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/743_The%20New%20Russian%20Book%20A%20Graphic%20Cultural%20History%2C%20by%20Birgitte%20Beck%20Pristed%20What%E2%80%99s/README.md) | 2017 | 印刷与书籍 | 未提供 | 3641 |
| 744 | [Between Art and Craft: Operatic Set Design in 1930s ](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/744_Between%20Art%20and%20Craft%20Operatic%20Set%20Design%20in%201930s%20Florence/README.md) | 2025 | 工业设计与产品 | cc-by | 24307 |
| 745 | [Metallic materials for 3D printing](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/745_Metallic%20materials%20for%203D%20printing/README.md) | 2016 | 印刷与书籍 | 未提供 | 22179 |
| 746 | [The write way to spell: printing vs. typing effects ](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/746_The%20write%20way%20to%20spell%20printing%20vs.%20typing%20effects%20on%20orthographic%20learning/README.md) | 2014 | 印刷与书籍 | cc-by | 23857 |
| 747 | [3D printing of biomaterials](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/747_3D%20printing%20of%20biomaterials/README.md) | 2015 | 印刷与书籍 | 未提供 | 30518 |
| 748 | [Glass groups, glass supply and recycling in late Rom](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/748_Glass%20groups%2C%20glass%20supply%20and%20recycling%20in%20late%20Roman%20Carthage/README.md) | 2016 | 陶瓷玻璃 | cc-by | 31635 |
| 749 | [Passing Down Cultural Design Heritage Through Craft ](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/749_Passing%20Down%20Cultural%20Design%20Heritage%20Through%20Craft%20Objects%20of%20Memoir/README.md) | 2018 | 工业设计与产品 | other-oa | 14833 |
| 750 | [Ethics, Tradition and Temporality in Craft Work: The](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/750_Ethics%2C%20Tradition%20and%20Temporality%20in%20Craft%20Work%20The%20Case%20of%20Japanese%20Mingei/README.md) | 2023 | 工业设计与产品 | cc-by | 35656 |
| 751 | [A Fashion Idol in Fashion History: Elvis Presley](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/751_A%20Fashion%20Idol%20in%20Fashion%20History%20Elvis%20Presley/README.md) | 2025 | 工业设计与产品 | 未提供 | 28639 |
| 752 | [Spirals and Rosettes in Architectural Ornament](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/752_Spirals%20and%20Rosettes%20in%20Architectural%20Ornament/README.md) | 1999 | 建筑与室内 | 未提供 | 11192 |
| 753 | [TEXTILE DESIGN PATTERNS IN OTTOMAN MINIATURE ART](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/753_TEXTILE%20DESIGN%20PATTERNS%20IN%20OTTOMAN%20MINIATURE%20ART/README.md) | 2020 | 工业设计与产品 | 未提供 | 15184 |
| 754 | [Female preference for super-sized male ornaments and](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/754_Female%20preference%20for%20super-sized%20male%20ornaments%20and%20its%20implications%20for%20the%20ev/README.md) | 2022 | 工艺美术通论 | cc-by | 20882 |
| 755 | [Modularity and Hierarchy in Persian Geometric Orname](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/755_Modularity%20and%20Hierarchy%20in%20Persian%20Geometric%20Ornament/README.md) | 2016 | 工艺美术通论 | 未提供 | 15079 |
| 756 | [Political Identity and Worker Politics: Silk and Met](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/756_Political%20Identity%20and%20Worker%20Politics%20Silk%20and%20Metalworkers%20in%20Lyon%2C%20France%20190/README.md) | 2002 | 金属工艺 | 未提供 | 16731 |
| 757 | [Contribution to the design of cold bent glass](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/757_Contribution%20to%20the%20design%20of%20cold%20bent%20glass/README.md) | 2025 | 陶瓷玻璃 | cc-by | 21947 |
| 758 | [The Motif of Abundance in Turkish Culture and Its Re](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/758_The%20Motif%20of%20Abundance%20in%20Turkish%20Culture%20and%20Its%20Reflections%20in%20Decorative%20Arts/README.md) | 2026 | 工业设计与产品 | cc-by | 15093 |
| 759 | [THE THEMES OF METALWORKING IN THE SALJUQID PERIOD VI](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/759_THE%20THEMES%20OF%20METALWORKING%20IN%20THE%20SALJUQID%20PERIOD%20VIS-%C3%80VIS%20KHORASAN%20AND%20MOSUL%20SC/README.md) | 2018 | 金属工艺 | cc-by-nc | 10782 |
| 760 | [Body Text: Typography and the Corporeality of Litera](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/760_Body%20Text%20Typography%20and%20the%20Corporeality%20of%20Literature/README.md) | 2026 | 印刷与书籍 | cc-by | 16949 |
| 761 | [The Development And Future Of Hong Kong Typography](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/761_The%20Development%20And%20Future%20Of%20Hong%20Kong%20Typography/README.md) | 2016 | 印刷与书籍 | cc-by | 28960 |
| 762 | [Glass up-casting: a review on the current challenges](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/762_Glass%20up-casting%20a%20review%20on%20the%20current%20challenges%20in%20glass%20recycling%20and%20a%20nov/README.md) | 2022 | 陶瓷玻璃 | cc-by | 20125 |
| 763 | [A Case Study in Collaboration: Looking Back at the N](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/763_A%20Case%20Study%20in%20Collaboration%20Looking%20Back%20at%20the%20National%20Graphic%20Design%20Archiv/README.md) | 2004 | 印刷与书籍 | 未提供 | 8611 |
| 764 | [Moving beyond "Just Making Things": Design History i](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/764_Moving%20beyond%20Just%20Making%20Things%20Design%20History%20in%20the%20Studio%20and%20the%20Survey%20Cla/README.md) | 2013 | 工艺美术通论 | 未提供 | 8644 |
| 765 | [THE ROLE OF POSTER DESIGN IN EXPRESSING CULTURAL IND](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/765_THE%20ROLE%20OF%20POSTER%20DESIGN%20IN%20EXPRESSING%20CULTURAL%20INDICATORS%20A%20CONTEMPORARY%20INTER/README.md) | 2026 | 印刷与书籍 | 未提供 | 13506 |
| 766 | [A GENERAL OVERVIEW OF PORTRAIT WORKS ON CERAMIC SURF](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/766_A%20GENERAL%20OVERVIEW%20OF%20PORTRAIT%20WORKS%20ON%20CERAMIC%20SURFACES/README.md) | 2024 | 工业设计与产品 | cc-by-nc | 18154 |
| 767 | [Design and Development of A Personalized Experientia](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/767_Design%20and%20Development%20of%20A%20Personalized%20Experiential%20Virtual%20Reality%20System%20for/README.md) | 2025 | 工业设计与产品 | 未提供 | 26600 |
| 768 | [Designing Knowledge to Be Traversed: Analyzing Revis](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/768_Designing%20Knowledge%20to%20Be%20Traversed%20Analyzing%20Revision%20Histories%20in%20a%20Co-Designe/README.md) | 2026 | 工业设计与产品 | cc-by-nc-nd | 16777 |
| 769 | [Development and Empirical Study of a Traditional Cos](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/769_Development%20and%20Empirical%20Study%20of%20a%20Traditional%20Costume%20History%20Training%20Progra/README.md) | 2026 | 工业设计与产品 | cc-by | 22205 |
| 770 | [Normal Pythagorean Neutrosophic Set for Ethnic Costu](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/770_Normal%20Pythagorean%20Neutrosophic%20Set%20for%20Ethnic%20Costume%20Design%20Effectiveness%20as%20a/README.md) | 2025 | 工业设计与产品 | 未提供 | 13926 |
| 771 | [Vounous revisited: teaching history through a sympos](%E5%B7%A5%E4%B8%9A%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BA%A7%E5%93%81/771_Vounous%20revisited%20teaching%20history%20through%20a%20symposium%20and%20a%20ceramic%20workshop/README.md) | 2018 | 工业设计与产品 | cc-by-nc | 32734 |
| 772 | [How does teaching architectural history meld into de](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/772_How%20does%20teaching%20architectural%20history%20meld%20into%20design%20education%20A%20quick%20studi/README.md) | 2021 | 建筑与室内 | 未提供 | 25387 |

**联读建议**：见 [联读建议_2026-12-06_增补.md](联读建议_2026-12-06_增补.md)。

**受阻说明**：
1. 百度网盘「彭昕知识库」上传**受阻**：本机 `~/.config/bdpan/config.json` 的 access_token / refresh_token 为空，无凭证与写入通道；本批产物仅落地工作区与 GitHub 仓库，**未上传、不声称已上传**。
2. OpenAlex 检索遭遇 429 限流：增补检索脚本 `collect_v6.py` 部分查询返回 HTTP 429，未产出 `product_candidates_v6.json`；本批改用已积累的 `survey_pool_v6.json`（1086 篇 OA 候选）与历轮已核验的本地 OA 全文池选片，未取用任何盗版站点。
3. 部分 OA 站点直连／代理 403 或超时；下载采用本地已核验 OA 全文复用 + 直连／系统代理双通道 + 落地页 `citation_pdf_url` 抽取。
4. 100 篇 VLM+OCR 解析全部成功，0 篇受阻，未使用纯文本降级。
5. 缺失字段（DOI／许可／作者生卒）一律登记「未提供」，未臆造；OCR 为代表性页抽样（≤6 页／篇），非全页逐字，逐篇 `parse_report.json` 已注明覆盖页码与 PDF 总页数。
6. 历史遗留 280 个重复数字 ID（根目录早期条目与主题子目录同号），统计一律按「唯一 ID」口径；建议 12 月 8 日汇总前单列编号治理。


## 2026-12-07 批次（第 37 批 · 薄弱主题补齐 · ID 773—797）

> 本批新增 **25 篇**合法开放获取设计史论文献，优先补齐金属工艺、陶瓷玻璃、纺织服饰、建筑与室内、设计史论方法等薄弱环节；全部经高精度 VLM+OCR 解析与 11 节分析。

**主题分布**：金属工艺 6、陶瓷玻璃 5、纺织服饰 5、建筑与室内 4、设计史论方法 2、印刷与书籍 2、工艺美术通论 1

**解析统计**：VLM 25 篇；OCR 25 篇；解析字符 148,828；知识元 143；关系链 31。
**投放前检查**：16/16 项通过；摘录逐字命中 74/74；悬空引用 0。

| ID | 题名（原文缩写） | 年份 | 主类 | 出处/许可 | 解析字符 |
|---|---|---|---|---|---|
| 773 | [Chefs-d'oeuvre of the industrial arts : pottery an](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/773_Chefs-d%27oeuvre%20of%20the%20industrial%20arts%20pottery%20and%20porcelain%2C%20glass%2C%20enamel%2C%20meta/README.md) | 1869 | 金属工艺 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 3091 |
| 774 | [Craftsman furnishings : furniture, leathers, metal](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/774_Craftsman%20furnishings%20furniture%2C%20leathers%2C%20metal-work%2C%20fabrics%20and%20needle-work%20m/README.md) | 1905 | 金属工艺 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 1493 |
| 775 | [Examples of ornamental metal work](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/775_Examples%20of%20ornamental%20metal%20work/README.md) | 1836 | 金属工艺 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 599 |
| 776 | [Iroquois silverwork](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/776_Iroquois%20silverwork/README.md) | 1908 | 金属工艺 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 3209 |
| 777 | [Metal-work and its artistic design](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/777_Metal-work%20and%20its%20artistic%20design/README.md) | 1852 | 金属工艺 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 5870 |
| 778 | [A manual of marks on pottery and porcelain; a dict](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/778_A%20manual%20of%20marks%20on%20pottery%20and%20porcelain%3B%20a%20dictionary%20of%20easy%20reference/README.md) | 1894 | 陶瓷玻璃 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 1276 |
| 779 | [A history of costume](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/779_A%20history%20of%20costume/README.md) | 1930 | 纺织服饰 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 3385 |
| 780 | [Advanced textile design](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/780_Advanced%20textile%20design/README.md) | 1913 | 纺织服饰 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 6488 |
| 781 | [Costume design and illustration](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/781_Costume%20design%20and%20illustration/README.md) | 1918 | 纺织服饰 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 2573 |
| 782 | [Costume of prelates of the Catholic church, accord](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/782_Costume%20of%20prelates%20of%20the%20Catholic%20church%2C%20according%20to%20Roman%20etiquette/README.md) | 1909 | 纺织服饰 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 2703 |
| 783 | [Signs in time: an interpretive account of urban pl](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/783_Signs%20in%20time%20an%20interpretive%20account%20of%20urban%20planning%20and%20design%2C%20the%20people%20a/README.md) | 2004 | 建筑与室内 | https://doi.org/10.18174/121602 / other-oa | 7466 |
| 784 | [Kinetic Architecture: Concepts, History and Applic](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/784_Kinetic%20Architecture%20Concepts%2C%20History%20and%20Applications/README.md) | 2018 | 建筑与室内 | https://doi.org/10.21275/art20181560 / cc-by | 16200 |
| 785 | [Toward Postcolonial Openings: Rereading Sir Banist](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/785_Toward%20Postcolonial%20Openings%20Rereading%20Sir%20Banister%20Fletcher%27s%20History%20of%20Archit/README.md) | 1998 | 建筑与室内 | https://doi.org/10.2307/3171235 / 未提供 | 19483 |
| 786 | [Aspects of the architectural history of Kirkwall C](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/786_Aspects%20of%20the%20architectural%20history%20of%20Kirkwall%20Cathedral/README.md) | 1998 | 建筑与室内 | https://doi.org/10.9750/psas.127.855.8 / 未提供 | 11728 |
| 787 | [An Analysis of the Design Concept of Modern Urban ](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/787_An%20Analysis%20of%20the%20Design%20Concept%20of%20Modern%20Urban%20History%20Museums%20from%20the%20Contr/README.md) | 2022 | 设计史论方法 | https://doi.org/10.2991/aebmr.k.220502 / cc-by-nc | 16222 |
| 788 | [THE FURNITURE DESIGN HISTORY OF TURKEY, 1800-2000](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/788_THE%20FURNITURE%20DESIGN%20HISTORY%20OF%20TURKEY%2C%201800-2000/README.md) | 2021 | 设计史论方法 | https://doi.org/10.7456/11103100/015 / 未提供 | 1597 |
| 789 | [Art-needlework for decorative embroidery](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/789_Art-needlework%20for%20decorative%20embroidery/README.md) | 1879 | 工艺美术通论 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 3809 |
| 790 | [Metal-work; a handbook for teachers and students](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/790_Metal-work%3B%20a%20handbook%20for%20teachers%20and%20students/README.md) | 1914 | 金属工艺 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 2646 |
| 791 | [The ceramic art : a compendium of the history and ](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/791_The%20ceramic%20art%20a%20compendium%20of%20the%20history%20and%20manufacture%20of%20pottery%20and%20porce/README.md) | 1878 | 陶瓷玻璃 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 5230 |
| 792 | [The textile manufactures and the costumes of the p](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/792_The%20textile%20manufactures%20and%20the%20costumes%20of%20the%20people%20of%20India/README.md) | 1866 | 纺织服饰 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 490 |
| 793 | [Art of the book: a brief history of decorative boo](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/793_Art%20of%20the%20book%20a%20brief%20history%20of%20decorative%20book%20binding/README.md) | 2020 | 印刷与书籍 | https://doi.org/10.21659/cjad.42.v4n20 / public-domain | 12792 |
| 794 | [The History of Printing and Print Culture: Context](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/794_The%20History%20of%20Printing%20and%20Print%20Culture%20Contexts%20and%20Controversies/README.md) | 2020 | 印刷与书籍 | https://doi.org/10.1080/0047729x.2020. / 未提供 | 12559 |
| 795 | [The pottery and porcelain of the United States; an](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/795_The%20pottery%20and%20porcelain%20of%20the%20United%20States%3B%20an%20historical%20review%20of%20American/README.md) | 1893 | 陶瓷玻璃 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 3295 |
| 796 | [Pottery & porcelain, a guide to collectors; contai](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/796_Pottery%20%26%20porcelain%2C%20a%20guide%20to%20collectors%3B%20containing%20nearly%20two%20hundred%20illust/README.md) | 1912 | 陶瓷玻璃 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 425 |
| 797 | [The ceramic art of Great Britain from pre-historic](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/797_The%20ceramic%20art%20of%20Great%20Britain%20from%20pre-historic%20times%20down%20to%20the%20present%20day/README.md) | 1878 | 陶瓷玻璃 | 未提供 / Public Domain（Internet Archive 公版馆藏） | 4199 |

**联读建议**：见 [联读建议_2026-12-07.md](联读建议_2026-12-07.md)。

**受阻说明**：
1. 百度网盘「彭昕知识库」同步受阻：`~/.config/bdpan/config.json` 的 access_token / refresh_token 为空，未上传、不声称已上传。
2. OpenAlex 批量下载在取得足量合规全文后主动终止，失败明细随进程未落盘；未取得有效 PDF 的候选均未进入选片；盗版站命中 0。
3. 存量 backlog 256 项有 README 无 parse_report.json，叶子条目含 PDF 者 0；按流程三不得把既有纯文本冒充 VLM+OCR，本批不虚报补全。
4. OCR 为代表性页抽样（≤6 页／篇），逐篇 parse_report 标注页码与总页数；缺失字段写「未提供」。


## 2026-12-08 批次（第 38 批 · 薄弱主题补齐 · ID 798—822）

> 本批新增 **25 篇**设计史论核心文献，重点补齐金属工艺、陶瓷玻璃、纺织服饰、工艺美术通论与设计史论方法。全部经高精度 VLM+OCR 解析与 11 节分析，投放前检查 16/16 项通过。

**主题分布**：金属工艺 5、陶瓷玻璃 5、印刷与书籍 4、建筑与室内 3、纺织服饰 3、工艺美术通论 3、设计史论方法 2

**解析统计**：解析字符合计 204,012；知识元 142 个；关系链 29 条（悬空 0）；摘录逐字命中 75/75。

**累计口径**：唯一 ID 822，parse_report 文件 822，解析字符 3,430,930，VLM/OCR 225/225 篇。

| ID | 题名（原文缩写） | 年份 | 主类 | 许可 | 解析字符 |
|---|---|---|---|---|---|
| 798 | [A History of Printing in Colonial Maryland, 1686-1776](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/798_A%20History%20of%20Printing%20in%20Colonial%20Maryland%2C%201686-1776/README.md) | 1922 | 印刷与书籍 | public-domain | 3383 |
| 799 | [A Sketch of the History of Music-Printing, from the Fiftee](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/799_A%20Sketch%20of%20the%20History%20of%20Music-Printing%2C%20from%20the%20Fifteenth%20to%20the%20Nin/README.md) | 1877 | 印刷与书籍 | public-domain | 32878 |
| 800 | [Ad Stijnman and Elizabeth Savage, eds., Printing Colour 14](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/800_Ad%20Stijnman%20and%20Elizabeth%20Savage%2C%20eds.%2C%20Printing%20Colour%201400-1700%20Histor/README.md) | 2019 | 印刷与书籍 | cc-by | 10695 |
| 801 | [Fingerprints of British Book History: A Feminist Labor His](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/801_Fingerprints%20of%20British%20Book%20History%20A%20Feminist%20Labor%20History%20of%20EEBO/README.md) | 2024 | 印刷与书籍 | cc-by-nd | 16947 |
| 802 | [Dance Halls: Towards an Architectural and Spatial History,](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/802_Dance%20Halls%20Towards%20an%20Architectural%20and%20Spatial%20History%2Cc.%201918%E2%80%9365/README.md) | 2018 | 建筑与室内 | public-domain | 16382 |
| 803 | [Drawing and Drafting in Architecture Architectural History](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/803_Drawing%20and%20Drafting%20in%20Architecture%20Architectural%20History%20as%20a%20Part%20of/README.md) | 2017 | 建筑与室内 | cc-by | 35519 |
| 804 | [HISTORY OF GARDEN ART AND LANDSCAPE ARCHITECTURE](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/804_HISTORY%20OF%20GARDEN%20ART%20AND%20LANDSCAPE%20ARCHITECTURE/README.md) | 2023 | 建筑与室内 | cc-by | 15408 |
| 805 | [Choosing history: a study of Manfredo Tafuri's theorisatio](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/805_Choosing%20history%20a%20study%20of%20Manfredo%20Tafuri%27s%20theorisation%20of%20architectu/README.md) | 2006 | 设计史论方法 | other-oa | 7637 |
| 806 | [Teaching History of Architecture: Moving from a Knowledge ](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/806_Teaching%20History%20of%20Architecture%20Moving%20from%20a%20Knowledge%20Transfer%20to%20a%20m/README.md) | 2014 | 设计史论方法 | cc-by | 15175 |
| 807 | [The new metal worker pattern book. A treatise on the princ](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/807_The%20new%20metal%20worker%20pattern%20book.%20A%20treatise%20on%20the%20principles%20and%20prac/README.md) | 1896 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 4889 |
| 808 | [Ornamental iron : reproductions from photographs of orname](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/808_Ornamental%20iron%20reproductions%20from%20photographs%20of%20ornamental%20iron%20and%20ar/README.md) | 1894 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 606 |
| 809 | [Practical sheet and plate metal work; for the use of boile](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/809_Practical%20sheet%20and%20plate%20metal%20work%3B%20for%20the%20use%20of%20boilermakers%2C%20brazi/README.md) | 1912 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 2206 |
| 810 | [Silverwork and jewelery; a text-book for students and work](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/810_Silverwork%20and%20jewelery%3B%20a%20text-book%20for%20students%20and%20workers%20in%20metal%2C/README.md) | 1903 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 2078 |
| 811 | [Oriental silverwork, Malay and Chinese, with over 250 orig](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/811_Oriental%20silverwork%2C%20Malay%20and%20Chinese%2C%20with%20over%20250%20original%20illustrat/README.md) | 1910 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 1114 |
| 812 | [Nineteenth-century English ceramic art](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/812_Nineteenth-century%20English%20ceramic%20art/README.md) | 1912 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 2371 |
| 813 | [Ceramic literature: an analytical index to the works publi](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/813_Ceramic%20literature%20an%20analytical%20index%20to%20the%20works%20published%20in%20all%20lan/README.md) | 1910 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 7547 |
| 814 | [Leadless decorative tiles, faience, and mosaic, comprising](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/814_Leadless%20decorative%20tiles%2C%20faience%2C%20and%20mosaic%2C%20comprising%20notes%20and%20exc/README.md) | 1904 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 5619 |
| 815 | [Marks and monograms on European and Oriental pottery and p](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/815_Marks%20and%20monograms%20on%20European%20and%20Oriental%20pottery%20and%20porcelain%20with/README.md) | 1891 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 3416 |
| 816 | [The clay resources and the ceramic industry of California](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/816_The%20clay%20resources%20and%20the%20ceramic%20industry%20of%20California/README.md) | 1928 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 3269 |
| 817 | [Textile design and colour; elementary weaves and figured f](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/817_Textile%20design%20and%20colour%3B%20elementary%20weaves%20and%20figured%20fabrics/README.md) | 1921 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 4492 |
| 818 | [The draper's dictionary : a manual of textile fabrics : th](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/818_The%20draper%27s%20dictionary%20a%20manual%20of%20textile%20fabrics%20their%20history%20and%20ap/README.md) | 1882 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 6712 |
| 819 | [Le costume historique. Cinq cents planches, trois cents en](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/819_Le%20costume%20historique.%20Cinq%20cents%20planches%2C%20trois%20cents%20en%20couleurs%2C%20or/README.md) | 1888 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 460 |
| 820 | [Ornament, two thousand decorative motifs in colour, formin](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/820_Ornament%2C%20two%20thousand%20decorative%20motifs%20in%20colour%2C%20forming%20a%20survey%20of/README.md) | 1924 | 工艺美术通论 | Public Domain（Internet Archive 公版馆藏） | 430 |
| 821 | [Traditional methods of pattern designing; an introduction ](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/821_Traditional%20methods%20of%20pattern%20designing%3B%20an%20introduction%20to%20the%20study%20o/README.md) | 1910 | 工艺美术通论 | Public Domain（Internet Archive 公版馆藏） | 1635 |
| 822 | [Theory and practice of design, and advanced text-book on d](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/822_Theory%20and%20practice%20of%20design%2C%20and%20advanced%20text-book%20on%20decorative%20art/README.md) | 1894 | 工艺美术通论 | Public Domain（Internet Archive 公版馆藏） | 3144 |

**联读建议**：见 [联读建议_2026-12-08.md](联读建议_2026-12-08.md)。

**受阻说明**：
1. 百度网盘「彭昕知识库」同步受阻：`~/.config/bdpan/config.json` 的 `auth.access_token` / `auth.refresh_token` 为空（`pending_authorization` 为真但未生效），无写入通道；未上传、不声称已上传。
2. 存量未整理条目：255 项有 README 但无 parse_report，且叶子条目均无 PDF；按红线不得把既有纯文本降级标为 VLM+OCR，本批补全 0 篇，已列入优先补全清单。
3. OCR 为代表性页抽样（≤6 页/篇），非全页逐字；解析字符数不代表全文逐字总量。
4. 缺失字段（DOI、许可、作者生卒）一律登记「未提供」；历史遗留 280 个重复数字 ID，统计按唯一 ID 口径。


## 2026-12-08 批次（第 39 批 · 薄弱主题继续补齐 · ID 823—847）

> 本批新增 **25 篇**设计史论核心文献，重点补齐金属工艺、陶瓷玻璃、纺织服饰与工艺美术通论。全部经高精度 VLM+OCR 解析与 11 节分析，投放前检查 16/16 项通过。

**主题分布**：工艺美术通论 6、建筑与室内 5、金属工艺 4、陶瓷玻璃 4、纺织服饰 3、印刷与书籍 3

**解析统计**：解析字符合计 262,829；知识元 168 个；关系链 39 条（悬空 0）；摘录逐字命中 75/75。

**累计口径**：唯一 ID 847，parse_report 文件 847，解析字符 3,693,759，VLM/OCR 250/250 篇。

| ID | 题名（原文缩写） | 年份 | 主类 | 许可 | 解析字符 |
|---|---|---|---|---|---|
| 823 | [Hammered Metal Work](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/823_Hammered%20Metal%20Work/README.md) | 1884 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 11446 |
| 824 | [Art Metal Work with inexpensive Equipment](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/824_Art%20Metal%20Work%20with%20inexpensive%20Equipment/README.md) | 1914 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 3037 |
| 825 | [Technical art series of illustrations of Indian metal work](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/825_Technical%20art%20series%20of%20illustrations%20of%20Indian%20metal%20work%20for%20the%20use%20o/README.md) | 1900 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 1803 |
| 826 | [Illustrations of Metal Work in Brass and Copper, mostly So](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/826_Illustrations%20of%20Metal%20Work%20in%20Brass%20and%20Copper%2C%20mostly%20South%20Indian/README.md) | 1913 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 6516 |
| 827 | [A collector's sale. Old Chinese porcelain; single color Ch](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/827_A%20collector%27s%20sale.%20Old%20Chinese%20porcelain%3B%20single%20color%20Chinese%20porcelai/README.md) | 1918 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 4107 |
| 828 | [History of ancient pottery, Greek, Etruscan, and Roman](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/828_History%20of%20ancient%20pottery%2C%20Greek%2C%20Etruscan%2C%20and%20Roman/README.md) | 1905 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 6508 |
| 829 | [The ABC of collecting old English pottery [microform]](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/829_The%20ABC%20of%20collecting%20old%20English%20pottery%20%5Bmicroform%5D/README.md) | 1919 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 1696 |
| 830 | [Illustrated catalogue of...Chinese porcelains : jades, roc](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/830_Illustrated%20catalogue%20of...Chinese%20porcelains%20jades%2C%20rock%20crystal%2C%20Sung/README.md) | 1910 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 12198 |
| 831 | [Come vestivano gli uomini del "Decameron": saggio di stori](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/831_Come%20vestivano%20gli%20uomini%20del%20Decameron%20saggio%20di%20storia%20del%20costume/README.md) | 1898 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 12505 |
| 832 | [Histoire du costume antique d'après des études sur le modè](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/832_Histoire%20du%20costume%20antique%20d%27apr%C3%A8s%20des%20%C3%A9tudes%20sur%20le%20mod%C3%A8le%20vivant/README.md) | 1922 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 2933 |
| 833 | [From the history of Polish printing : a series of articles](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/833_From%20the%20history%20of%20Polish%20printing%20a%20series%20of%20articles%20from%20Biuletyn%20P/README.md) | 2020 | 印刷与书籍 | other-oa | 21019 |
| 834 | [Princely libraries, the readings of common man and the ent](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/834_Princely%20libraries%2C%20the%20readings%20of%20common%20man%20and%20the%20entry%20of%20the%20book/README.md) | 2013 | 印刷与书籍 | other-oa | 12360 |
| 835 | [History Writ Large: Big-character Posters, Red Logorrhoea ](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/835_History%20Writ%20Large%20Big-character%20Posters%2C%20Red%20Logorrhoea%20and%20the%20Art%20of/README.md) | 2012 | 印刷与书籍 | cc-by | 14229 |
| 836 | [A Second History of Architecture](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/836_A%20Second%20History%20of%20Architecture/README.md) | 2026 | 建筑与室内 | cc-by-nc-nd | 10304 |
| 837 | [Mamluk Art and Architectural History: A Review Article](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/837_Mamluk%20Art%20and%20Architectural%20History%20A%20Review%20Article/README.md) | 1999 | 建筑与室内 | cc-by | 19514 |
| 838 | [Research on Art Nouveau Architecture in Riga in the Twenti](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/838_Research%20on%20Art%20Nouveau%20Architecture%20in%20Riga%20in%20the%20Twentieth%20and%20Twenty/README.md) | 2026 | 建筑与室内 | cc-by | 12919 |
| 839 | [Stereotomy and the Mediterranean: Notes Toward an Architec](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/839_Stereotomy%20and%20the%20Mediterranean%20Notes%20Toward%20an%20Architectural%20History/README.md) | 2017 | 建筑与室内 | cc-by | 14403 |
| 840 | [The Courtyard Inside and Out: a Brief History of an Archit](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/840_The%20Courtyard%20Inside%20and%20Out%20a%20Brief%20History%20of%20an%20Architectural%20Ambigui/README.md) | 2014 | 建筑与室内 | cc-by-nc-sa | 30372 |
| 841 | [Bibliography of the arts and crafts movement in America](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/841_Bibliography%20of%20the%20arts%20and%20crafts%20movement%20in%20America/README.md) | 1904 | 工艺美术通论 | public-domain | 5563 |
| 842 | [The Arts and Crafts Movement in Indianapolis](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/842_The%20Arts%20and%20Crafts%20Movement%20in%20Indianapolis/README.md) | 1899 | 工艺美术通论 | public-domain | 9761 |
| 843 | [The Arts and Crafts movement: exchanges between Greece and](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/843_The%20Arts%20and%20Crafts%20movement%20exchanges%20between%20Greece%20and%20Britain%20%281876-/README.md) | 2010 | 工艺美术通论 | public-domain | 7906 |
| 844 | [Studies in the decorative art of Japan](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/844_Studies%20in%20the%20decorative%20art%20of%20Japan/README.md) | 1910 | 工艺美术通论 | Public Domain（Internet Archive 公版馆藏） | 2356 |
| 845 | [Teaching the Craft History of Uzbekistan through Digitised](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/845_Teaching%20the%20Craft%20History%20of%20Uzbekistan%20through%20Digitised%20Photographs%20o/README.md) | 2026 | 工艺美术通论 | cc-by | 11888 |
| 846 | [Arts and Crafts of Building in al-Maghrib al-Aqṣā and al-A](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/846_Arts%20and%20Crafts%20of%20Building%20in%20al-Maghrib%20al-Aq%E1%B9%A3%C4%81%20and%20al-Andalus%20Fragmen/README.md) | 2025 | 工艺美术通论 | cc-by | 20785 |
| 847 | [Technology of textile design. Being a practical treatise o](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/847_Technology%20of%20textile%20design.%20Being%20a%20practical%20treatise%20on%20the%20construc/README.md) | 1889 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 6701 |

**联读建议**：见 [联读建议_2026-12-08_第39批.md](联读建议_2026-12-08_第39批.md)。

**受阻说明**：
1. 百度网盘「彭昕知识库」上传：`~/.config/bdpan/config.json` 的 `auth.access_token` / `auth.refresh_token` 为空，无写入通道；未上传、不声称已上传。
2. 存量条目：全库 849 项 README 未齐备 11 节标准模板（其中 629 项含 PDF），本批未把这些既有多以纯文本解析的条目冒充 VLM+OCR；已列优先补全清单。
3. OCR 为代表性页抽样（≤6 页/篇），非全页逐字；解析字符数不代表全文逐字总量。
4. 缺失字段（DOI、许可、作者生卒）一律登记「未提供」；历史遗留 280 个重复数字 ID，统计按唯一 ID 口径。


## 2026-12-12 批次（第 40 批 · 薄弱主题继续补齐 · ID 848—872）

> 本批新增 **25 篇**设计史论核心文献，重点补齐金属工艺、陶瓷玻璃、纺织服饰与工艺美术通论。全部经高精度 VLM+OCR 解析与 11 节分析，投放前检查 16/16 项通过。

**主题分布**：陶瓷玻璃 5、设计史论方法 4、金属工艺 4、纺织服饰 4、工艺美术通论 4、建筑与室内 3、印刷与书籍 1

**解析统计**：解析字符合计 252,382；知识元 173 个；关系链 33 条（悬空 0）；摘录逐字命中 73/73。

**累计口径**：唯一 ID 872，parse_report 文件 872，解析字符 3,946,141，VLM/OCR 275/275 篇。

| ID | 题名（原文缩写） | 年份 | 主类 | 许可 | 解析字符 |
|---|---|---|---|---|---|
| 848 | [Architectural history from eye-level: Nikolaus Pevsner's ‘](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/848_Architectural%20history%20from%20eye-level%20Nikolaus%20Pevsner%27s%20%E2%80%98Treasure%20Hunts%E2%80%99/README.md) | 2014 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 13694 |
| 849 | [The Canon and the Void: Gender, Race, and Architectural Hi](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/849_The%20Canon%20and%20the%20Void%20Gender%2C%20Race%2C%20and%20Architectural%20History%20Texts/README.md) | 2006 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 36272 |
| 850 | [Why Architectural History Struggles to Integrate with the ](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/850_Why%20Architectural%20History%20Struggles%20to%20Integrate%20with%20the%20Design%20Studio/README.md) | 2026 | 设计史论方法 | cc-by | 30425 |
| 851 | [Questioning an “Icon Of Change”: The Nuruosmaniye Complex ](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/851_Questioning%20an%20%E2%80%9CIcon%20Of%20Change%E2%80%9D%20The%20Nuruosmaniye%20Complex%20and%20the%20Writing/README.md) | 2011 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 18892 |
| 852 | [The Geometry Of Sheet Metal Work](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/852_The%20Geometry%20Of%20Sheet%20Metal%20Work/README.md) | 1946 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 2346 |
| 853 | [Ornamental iron : reproductions from photographs of orname](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/853_Ornamental%20iron%20reproductions%20from%20photographs%20of%20ornamental%20iron%20and%20ar/README.md) | 1894 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 2170 |
| 854 | [Silverwork and jewelry : a text-book for students and work](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/854_Silverwork%20and%20jewelry%20a%20text-book%20for%20students%20and%20workers%20in%20metal/README.md) | 1912 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 2369 |
| 855 | [The Copeland Collection: Chinese and Japanese Ceramic Figu](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/855_The%20Copeland%20Collection%20Chinese%20and%20Japanese%20Ceramic%20Figures/README.md) | 1991 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 6240 |
| 856 | [Handbook of marks on pottery [and] porcelain](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/856_Handbook%20of%20marks%20on%20pottery%20%5Band%5D%20porcelain/README.md) | 1919 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 12206 |
| 857 | [Marks and monograms on European and oriental pottery and p](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/857_Marks%20and%20monograms%20on%20European%20and%20oriental%20pottery%20and%20porcelain%2C%20with/README.md) | 1908 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 5705 |
| 858 | [Ancient Indian Costume By Roshen Alkazi National Book Trus](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/858_Ancient%20Indian%20Costume%20By%20Roshen%20Alkazi%20National%20Book%20Trust%20India/README.md) | 未提供 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 4475 |
| 859 | [Journal of fabrics and textile industries](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/859_Journal%20of%20fabrics%20and%20textile%20industries/README.md) | 1882 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 2284 |
| 860 | [Historic ornament : treatise on decorative art and archite](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/860_Historic%20ornament%20treatise%20on%20decorative%20art%20and%20architectural%20ornament/README.md) | 1909 | 工艺美术通论 | Public Domain（Internet Archive 公版馆藏） | 12512 |
| 861 | [Journal of decorative art](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/861_Journal%20of%20decorative%20art/README.md) | 1881 | 工艺美术通论 | Public Domain（Internet Archive 公版馆藏） | 5507 |
| 862 | [The bureaucratization of creativity, the British Arts and ](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/862_The%20bureaucratization%20of%20creativity%2C%20the%20British%20Arts%20and%20Crafts%20Movemen/README.md) | 1997 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 9177 |
| 863 | [Elizabeth Cumming, Hand, Heart and Soul, The Arts and Craf](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/863_Elizabeth%20Cumming%2C%20Hand%2C%20Heart%20and%20Soul%2C%20The%20Arts%20and%20Crafts%20Movement%20in/README.md) | 2009 | 工艺美术通论 | cc-by | 3807 |
| 864 | [An Architectural History of US Community Hospitals](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/864_An%20Architectural%20History%20of%20US%20Community%20Hospitals/README.md) | 2019 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 15188 |
| 865 | [History of Mosque Architecture in Lahore](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/865_History%20of%20Mosque%20Architecture%20in%20Lahore/README.md) | 2014 | 建筑与室内 | cc-by | 13247 |
| 866 | [Reading Stones: Architecture As Social History in Ancient ](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/866_Reading%20Stones%20Architecture%20As%20Social%20History%20in%20Ancient%20India/README.md) | 2026 | 建筑与室内 | cc-by | 18009 |
| 867 | [FRANKFORT AND THE HISTORY OF EARLY PRINTING](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/867_FRANKFORT%20AND%20THE%20HISTORY%20OF%20EARLY%20PRINTING/README.md) | 1921 | 印刷与书籍 | public-domain | 9710 |
| 868 | [Hand-Wrought Metal Work in Wrought Iron, Hammered Copper, ](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/868_Hand-Wrought%20Metal%20Work%20in%20Wrought%20Iron%2C%20Hammered%20Copper%2C%20and%20Brass/README.md) | 1905 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 2287 |
| 869 | [History of ancient pottery](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/869_History%20of%20ancient%20pottery/README.md) | 1858 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 6010 |
| 870 | [Collections towards a history of pottery and porcelain, in](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/870_Collections%20towards%20a%20history%20of%20pottery%20and%20porcelain%2C%20in%20the%2015th%2C%2016t/README.md) | 1850 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 5670 |
| 871 | [Histoire du costume en France depuis les temps plus recule](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/871_Histoire%20du%20costume%20en%20France%20depuis%20les%20temps%20plus%20recule%CC%81s%20jusqu%27%20a%CC%80%20l/README.md) | 1877 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 11232 |
| 872 | [Il costume antico e moderno, o, storia del governo, della ](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/872_Il%20costume%20antico%20e%20moderno%2C%20o%2C%20storia%20del%20governo%2C%20della%20milizia%2C%20della/README.md) | 1826 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 2948 |

**联读建议**：见 [联读建议_2026-12-12_第40批.md](联读建议_2026-12-12_第40批.md)。

**受阻说明**：
1. 百度网盘「彭昕知识库」上传：`~/.config/bdpan/config.json` 的 `auth.access_token` / `auth.refresh_token` 为空，无写入通道；未上传、不声称已上传。
2. 存量条目：全库 0 项 README 未齐备 11 节标准模板（其中 0 项含 PDF），本批未把这些既有多以纯文本解析的条目冒充 VLM+OCR；已列优先补全清单。
3. OCR 为代表性页抽样（≤6 页/篇），非全页逐字；解析字符数不代表全文逐字总量。
4. 缺失字段（DOI、许可、作者生卒）一律登记「未提供」；历史遗留 280 个重复数字 ID，统计按唯一 ID 口径。


## 2026-12-14 批次（第 41 批 · 薄弱主题继续补齐 · ID 873—897）

> 本批新增 **25 篇**设计史论核心文献，重点补齐金属工艺、陶瓷玻璃、纺织服饰与工艺美术通论。全部经高精度 VLM+OCR 解析与 11 节分析，投放前检查 16/16 项通过。

**主题分布**：印刷与书籍 9、工艺美术通论 4、纺织服饰 4、设计史论方法 3、陶瓷玻璃 2、建筑与室内 2、金属工艺 1

**解析统计**：解析字符合计 287,189；知识元 132 个；关系链 36 条（悬空 0）；摘录逐字命中 75/75。

**累计口径**：唯一 ID 897，parse_report 文件 897，解析字符 4,233,330，VLM/OCR 300/300 篇。

| ID | 题名（原文缩写） | 年份 | 主类 | 许可 | 解析字符 |
|---|---|---|---|---|---|
| 873 | [Arts And Crafts Movement (Inglaterra, 1861)](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/873_Arts%20And%20Crafts%20Movement%20%28Inglaterra%2C%201861%29/README.md) | 2022 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 7072 |
| 874 | [Comfortable, Honest and Unpretentious: A Cultural History ](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/874_Comfortable%2C%20Honest%20and%20Unpretentious%20A%20Cultural%20History%20of%20Canadian%20Art/README.md) | 2020 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 7896 |
| 875 | [Lektionen der Vergangenheit - Das Arts and Crafts Movement](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/875_Lektionen%20der%20Vergangenheit%20-%20Das%20Arts%20and%20Crafts%20Movement%20x%20Nachhaltigk/README.md) | 2022 | 工艺美术通论 | 未提供（开放获取位置未标注许可） | 6207 |
| 876 | [Young Poland: The Polish Arts and Crafts Movement, 1890–19](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/876_Young%20Poland%20The%20Polish%20Arts%20and%20Crafts%20Movement%2C%201890%E2%80%931918%20edited%20by%20Ju/README.md) | 2021 | 工艺美术通论 | cc-by-nc | 16561 |
| 877 | [New research on the cultural history of the useful plant L](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/877_New%20research%20on%20the%20cultural%20history%20of%20the%20useful%20plant%20Linum%20usitatiss/README.md) | 2011 | 纺织服饰 | 未提供（开放获取位置未标注许可） | 6399 |
| 878 | [Testing for Divergent Transmission Histories among Cultura](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/878_Testing%20for%20Divergent%20Transmission%20Histories%20among%20Cultural%20Characters%20A/README.md) | 2011 | 纺织服饰 | cc-by | 29411 |
| 879 | [The Indian Cotton Textile Industry: Its Past Present And F](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/879_The%20Indian%20Cotton%20Textile%20Industry%20Its%20Past%20Present%20And%20Future/README.md) | 1930 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 4500 |
| 880 | [Textile Soaps And Oils](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/880_Textile%20Soaps%20And%20Oils/README.md) | 1904 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 9485 |
| 881 | [The Colonial Andes: Tapestries and Silverwork, 1530-1830](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/881_The%20Colonial%20Andes%20Tapestries%20and%20Silverwork%2C%201530-1830/README.md) | 2004 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 14714 |
| 882 | [Hand-BOOK OF Marks And MonograMs ON POTTERY & PORCELAIN](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/882_Hand-BOOK%20OF%20Marks%20And%20MonograMs%20ON%20POTTERY%20%26%20PORCELAIN/README.md) | 1901 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 2669 |
| 883 | [Handbook of marks on pottery & porcelain](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/883_Handbook%20of%20marks%20on%20pottery%20%26%20porcelain/README.md) | 1909 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 10447 |
| 884 | [Deconstruction and Graphic Design: History Meets Theory](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/884_Deconstruction%20and%20Graphic%20Design%20History%20Meets%20Theory/README.md) | 2025 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 11342 |
| 885 | [Building the Women in Book History Bibliography, or Digita](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/885_Building%20the%20Women%20in%20Book%20History%20Bibliography%2C%20or%20Digital%20Enumerative/README.md) | 2019 | 设计史论方法 | cc-by-nd | 17443 |
| 886 | [Winckelmann, Greek masterpieces, and architectural sculptu](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/886_Winckelmann%2C%20Greek%20masterpieces%2C%20and%20architectural%20sculpture.%20Prolegomen/README.md) | 2017 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 8514 |
| 887 | [On native ground : from the history of printing to the his](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/887_On%20native%20ground%20from%20the%20history%20of%20printing%20to%20the%20history%20of%20the%20book/README.md) | 1984 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 11207 |
| 888 | [Record of Bibliograpy and Library Literature Printers' Mar](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/888_Record%20of%20Bibliograpy%20and%20Library%20Literature%20Printers%27%20Marks%20a%20Chapter%20i/README.md) | 1894 | 印刷与书籍 | public-domain | 7339 |
| 889 | [Technology and Canadian Printing: A History from Lead Type](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/889_Technology%20and%20Canadian%20Printing%20A%20History%20from%20Lead%20Type%20to%20Lasers%2C%20by/README.md) | 1996 | 印刷与书籍 | cc-by | 13031 |
| 890 | [The Cambridge Press, 1638-1692: A History of the First Pri](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/890_The%20Cambridge%20Press%2C%201638-1692%20A%20History%20of%20the%20First%20Printing%20Press%20Est/README.md) | 1906 | 印刷与书籍 | public-domain | 5824 |
| 891 | [The Kelmscott/Goudy Printing Press: Printing History as a ](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/891_The%20Kelmscott%20Goudy%20Printing%20Press%20Printing%20History%20as%20a%20Living%20History/README.md) | 2016 | 印刷与书籍 | cc-by-nc | 3666 |
| 892 | [Evolution of planographic method of printing in the histor](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/892_Evolution%20of%20planographic%20method%20of%20printing%20in%20the%20history%20of%20graphic%20a/README.md) | 2024 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 11536 |
| 893 | [History of posters: Possible readings of the poster of the](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/893_History%20of%20posters%20Possible%20readings%20of%20the%20poster%20of%20the%20FIFA%20World%20Cup/README.md) | 2024 | 印刷与书籍 | cc-by-nc | 15674 |
| 894 | [The History of Early Printing in New Mexico, with a Biblio](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/894_The%20History%20of%20Early%20Printing%20in%20New%20Mexico%2C%20with%20a%20Bibliography%20of%20the/README.md) | 1929 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 3909 |
| 895 | [Who are our “Freuds”? A review of images in the history bo](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/895_Who%20are%20our%20%E2%80%9CFreuds%E2%80%9D%20A%20review%20of%20images%20in%20the%20history%20books%20of%20graphic/README.md) | 2014 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 14577 |
| 896 | [STUDY ON RALPH ADAMS CRAM'S VIEW OF JAPANESE ARCHITECTURE ](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/896_STUDY%20ON%20RALPH%20ADAMS%20CRAM%27S%20VIEW%20OF%20JAPANESE%20ARCHITECTURE%20AND%20THE%20RECEPT/README.md) | 2013 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 23956 |
| 897 | [Chinese Garden Research in the 21st Century International ](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/897_Chinese%20Garden%20Research%20in%20the%2021st%20Century%20International%20Academia%20%E2%80%94A%20Di/README.md) | 2021 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 23810 |

**联读建议**：见 [联读建议_2026-12-14_第41批.md](联读建议_2026-12-14_第41批.md)。

**受阻说明**：
1. 百度网盘「彭昕知识库」上传：`~/.config/bdpan/config.json` 的 `auth.access_token` / `auth.refresh_token` 为空，无写入通道；未上传、不声称已上传。
2. 存量条目：全库 0 项 README 未齐备 11 节标准模板（其中 0 项含 PDF），本批未把这些既有多以纯文本解析的条目冒充 VLM+OCR；已列优先补全清单。
3. OCR 为代表性页抽样（≤6 页/篇），非全页逐字；解析字符数不代表全文逐字总量。
4. 缺失字段（DOI、许可、作者生卒）一律登记「未提供」；历史遗留 280 个重复数字 ID，统计按唯一 ID 口径。


## 2026-12-22 批次（第 42 批 · 薄弱主题与公版工艺原著 · ID 898—922）

> 本批新增 **25 篇**设计史论核心文献，重点补齐设计史论方法、金属工艺、陶瓷玻璃、纺织服饰与工艺美术通论，并继续建设印刷与书籍、建筑与室内。全部经高精度 VLM+OCR 解析与 11 节分析，投放前检查 16/16 项通过。

**主题分布**：印刷与书籍 8、建筑与室内 7、设计史论方法 4、陶瓷玻璃 2、金属工艺 2、工艺美术通论 1、纺织服饰 1

**解析统计**：解析字符合计 350,379；知识元 134 个；关系链 31 条（悬空 0）；摘录逐字命中 75/75。

**累计口径**：唯一 ID 922，parse_report 文件 922，解析字符 4,583,709，VLM/OCR 325/325 篇。

| ID | 题名（原文缩写） | 年份 | 主类 | 许可 | 解析字符 |
|---|---|---|---|---|---|
| 898 | [Review: Young Poland: The Polish Arts and Crafts Movement ](%E5%B7%A5%E8%89%BA%E7%BE%8E%E6%9C%AF%E9%80%9A%E8%AE%BA/898_Review%20Young%20Poland%20The%20Polish%20Arts%20and%20Crafts%20Movement%201890-1918%2C%20J.%20Gr/README.md) | 2021 | 工艺美术通论 | cc-by | 5296 |
| 899 | [A Bibliography of Printing with Notes and Illustrations, b](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/899_A%20Bibliography%20of%20Printing%20with%20Notes%20and%20Illustrations%2C%20by%20Edward%20Charl/README.md) | 2002 | 设计史论方法 | cc-by | 7626 |
| 900 | [The History of Printing from its Beginnings to 1930: The S](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/900_The%20History%20of%20Printing%20from%20its%20Beginnings%20to%201930%20The%20Subject%20Catalogu/README.md) | 1981 | 设计史论方法 | cc-by | 18033 |
| 901 | [Epistemic levels of cultural history and its Application i](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/901_Epistemic%20levels%20of%20cultural%20history%20and%20its%20Application%20in%20architectura/README.md) | 2026 | 设计史论方法 | cc-by-nc | 15631 |
| 902 | [Writing Buddhist Histories from Landscape and Architecture](%E8%AE%BE%E8%AE%A1%E5%8F%B2%E8%AE%BA%E6%96%B9%E6%B3%95/902_Writing%20Buddhist%20Histories%20from%20Landscape%20and%20Architecture%20Sukhothai%20and/README.md) | 2007 | 设计史论方法 | 未提供（开放获取位置未标注许可） | 18789 |
| 903 | [A History of Book Clubs](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/903_A%20History%20of%20Book%20Clubs/README.md) | 2022 | 印刷与书籍 | cc-by-nc-nd | 16078 |
| 904 | [Borrowers and Innovators in the History of Printing Sacrob](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/904_Borrowers%20and%20Innovators%20in%20the%20History%20of%20Printing%20Sacrobosco%20The%20Case/README.md) | 2020 | 印刷与书籍 | cc-by | 19421 |
| 905 | [Frenchness in the history of the book : from the history o](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/905_Frenchness%20in%20the%20history%20of%20the%20book%20from%20the%20history%20of%20publishing%20to/README.md) | 1988 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 11657 |
| 906 | [History of printing in the academic field and the future](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/906_History%20of%20printing%20in%20the%20academic%20field%20and%20the%20future/README.md) | 2013 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 4057 |
| 907 | [Neighbours on Paper: A Contribution to the History of Mult](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/907_Neighbours%20on%20Paper%20A%20Contribution%20to%20the%20History%20of%20Multiscript%20Printin/README.md) | 2019 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 24633 |
| 908 | [The appearance of the book: towards a history of the readi](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/908_The%20appearance%20of%20the%20book%20towards%20a%20history%20of%20the%20reading%20lives%20and%20wo/README.md) | 2018 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 13189 |
| 909 | [The Leonardo da Vinci Society’s “Exhibition of Posters and](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/909_The%20Leonardo%20da%20Vinci%20Society%E2%80%99s%20%E2%80%9CExhibition%20of%20Posters%20and%20Placards%E2%80%9D%20%2819/README.md) | 2024 | 印刷与书籍 | 未提供（开放获取位置未标注许可） | 19911 |
| 910 | [WATSON'S ‘HISTORY OF PRINTING.’](%E5%8D%B0%E5%88%B7%E4%B8%8E%E4%B9%A6%E7%B1%8D/910_WATSON%27S%20%E2%80%98HISTORY%20OF%20PRINTING.%E2%80%99/README.md) | 1910 | 印刷与书籍 | public-domain | 9080 |
| 911 | [CONCEPT, HISTORY AND STYLE DESIGN INTERIOR](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/911_CONCEPT%2C%20HISTORY%20AND%20STYLE%20DESIGN%20INTERIOR/README.md) | 2018 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 13180 |
| 912 | [Enhancement of Critical and Analytical Thinking in the Con](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/912_Enhancement%20of%20Critical%20and%20Analytical%20Thinking%20in%20the%20Context%20of%20Interi/README.md) | 2010 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 40256 |
| 913 | [HISTORY AND DEVELOPMENT OF INTERIOR DESIGN](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/913_HISTORY%20AND%20DEVELOPMENT%20OF%20INTERIOR%20DESIGN/README.md) | 2025 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 4806 |
| 914 | [History and Theory of Design in Traditional Temple Archite](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/914_History%20and%20Theory%20of%20Design%20in%20Traditional%20Temple%20Architecture%20of%20India/README.md) | 2024 | 建筑与室内 | cc-by-sa | 14290 |
| 915 | [History of formation and activity of decorative and intima](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/915_History%20of%20formation%20and%20activity%20of%20decorative%20and%20intimate%20landscape%20w/README.md) | 2021 | 建筑与室内 | 未提供（开放获取位置未标注许可） | 26843 |
| 916 | [Space, History and Power: Architectural History of Addis A](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/916_Space%2C%20History%20and%20Power%20Architectural%20History%20of%20Addis%20Ababa%20in%20the%20Sec/README.md) | 2026 | 建筑与室内 | cc-by | 24907 |
| 917 | [XX. Remarks on the architectural History of Westminster Ha](%E5%BB%BA%E7%AD%91%E4%B8%8E%E5%AE%A4%E5%86%85/917_XX.%20Remarks%20on%20the%20architectural%20History%20of%20Westminster%20Hall%20in%20a%20Letter/README.md) | 1836 | 建筑与室内 | public-domain | 10401 |
| 918 | [Architectural pottery; bricks, tiles, pipes, enamelled ter](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/918_Architectural%20pottery%3B%20bricks%2C%20tiles%2C%20pipes%2C%20enamelled%20terra-cottas%2C%20ord/README.md) | 1900 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 7186 |
| 919 | [Japanese porcelain](%E9%99%B6%E7%93%B7%E7%8E%BB%E7%92%83/919_Japanese%20porcelain/README.md) | 1909 | 陶瓷玻璃 | Public Domain（Internet Archive 公版馆藏） | 2123 |
| 920 | [Textiles for commercial, industrial, and domestic arts sch](%E7%BA%BA%E7%BB%87%E6%9C%8D%E9%A5%B0/920_Textiles%20for%20commercial%2C%20industrial%2C%20and%20domestic%20arts%20schools%20%3B%20also%20ad/README.md) | 1914 | 纺织服饰 | Public Domain（Internet Archive 公版馆藏） | 9516 |
| 921 | [Sheet-metal work; a manual of practical self-instruction i](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/921_Sheet-metal%20work%3B%20a%20manual%20of%20practical%20self-instruction%20in%20the%20art%20of%20p/README.md) | 1917 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 7029 |
| 922 | [Practical sheet metal work and demonstrated patterns; a co](%E9%87%91%E5%B1%9E%E5%B7%A5%E8%89%BA/922_Practical%20sheet%20metal%20work%20and%20demonstrated%20patterns%3B%20a%20comprehensive%20tr/README.md) | 1910 | 金属工艺 | Public Domain（Internet Archive 公版馆藏） | 6441 |

**联读建议**：见 [联读建议_2026-12-22_第42批.md](联读建议_2026-12-22_第42批.md)。

**受阻说明**：
1. 百度网盘「彭昕知识库」上传：`~/.config/bdpan/config.json` 的 `auth.access_token` / `auth.refresh_token` 为空，处于待授权状态，无写入通道；未上传、不声称已上传。
2. 存量条目：全库 0 项缺 parse_report；另有根目录 280 条 born-digital 纯文本 parse_report 的 vlm_flag=false，按红线不得改标为 VLM+OCR，已列优先补全清单。
3. OCR 为代表性页抽样（≤6 页/篇），非全页逐字；解析字符数不代表全文逐字总量。
4. 缺失字段（DOI、许可、作者生卒）一律登记「未提供」；历史遗留 280 个重复数字 ID，统计按唯一 ID 口径。
