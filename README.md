# 教学改革项目支撑材料 LaTeX 模板

一套开箱即用的 **本科教学改革研究项目《支撑材料》** 排版模板（XeLaTeX + `ctexart`）。
核心样式全部封装在文档类 **`support-material.cls`** 中，项目信息集中在 **`metadata.tex`**，
换项目只需修改一个文件，即可自动生成封面、罗马数字目录、分部标题页、条目页与封底。

> 仓库内所有人物、单位、邮箱、证书与数据均为**脱敏示例内容**，仅用于演示版式，请替换为你的真实材料。

## 效果预览

| 封面 | 目录 | 分部标题页 |
| :---: | :---: | :---: |
| ![封面](docs/preview-cover.png) | ![目录](docs/preview-toc.png) | ![分部标题页](docs/preview-part.png) |

| 材料条目页 | 表格类条目 | 封底 |
| :---: | :---: | :---: |
| ![材料条目页](docs/preview-item.png) | ![表格类条目](docs/preview-table.png) | ![封底](docs/preview-back.png) |

编译示例见 [`example.pdf`](example.pdf)（40 页演示版）。

## 功能特点

- **封面**：亮蓝 → 白自然渐变背景、校徽、申请书式信息栏（左标签 + 居中值 + 下划线）、亮蓝短装饰线；
- **目录**：单独使用罗马数字页码 I、II、III（置于页眉两侧交替，奇数页右 / 偶数页左），目录页无页脚；「目 录」大标题只在首页显示；
- **页码体系**：封面、分部标题页、封底不显示页码；正文从第 1 页起编号（阿拉伯数字），目录条目页与正文一致；
- **分部标题页**：每个模块（第一部分…第六部分）自动生成独立标题页（大号分部序号水印 + 亮蓝竖条 + 模块标题 + 项数范围）；
- **材料条目页**：亮蓝编号标签 + 条目标题 + 无衬底铺满图件 + 单行题注，支持纵向/横向图片自适应；
- **表格类条目**：提供 `C{}/L{}` 定宽列类型与 `\supporttablestyle` 统一样式（亮蓝表头、隔行浅蓝）；
- **页眉页脚**：黑色文字 + 黑色细线；页眉左侧亮蓝竖条 + 项目名称，右侧扁平浅蓝标签显示当前模块名；页脚居中页码；
- **全键值配置**：标题、单位、日期、邮箱、校徽、主色、页眉文字等均在 `metadata.tex` 一处配置。

## 快速开始

```bash
# 依赖：TeX Live（xelatex + ctex、titlesec、tocloft、fancyhdr、tikz、lastpage、tabularx、booktabs、keyval、etoolbox、hyperref、xcolor、graphicx 等）
xelatex main.tex
xelatex main.tex   # 第二遍（目录、页码引用）
xelatex main.tex   # 第三遍（确保总页数稳定）

# 或者
latexmk -xelatex main.tex
```

- 字体默认使用 macOS 系统字体 `Songti SC`（宋体）、`Heiti SC`（黑体）；
  其他系统请修改 `support-material.cls` 中的 `\setCJKmainfont` / `\setCJKsansfont` 为已安装的中文字体（如 `FandolSong` / `FandolHei`、`Noto Serif CJK SC` / `Noto Sans CJK SC`）。

## 目录结构

```
支撑材料Latex模板/
├── support-material.cls       ★ 排版样式类（配色、字体、页眉页脚、目录、标题、条目宏、
│                                封面 / 分部页 / 封底、表格格式、项目信息键值配置）
├── main.tex                   主文件（封面 → 目录 → 六个 section → 封底）
├── metadata.tex               ★ 项目信息（\supportsetup{...}）—— 换项目只改这里
├── sections/
│   ├── 01_qualification.tex          一、主持人资格与教学荣誉（示例 5 项）
│   ├── 02_teaching_reform.tex        二、教学改革研究基础（示例 5 项）
│   ├── 03_research.tex               三、科研支撑条件（示例 5 项，含表格类条目 3-3）
│   ├── 04_course_resources.tex       四、课程资源建设（示例 5 项）
│   ├── 05_platforms.tex              五、课程平台与数字化教学（示例 5 项）
│   └── 06_student_achievements.tex   六、学生培养成果（示例 5 项）
├── figures/                  示例图件（脱敏占位图）与示例校徽 logo.png
├── docs/                     README 预览图
├── example.pdf               示例编译结果（40 页）
├── latexmkrc                 latexmk 配置
├── LICENSE                   MIT License
└── README.md
```

## 项目信息配置（`metadata.tex`）

在 `\supportsetup{...}` 中按 `键 = 值` 填写，未写的键沿用类文件默认值：

| 键 | 含义 | 默认值（示例） |
|---|---|---|
| `year` | 年份 | `2026` |
| `school` | 学校名称（封面、页眉、封底、PDF 标题） | `示例大学` |
| `title` | 项目名称（完整单行） | `基于知识图谱与大模型的《示例课程》智慧课程建设研究` |
| `titleone` | 封面题目第 1 行 | `基于知识图谱与大模型的` |
| `titletwo` | 封面题目第 2 行 | `《示例课程》智慧课程建设研究` |
| `category` | 项目类别 | `普通项目（重点）` |
| `leader` | 项目主持人 | `张 三` |
| `unit` | 完成单位 | `示例大学示例学院` |
| `period` | 研究期限 | `2027 年 1 月 — 2028 年 12 月` |
| `date` | 编制日期 | `2026 年 12 月` |
| `datecn` | 封面/封底中文日期 | `二〇二六年十二月` |
| `email` | 电子邮箱 | `zhangsan@example.edu.cn` |
| `author` | PDF 元数据作者 | `张三` |
| `covertitle` | 封面主标题 | `支撑材料` |
| `logo` | 校徽图片路径 | `figures/logo.png` |
| `header` | 页眉左侧文字（不写则自动为「{year}年{school}本科教学改革研究项目 · 支撑材料」） | 自动 |
| `primary` | 主色 HTML 色值（如 `2B8CFF`） | `2B8CFF` |
| `primary-dark` | 深色 HTML 色值 | `0B63D6` |

