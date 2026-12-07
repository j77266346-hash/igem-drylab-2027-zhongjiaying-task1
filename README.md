# 3PTB 重对接与结构可视化

我使用 AutoDock Vina 将苯甲脒（BEN）重对接至牛胰蛋白酶的 S1 口袋。排名第一的预测姿势得分为 **−6.203 kcal/mol**，与晶体姿势之间的重原子 RMSD 为 **0.372 Å**。

## 结果图

![3PTB 全景和口袋放大](figures/figure_1_overview.png)

**图 1.** 青色苯甲脒位于牛胰蛋白酶的 S1 口袋，蓝灰色表示距晶体配体 4.0 Å 内的口袋残基。

![晶体与 Vina 第一名姿势叠合](figures/figure_2_overlay.png)

**图 2.** 晶体姿势（青色）与 Vina 第一名姿势（橙色）在同一受体坐标系内叠合，重原子 RMSD 为 0.372 Å。

![晶体 BEN 与周围残基的氢键](figures/figure_3_contacts.png)

**图 3.** 晶体 BEN 与 Asp189、Ser190 和 Gly219 形成四条直接氢键，右侧列出各氢键两端重原子间的实测距离。

## 复现步骤

使用 Windows、Open Babel 3.2.1、AutoDock Vina 1.2.7、开源 PyMOL 3.2.0a 和 Inkscape 1.4.4。输入结构来自 [RCSB PDB 3PTB](https://www.rcsb.org/structure/3PTB)。

### 1. 拆分晶体结构

在 PyMOL 切换到仓库的 docking 目录。以下命令分别导出实验配体和去除水与钙离子后的蛋白质。

```text
load 3PTB.pdb, crystal
save BEN_crystal.pdb, crystal and resn BEN
remove crystal and resn HOH
remove crystal and elem Ca
save receptor.pdb, crystal and polymer.protein
```

### 2. 转换格式并重对接

在已激活 Open Babel 环境的命令提示符中进入 docking 目录。下面最后一行假定 Vina 已加入 PATH，也可用下载的 Windows 可执行文件完整路径替换 vina。

```bat
obabel receptor.pdb -O receptor.pdbqt -h --partialcharge gasteiger -xr
obabel BEN_crystal.pdb -O BEN.pdbqt -p 7.4 --partialcharge gasteiger -xn
vina --config vina_config.txt
```

搜索框是边长 24 Å 的立方体，中心为晶体配体 9 个重原子坐标的几何平均值（−1.759, 14.461, 16.916 Å）。配置记录搜索参数 exhaustiveness = 8 和种子 2027。输出文件是 BEN_docked.pdbqt。

### 3. 比较第一名与实验姿势

```bat
obabel BEN_docked.pdbqt -O BEN_mode1.pdb -f 1 -l 1 -d
obrms BEN_crystal.pdb BEN_mode1.pdb
```

obrms 输出约 0.371738 Å。用受体坐标系中的原始坐标计算，考虑配体原子对称性。Vina 表格中的 RMSD 以预测第一名作为参照。

### 4. 渲染并排版

从 PyMOL 命令栏切换到仓库的 docking 目录，逐行运行渲染脚本。

```text
@../pymol/figure_1_overview.pml
@../pymol/figure_2_overlay.pml
@../pymol/figure_3_contacts.pml
@../pymol/plate_insets.pml
```

前三个脚本输出主体图，最后一个输出排版用的全景视图、口袋放大图和单独姿势视图。在 Inkscape 打开 inkscape 目录中的 SVG，里面已嵌入 PyMOL 渲染图，并包含标题、图例、注释与图注。按页面范围导出为 2800 × 1800 像素 PNG。

## 题目问答

### 1. 重对接实际上在验证什么？

重对接用来检验，在已知结合口袋的大致位置时，本次对接流程能否复现实验中观察到的配体姿势。我先保留 3PTB 中苯甲脒（BEN）的实验坐标作为参照，再让 AutoDock Vina 在指定的搜索框内重新预测它的结合姿势。我将排名第一的预测姿势与实验姿势进行比较，用 RMSD 衡量对应原子的位置偏差。RMSD 越小，说明本次预测在 3PTB 这个体系上越接近实验姿势。

### 2. RMSD 是多少？是否成功？

0.372 Å，低于 2 Å 阈值，因此本次重对接成功复现了实验姿势。

### 3. 哪一步最费时间？最后如何解决？

最费时间的是绘图与排版阶段。初次使用 PyMOL 评估版导出的图带有水印，之后用开源版重新执行同一套渲染脚本。最后在 Inkscape 加入口袋定位引线、姿势图例和氢键距离表，并逐张检查文字和分子结构的位置。
