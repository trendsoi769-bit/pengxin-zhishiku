## ①文献信息
- **题名（原文）**：The new metal worker pattern book. A treatise on the principles and practice of pattern cutting as applied to sheet metal work
- **题名（中译，工作译名）**：未提供
- **作者**：Kittredge, George Watson, 1856-, Kittredge, Anson O（生卒：未提供）
- **年代**：1896
- **来源与可核验出处**：Internet Archive 公版馆藏；DOI：未提供；OpenAlex：未提供；获取 URL：https://archive.org/details/newmetalworkerpa00kittrich；PDF 直链：https://archive.org/download/newmetalworkerpa00kittrich/newmetalworkerpa00kittrich.pdf
- **许可类型**：Public Domain（Internet Archive 公版馆藏）
- **一手/二手性质**：一手（公版原著）
- **纳入边界说明**：设计史论核心范畴（金属工艺手册/图录/原著）；Internet Archive 公版馆藏，非泛视觉文化、纯美术鉴赏与盗版来源。
- **主题分类**：主类 金属工艺；次类 印刷与书籍
- **解析方式**：高精度 VLM (kinfra-office-agent) 150dpi 抽样逐页 OCR 转录；OCR 覆盖 6/446 页；VLM 标记：是；OCR 启用标记：是；解析字符数：4889
- **OCR 页码范围**：page-0001.png, page-0002.png, page-0149.png, page-0298.png, page-0445.png, page-0446.png（PDF 总页数 446）
- **知识元著录粒度**：章节 / 卷 / 篇；统一著录题名中英、作者生卒、年代、来源、解析方式（见各知识元文件头）。
- **题名—正文核验**：Internet Archive 馆藏编号 newmetalworkerpa00kittrich；公版；2007-03-16T09:47:30Z

## ②一句话定位
1896年出版的金属钣金展开技术专著，通过精确几何作图法解决管道三通与弯头等复杂钣金件的结构设计与样板绘制问题。

## ③文本结构
文本遵循工程技术手册的日常编排逻辑，分为理论讲解、几何图解与习题分析三部分。首先通过文字描述构件的几何参数与空间关系，随后配以线框图展示投影与展开过程，最后给出关键尺寸标注与作图步骤总结，强调读图与实操的结合。

## ④主要内容与论证链
本卷核心围绕“复杂钣金件的展开（Development of Sheet Metal）”展开。首先以“分叉管道（Bifurcated Pipe）”为例，论证通过正交投影确定相贯线（Miter lines）的关键步骤：先画出构件的立体立体图，再通过轴线投影找到相贯点，最后沿相贯线展开平面样板。接着分析“锥形管三节弯头（Three-Piece Elbow in a Tapering Pipe）”，通过_boxes-by-box_绘制法展示如何分段处理角度变化，利用比例关系和相似三角形原理展开锥面。论证逻辑严密：立体认知 → 投影作图 → 数据测量 → 平面展开。

## ⑤核心观点
1. **精确相贯是基础**：所有复杂钣金构件的展开必须先准确绘制相贯线（Miter lines），这是保证接口严密的核心。
2. **投影法的普适性**：无论管径是否相等、是否分叉，均适用正投影与辅助视图法求解空间交线。
3. **几何作图的严谨性**：强调通过角平分线、平行线等基础几何操作确定轴线与展开轮廓，确保工程精度。

## ⑥知识点清单
1. **分叉管道相贯线确定**：章节：Problem 45，页码：137。
2. **锥形管三节弯头展开**：章节：未提供，页码：286。
3. **相贯线（Miter lines）的绘制原则**：章节：未提供，页码：137。
4. **偏心异径管放样**：章节：未提供，页码：286。

## ⑦方法
1. **正投影法**：通过多视图投影准确表达空间管件的相对位置与单方面尺寸。
2. **平行线展开法**：适用于柱面与部分锥面，通过等分母线并在展开图上量取宽度得出曲线。
3. **放射线展开法**：针对圆管锥度变化部位，利用锥顶汇交原理辐射展开曲面。
4. **三角形近似法**：将复杂曲面细分为微小三角形平面，通过实长连线确定展开边界。

## ⑧对设计实践启示
1. **现代三维建模的价值**：虽推广几何作图逻辑，但面对复杂曲面（如异形三通），现代CAD参数化建模可大幅降低作图错误率。
2. **工艺依据保留**：该书的标准化符号与标注体系仍具参考价值，应继续用于钣金工艺表的制作。
3. **手工技能不可替代性**：在缺乏高精度设备的小批量制作或原型验证中，手绘展开图提供了快速的物理验证路径。

## ⑨原文摘录
- > The effect of such a change upon any of     were transposed.
  —— 逐字引自 VLM+OCR 文本 page-0149.png
- > The Patterns for a Bifurcated Pipe, the Two Arms Being the Same Diameter as the Main Pipe, and Leaving It at the Same Angle.
  —— 逐字引自 VLM+OCR 文本 page-0149.png
- > 325 is shown an elevation of a bifurcated    of the miter lines will at once be determined.
  —— 逐字引自 VLM+OCR 文本 page-0149.png

## ⑩与库内文献的关系
- **807 → 822**（提出阐释）：分析稿⑩节建立的主题关系，指向库内有效 ID 822；依据见该节题名说明。

## ⑪局限与延伸
**局限**：作为19世纪末著作，未涵盖铝合金等现代材料特性及数控切割技术。
**延伸**：可结合现代《钣金展开技术》进行比较研究，分析从手工放样到CAM自动生成的技术演进路径。
