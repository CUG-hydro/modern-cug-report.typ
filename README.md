# typst自然科学报告写作规范

案例：[ch03_Evapotranspiration.typ](ch03_Evapotranspiration.typ)

## Installation

Windows（PowerShell）：

```powershell
$dir_local="$env:APPDATA/typst/packages/local"
mkdir -Force $dir_local
cd $dir_local
git clone https://github.com/CUG-hydro/modern-cug-report.typ modern-cug-report
```

Linux / macOS（选择对应路径）：

```bash
# Linux
dir_local=~/.local/share/typst/packages/local

# macOS
dir_local="$HOME/Library/Application Support/typst/packages/local"

mkdir -p "$dir_local"
cd "$dir_local"
git clone https://github.com/CUG-hydro/modern-cug-report.typ modern-cug-report
```

**VSCode tinymist**

<!-- <https://github.com/hongjr03/tinymist-nightly-installer> -->

> 安装最新版 VScode tinymist

## News

### v0.1.4

- 支持`graph-table` 包装表格并重复表头
- 支持`graph-table` colorbar column

  ```typst
  #figure(
    caption: [双向bar],
    graph-table(
      columns: (65pt, w1, w1, w1, w1),
      align: center,
      max: 0.15,
      side: "two", // or one
      bar: (
        (column: 2),
        (column: 3, max: 0.3),
        (column: 4),
        (column: 5),
      ),
      ..cells,
    ),
  ) <table_>
  ```

  案例：[test_graph-table.typ](tests/test_graph-table.typ)
  ![](tests/test_graph-table.svg)

## Usage

图片、表格和公式分别计数。默认 `num-style: "1"`，全文连续编号；设为 `num-style: "1-1"`，按「章号-序号」编号，每章从 1 开始。正文引用采用相同的编号格式。

```typst
// #import "@preview/modern-cug-report:0.1.1": *
#import "@local/modern-cug-report:0.1.3": *
#show: (doc) => template(doc,
  footer: "CUG水文气象学2025",
  header: "蒸散发的基本原理")
#show heading.where(level: 1): set text(weight: "regular")
#let delta(x) = $Delta #x$
#counter(heading).update(2) // 章节编号

= 蒸散发的基本原理

== 物理基础
```

## CUG-Report 样例

<!-- ![](./thumbnail.png) -->

![](./example/ch03_1.png)

![](./example/ch03_2.png)

![](./example/ch03_3.png)
