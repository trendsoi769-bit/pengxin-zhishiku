# 文献分析报告：伊斯特莱克《家居品味建言》（Hints on Household Taste）

## 一、文献信息

- **题名**：Hints on Household Taste in Furniture, Upholstery, and Other Details（《关于家具、软装及其他细节的家居品味建言》）
- **作者**：Charles Locke Eastlake（1836—1906），英国建筑师、皇家不列颠建筑师学会会员、后来的国家美术馆馆长
- **版本**：London: Longmans, Green & Co.，1868 年初版；本库为 1877 年英文版（附 Charles C. Perkins 美国版注释）
- **影响**：畅销十余版，被译介至美国，直接催生美国"Eastlake Style"（虽然作者本人反对以其名命名一种风格）
- **来源**：Internet Archive 公有领域扫描本 `hintsonhousehold1877east`（396 页），附官方 OCR 全文

## 二、文章结构

1. **第一章 街道建筑**（Street Architecture）：从外立面批评城市住宅的虚假装饰。
2. **第二章 门厅**（The Entrance Hall）：第一印象与过渡空间。
3. **第三章 餐厅**、**第五章 书房**、**第六章 客厅**（Drawing-Room）、**第七章 卧室**：按房间功能逐章讨论。
4. **第四章 地面与墙面**（The Floor and the Wall）：材料、工艺与清洁维护。
5. **第八至十二章 器物层面**：陶器（Crockery）、玻璃器（Table Glass）、服装与首饰、金银器与刀具。
6. 全书配大量作者自绘的"正误对比图"（good/bad examples），是一种**图证式的设计批评**。

## 三、内容概要

本书是一部写给中产家庭的"品味手册"，实质是 Arts and Crafts 运动前夜的设计批评。Eastlake 的攻击对象是维多利亚时代的两类病症：**"以假乱真"（sham）**——仿大理石纸、仿雕花模压件、贴皮木料；以及**"为装饰而装饰"**——把历史样式无差别堆叠。他提出以"诚实建造"（honest construction）为原则：家具应显露其结构（榫卯、框架、支撑逻辑），材料应呈现其本来质感，装饰应集中在结构与交接处而非平均铺满。在形式上他偏爱直线与平面（rectilinear），反对过度曲线与车木雕饰；在色彩上主张低饱和度与材料本色。全书按居室动线逐间展开，把抽象原则落到门厅柜、餐椅、壁纸、陶器纹样等具体物件上，使设计批评成为大众可读的消费指南——这也是它能畅销并跨越大西洋的原因。

## 四、核心重点

- **"Sham"批判**：以假材料、假工艺冒充真材实料，是对使用者与工匠的双重欺骗，也是品味败坏的根源。
- **结构可见性**：家具的价值在于"看得见怎么造"，榫卯与外露框架比贴面雕花更高级。
- **装饰的节制**：装饰应集中于结构节点（角、边、交接），空白是构图的一部分。
- **直线美学**：以方形、直线、浅浮雕取代维多利亚的曲线堆叠，预示现代主义的形式纪律。
- **设计批评的大众化**：以"正误对照图＋房间导览"的写法，把专业判断转译为可操作的家庭建议。

## 五、知识点清单

- **关键概念**：honest construction、sham decoration、rectilinear principle、household taste、Eastlake style
- **关键人物**：Charles L. Eastlake、Charles C. Perkins（美国版注释者）、与 William Morris / Philip Webb 的形式主张同源
- **器物类型**：门厅柜、餐椅、壁纸、地砖、陶器、玻璃器、银器、首饰
- **可迁移方法**：用"正误对照"做设计评审；按"动线—房间—器物"三级组织设计说明；以"结构是否可见、材料是否真实"作为方案自检项。
- **与毕业设计的关系**：为"材料真实性"与"结构表达"提供历史合法性；也可借鉴其"图证批评"的版式来做设计说明书的对比页。

## 九、MinerU 高精度解析（VLM + OCR）

2026-11-08 已用 MinerU API 对原扫描 PDF 做高精度版面解析（`language_model=ch`、`enable_table=true`、`is_ocr=true`，强制 VLM 版面理解 + OCR），全书按 200 页拆为 2 个分片，全部 `done` 后合并入库：

- 全文：`mineru_full.md`（约 41 万字节）
- 图版：`mineru_images/p1–p2/`（141 张，已压缩至最长边 1200 px / JPEG q70）
- 说明：本书的“正误对比图”（good/bad examples）均在 `mineru_images/` 中以原始页序保存，可与正文对读。