示例：只写需要修改的项即可。

```latex
\supportsetup{
  year = 2027,
  school = {你的大学},
  titleone = {面向××课程的},
  titletwo = {知识图谱与智慧课程建设研究},
  leader = {李 四},
  email = {lisi@example.edu.cn},
  logo = {figures/logo.png},
}
```

> 封面题目分两行显示（`titleone` / `titletwo`），两行自动左缘对齐；若更换题目，建议分别在两行 18–24 字以内以获得最佳版面。

## 内容编写（`sections/*.tex`）

### 1. 新增 / 调整模块（分部标题页）

```latex
\suppsection{一、主持人资格与教学荣誉}{01}{第 一 部 分}{主持人资格与教学荣誉}{本部分共 5 项支撑材料（1-1 — 1-5）}
```

自动生成：分部标题页（大号分部序号水印 + 亮蓝竖条 + 标题 + 项数说明）、目录一级条目、页眉当前模块名。

### 2. 新增一项支撑材料

把图片放入 `figures/`，在对应 `sections/0X_*.tex` 中加一行：

```latex
\supportitem{1-1}{示例教学荣誉证书（一）}{figures/demo-01.jpg}{示例教学荣誉证书（脱敏占位图）}{备注（第 5 参数备用，页面不显示）}
```

自动生成：亮蓝编号标签 + 条目标题 + 铺满图件（保持比例，无衬底背景）+ 单行题注 + 目录二级条目 + 换页。

- 建议图片为纵向版式（如 A4 比例 0.7~0.8）；横向图片可预先旋转 90° 生成纵向图后再插入；
- 图片过长/过宽时会自动等比缩放至版心内。

### 3. 表格类条目（如成果一览表）

参考 `sections/03_research.tex` 中的 `3-3`：使用类文件提供的定宽列类型 `C{宽度}`（居中）、`L{宽度}`（左对齐）与 `\supporttablestyle`：

```latex
\begin{center}
\supporttablestyle
\begin{tabular}{C{0.9cm}L{4.4cm}C{2.55cm}}
\toprule
\rowcolor{mainblue} \multicolumn{1}{C{0.90cm}}{{\heiti\color{white} 序号}} & ... \\
\midrule
1 & 示例成果名称 & DEMO-0001 \\[2pt]
\bottomrule
\end{tabular}
\end{center}
```

## 自定义样式

- **配色**：`support-material.cls`「一、配色」中定义全部颜色（亮蓝主题 `mainblue / bluedark / ice / lineblue / ...` 与封面渐变 `cov1—cov6`）；也可在 `metadata.tex` 的 `\supportsetup` 中通过 `primary`、`primary-dark` 覆盖主色，或在 `\supportsetup` 之后用 `\definecolor{...}{HTML}{...}` 覆盖任意颜色。
- **字体**：修改 `support-material.cls`「二、字体」中的 `\setCJKmainfont` / `\setCJKsansfont`。
- **页眉页脚**：cls「四、页眉 / 页脚」中定义了四种页面样式：
  - `smfancy`：正文通用样式（页眉左侧项目名 + 右侧模块标签，页脚居中页码）；
  - `tocpage`：目录专用（页眉两侧交替罗马页码，无页脚）；
  - `empty`：分部标题页 / 封面 / 封底；
  - `plain`：备用。
- **封面 / 封底 / 分部页**：对应宏 `\makecover`、`\backcover`、`\suppsection`，坐标基于 A4（595.28 × 841.89 pt）绝对定位，可按需微调。

## 设计细节（A4 纵向，595.28 × 841.89 pt）

- 版心左右边距 42 pt；材料页图件区 y = 78–780 pt，统一边距铺满；
- 封面渐变：`#1A6BD8 → #2E83EC → #5BA4F5 → #92C2FA → #C6E2FD → #EAF5FF → 白`，背景四周外扩 2pt 避免边缘白线；
- 主体色：亮蓝 `#2B8CFF`，深色强调 `#0B63D6`，黑色页眉页脚 `#111111`；
- 页码体系：封面无页码；目录 I、II、III…；正文 1、2、3…（共 N 页）；封底无页码。

## 脱敏与替换提示

本仓库示例内容已做脱敏处理：

- 所有人名、单位、邮箱、项目名称、成果编号、表格数据均为虚构示例；
- `figures/demo-*.jpg` 为生成的占位图，`figures/logo.png` 为占位校徽；
- 替换为真实材料时，请确认你拥有所附证书、截图、论文等材料的公开或使用权利，并自行做好个人信息脱敏。

## 开发者信息

- 开发者：tsingke
- 邮箱：tsingke@sdnu.edu.cn
- GitHub：https://github.com/tsingke

## License

[MIT](LICENSE)
