## ①文献信息
- **题名（原文）**：A CONSTRAINT-BASED FURNITURE DESIGN CRITIC
- **题名（中译，工作译名）**：基于约束的家具设计评判机
- **作者**：Yeonjoo Oh, Mark D. Gross, Suguru Ishizaki, Ellen Yi–Luen（生卒：未提供）
- **年代**：2010
- **来源与可核验出处**：Research and Practice in Technology Enhanced Learning；DOI：https://doi.org/10.58459/rptel.2010.597-122；OpenAlex：https://openalex.org/W2118804455；获取 URL：https://doi.org/10.58459/rptel.2010.597-122；PDF 直链：https://rptel.apsce.net/index.php/RPTEL/article/download/2010-05006/267
- **许可类型**：cc-by-nc-nd
- **一手/二手性质**：二手（研究文献）
- **纳入边界说明**：设计史论核心范畴（以产品/工业设计史为主）；开放获取研究文献，非泛视觉文化、纯美术鉴赏与盗版来源。
- **主题分类**：主类 工业设计与产品；次类 未提供
- **解析方式**：高精度 VLM (高精度 VLM (kinfra-office-agent) 150dpi 抽样逐页 OCR 转录；OCR 覆盖 6/26 页)；VLM 标记：是；OCR 启用标记：是；解析字符数：17997
- **OCR 页码范围**：page-0001.png, page-0002.png, page-0009.png, page-0018.png, page-0025.png, page-0026.png（PDF 总页数 26）
- **知识元著录粒度**：章节 / 卷 / 篇；统一著录题名中英、作者生卒、年代、来源、解析方式（见各知识元文件头）。
- **题名—正文核验**：OpenAlex https://openalex.org/W2118804455；DOI https://doi.org/10.58459/rptel.2010.597-122；Research and Practice in Technology Enhanced Learning

## ②一句话定位
本文介绍了一个用于家具设计的计算机化评判系统，旨在通过编程模型解释如何在选择评判方法时考虑评判条件。

## ③文本结构
文章首先通过介绍背景与研究范围，阐述设计评图在教育中的重要性及现有研究的不足。接着，文本定义了评判的两个维度：（1）传递类型（解释、引入/提醒、示例、示范、评估）；（2）交流模式（书面评论、图形标注、图像）。随后，详细描述了家具设计评判机（Furniture Design Critic）的系统架构、组件及其工作原理。通过一个具体的选择机制实例，展示了教学模块如何推理并选择评判方法。最后，文章总结并列出参考文献。

## ④主要内容与论证链
作者指出设计工作室中的评图是教学的核心，但多数依赖教师直觉，缺乏系统性。为此，作者开发了“家具设计评判机”，将其作为研究工具来构建评判模型。系统通过诊断学生方案、利用学生模型、先前表现及接收过的批评，来选择特定的传递类型和交流模式进行反馈。论证链包括：定义研究范围和目标；拆解评判的维度；展示系统组件（如构造界面、解析器、约束、评判规则等）；通过具体例子（如评分机制）说明系统如何运作。

## ⑤核心观点
设计的自动评判可以通过计算模型实现，且评判方法的选择应基于学生的知识水平、 Strengths/Weaknesses 及与系统的交互历史。家具设计作为研究领域，因其结构性和空间性设计问题，适合用于开发和测试设计评判的计算框架。

## ⑥知识点清单
- **设计评判的重要性**：被认为是设计教学和学习的必要组成部分（章节：未提供）
- **评判的两个维度**：传递类型（interpretation, introduction/reminder, example, demonstration, evaluation）和交流模式（written comments, graphical annotations, images）（章节：未提供）
- **学生知识水平对评判选择的影响**：初学者需要更多的示范和图形标注（章节：未提供）
- **约束遵循教学法**：通过比较假设的产品设计与设计规范来识别错误（章节：未提供）
- **知识表示**：将设计表示为形状、特征和约束（章节：5.1 节）
- **评判机制**：基于用户模型、交互历史和批评能力进行推理（章节：未提供）

## ⑦方法
开发了一个基于约束的家具设计评判机系统。通过MCL (Macintosh Common Lisp)和OpenGL编写，集成生产规则系统Lisa，利用设计规范和存储的约束推理评判。系统包含构造界面、解析器、模式匹配器、设计约束、评判规则、用户模型、教学模块和评判呈现者等组件。通过处理草图、生成3D模型、识别设计并对比约束来发现评判机会。

## ⑧对设计实践启示
该系统可作为设计教育研究工具，帮助制定和评估不同的设计评判策略。对于设计教育者而言，可以将系统输出的置信度 rankings 用来诊断学生的设计缺陷，并据此提供更精准的教学反馈。在工业设计中，此类系统可辅助设计师在早期阶段发现结构性或空间性问题。

## ⑨原文摘录
- > Georgia Institute of Technology, 828 W Peachtree St.
  —— 逐字引自 VLM+OCR 文本 page-0001.png
- > This paper reports on the Furniture Design Critic.
  —— 逐字引自 VLM+OCR 文本 page-0001.png
- > We propose a computational model of design critiquing using the program, which as a research tool helps us explain how to select critiquing methods in the consideration of critiquing conditions.
  —— 逐字引自 VLM+OCR 文本 page-0001.png

## ⑩与库内文献的关系
- **681 → 673**（互补对立）：与主类「工业设计与产品」的库内有效 ID 673 构成同主题互补关系（依题名主题归类，非悬空引用）。

## ⑪局限与延伸
该研究侧重于建立模型框架而非验证其教学有效性，原始研究并未包含针对学习者的实证效果评估。未来工作需结合定性与定量方法进行实验设计评估。研究限制了具体领域，强调方法而非特定设计结果。
