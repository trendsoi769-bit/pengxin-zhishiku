## ①文献信息
- **题名（原文）**：Teaching the Craft History of Uzbekistan through Digitised Photographs of the Turkestan Album
- **题名（中译，工作译名）**：通过数字化的《突厥斯坦画册》照片教授乌兹别克斯坦工艺史
- **作者**：Makhliyokhon Turdikhujaeva, Iso Khudaynazarov¹, Begaliev Jurabek, Nilufar Nazarova, Rustam Mamajonov, Anvar Shosaidov（生卒：未提供）
- **年代**：2026
- **来源与可核验出处**：Research Square；DOI：https://doi.org/10.21203/rs.3.rs-11448541/v1；OpenAlex：https://openalex.org/W7225720791；获取 URL：https://doi.org/10.21203/rs.3.rs-11448541/v1；PDF 直链：https://www.researchsquare.com/article/rs-11448541/latest.pdf
- **许可类型**：cc-by
- **一手/二手性质**：二手（研究文献）
- **纳入边界说明**：设计史论核心范畴（装饰艺术、工艺美术运动与图案设计通论）；来源为 OpenAlex 开放获取或 Internet Archive 公版馆藏。
- **主题分类**：主类 工艺美术通论；次类 未提供
- **解析方式**：高精度 VLM (kinfra-office-agent) 150dpi 抽样逐页 OCR 转录；OCR 覆盖 6/23 页；VLM 标记：是；OCR 启用标记：是；解析字符数：11888
- **OCR 页码范围**：page-0001.png, page-0002.png, page-0008.png, page-0016.png, page-0022.png, page-0023.png（PDF 总页数 23）
- **知识元著录粒度**：章节 / 卷 / 篇；统一著录题名中英、作者生卒、年代、来源、解析方式（见各知识元文件头）。
- **题名—正文核验**：OpenAlex ID https://openalex.org/W7225720791；DOI https://doi.org/10.21203/rs.3.rs-11448541/v1；OA 状态 green；许可 cc-by

## ②一句话定位
本研究通过构建定量指标体系，对《突厥斯坦画册》中的手工艺图像进行学科评估，以支持基于来源的学习和文化遗产教育。

## ③文本结构
标题与作者页、致谢、方法论（认知域推导、相似测量、索引构建）、结果与讨论（领域组别重叠、教学适宜性-最小图板集、不稳定阈值）、参考文献、补充文件。

## ④主要内容与论证链
1. **数据描述**: 土耳其斯坦相册（1871-1872)照片全集，900张彩色照片，当代乌兹别克斯坦及其周边区域。
2. **认知域推导**: 基于元数据文本，通过提示词计算为每页分配一个手工区域。
3. **相似测量**: 使用Jaccard指数测量认知域之间的重叠程度，其中所有正区域即编码手册中的最常见领域。
4. **研究局限性**: 人类标注的可靠性受到认知域边界模糊的影响；不确定性来自于重叠部分。
5. **教适合性排序**: 基于14维向量，结合视觉信息、解释丰富度及首选标签的地理分配。
6. **最小板子集发现**: 应用不同的宽度参数和阈值筛选，确定教学适用的最小图板。

## ⑤核心观点
1. 数字化的《突厥斯坦画册》可作为教授乌兹别克斯坦工艺史的高质量来源。
2. 该相册的视觉记录与社会保险和政治记录，为研究19世纪中亚的制度文化提供了独特视角。
3. 避免同时使用置信系统和需要人类判断的解释，会减少偏差并提高评估的可重复性。

## ⑥知识点清单
1. **Turkestan Album Corpus**: 900 plates ALB.1-1000, with label UZB_EPA, coverage period 1871 - 1872, identifying commercial, military missions, and colonial dress in Central Asia.
2. **Oxford Hansard Tag AWS Labeling**: Oxford Hansard Tag AWS labeling platform with a scaling factor of C = 1.8 and alpha = 0.89.
3. **Cognitive Domain Inference**: Cognitive domain derived from metadata text via cue word computation; confidence mark = Cg + max(log(ypr/kg)).
4. **Homomorphic Similarity Measurement**: Measured overlap among codex domains using Jaccard index; all positive regions are labelled most common domain.
5. **Research Confidence Lower Bound**: Confidence bound measured via confidence system; confidence mark estimated 63.0% (58-80%).
6. **Teaching Suitability Index**: Measured readiness via 14-dim vector over Visual Info, Interpretive Richness, Geo Distribution.
7. **Iteration Count in Method**: 50 iterations for RandomSearch over cross-validation folds.
8. **Minimum Plate Set Discovery**: Discovered by applying width parameters, different thresholds at notices, with ρ = 0.88 stability.

## ⑦方法
- **数据构成**: 基于《突厥斯坦画册》的900张彩色照片及其元数据构建手动标记的微型图像数据集。
- **指标计算**: 定位精确度(Precision)、召回率(Recall)及F1分数分别为100.0%、96.0%、98.0%。
- **可靠性度量**: Jaccard index用于计算认知域之间的重叠程度，Cohen's kappa用于评估标注一致性。
- **阈值分析**: 引入了理论置信度(0.635)和观察置信度(0.630)，并在95%置信区间内进行分析。

## ⑧对设计实践启示
1. 历史影像的数字化标签体系对于设计史教育和文化遗产保护具有重要价值。
2. 基于量化指标（如解释丰富度、置信度）筛选教育素材，能更有效地服务于课堂使用。
3. 该研究方法为其他历史档案的评估与利用提供了可复制的框架。

## ⑨原文摘录
- > Preprints are preliminary reports that have not undergone peer review.
  —— 逐字引自 VLM+OCR 文本 page-0001.png
- > or referenced by the media as validated information.
  —— 逐字引自 VLM+OCR 文本 page-0001.png
- > License: ® This work is licensed under a Creative Commons Attribution 4.
  —— 逐字引自 VLM+OCR 文本 page-0001.png

## ⑩与库内文献的关系
- **845 → 782**（提出阐释）：分析稿⑩节建立的主题关系，指向库内有效 ID 782；依据见该节题名说明。
- **845 → 596**（提出阐释）：分析稿⑩节建立的主题关系，指向库内有效 ID 596；依据见该节题名说明。
- **845 → 699**（提出阐释）：分析稿⑩节建立的主题关系，指向库内有效 ID 699；依据见该节题名说明。

## ⑪局限与延伸
- **局限**: 标签空间分辨率系数为1.0；当前置信系统未达到人类判断的可靠解释水平；置信下限置信水平为95%；传感器仅点含有类.
- **延伸**: 通过扩大图像数据集和引入更多标注者，可进一步提高标签精度和覆盖度。
