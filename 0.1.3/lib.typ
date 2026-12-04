#import "@preview/mitex:0.2.7": mi, mitex
#import "@preview/physica:0.9.8": *
#import "@preview/cuti:0.4.0": show-cn-fakebold
#import "@preview/tablem:0.3.0": tablem, three-line-table

#import "Base/size.typ": *
#import "Base/paragraph.typ": *
#import "Base/list.typ": *
#import "./table.typ": *
#import "./table-bar.typ": *
#import "graph-table.typ": *
#import "./boxes.typ": *
#import "./csv.typ": *

#import "@preview/codly:2.0.0" as codly
#import "@preview/codly-languages:0.1.10": codly-languages

#import "@preview/mannot:0.4.0": *
// #let delta(x) = $Delta#x$
// #let pi = markhl.with(color: yellow)
// #let pj = markhl.with(color: red)

#let boxed(it, x: 0.25em) = {
  let xmar2 = x - 0.02em
  h(xmar2)
  markrect(outset: (x: x, y: 0.3em))[#it]
  h(xmar2)
}

// 通过迭代，可以求得$u^*$，进而得到 $boxed(overline(a) = u^* pdv(f, a))$，代码如下。

#let Blue(it) = {
  text(fill: blue)[*#it*]
}

#let rm-bracket(it) = {
  show "{": ""
  show "}": ""
  it
}

#let set-supplement(it) = {
  it
}

#let num-include-chapter(num, at: none) = {
  let at = if at == none { here() } else { at }
  let chapters = query(heading.where(level: 1).before(at))
  let chapter = if chapters.len() > 0 and chapters.last().numbering != none {
    counter(heading).at(chapters.last().location()).first()
  } else {
    chapters.len()
  }
  numbering("1-1", chapter, num)
}

#let format-item-number(num, style: "1", at: none) = {
  if style == "1-1" { num-include-chapter(num, at: at) } else { numbering("1", num) }
}

#let ref-zh(it, num-style: "1") = {
  let el = it.element

  if el == none {
    it
  } else {
    let location = el.location()
    let children = el.fields().at("children", default: ())
    let figure-el = children.find(child => child.func() == figure)
    let el = if figure-el == none { el } else { figure-el }

    let num = if el.func() == math.equation {
      counter(math.equation).at(location).first()
    } else if el.func() == figure {
      let num = counter(figure.where(kind: el.kind)).at(location).first()
      if figure-el == none { num } else { num + 1 }
    } else {
      return it
    }
    link(location, format-item-number(num, style: num-style, at: location))
  }
}

#let btext(x, color: red, bg: rgb("fffd11a1")) = {
  highlight(fill: bg)[
    #text(x, fill: color)
  ]
}

#let mk-highlight(it) = {
  let txt = it.text
  txt = txt.replace("==", "")
  btext(txt)
}

#let set-figure(body, numbering: "1") = {
  set figure(numbering: numbering)
  set figure.caption(separator: ". ")
  show figure.caption: it => {
    set par(spacing: 0.9em, leading: 0.8em)
    it
  }

  show figure.where(kind: image): set figure(supplement: text("图", weight: "bold"))
  show figure.where(kind: table): set figure(supplement: text("表", weight: "bold"))
  show figure.where(kind: table): set figure.caption(position: top)
  body
}


#let template(
  doc,
  size: 12.5pt,
  size-config: (:),
  pagenum: true,
  footer: "",
  header: "",
  num-style: "1",
) = {
  assert(num-style in ("1", "1-1"), message: "num-style must be 1 or 1-1")
  let item-number = format-item-number.with(style: num-style)

  // 设置全局字号
  set text(font: ("Times New Roman", "Consolas", "KaiTi", "SimSun"))
  let size-config-all = define_size(size, size-config)
  show: it => set_size(it, size-config-all)

  set list(indent: 1em)
  show list: it => {
    let space = -0.2em
    v(space)
    it
    v(space)
  }

  set par(
    spacing: 1.24em + 0.2em, leading: 1.24em,
    justify: true,
    first-line-indent: (amount: 2em, all: true)
  )

  // show math.equation: rm-bracket
  show math.equation.where(block: true): set par(spacing: 0.7em, leading: 0.8em)
  set math.equation(numbering: num => "(" + item-number(num) + ")")

  set underline(offset: 2pt)
  show: set-table
  show: set-figure.with(numbering: item-number)
  // set heading(numbering: "1.1")
  // 代码
  show: codly.line-set_(stroke: 1pt + blue)
  show: codly.lang-set_(languages: codly-languages)
  show raw.where(block: true): codly.new

  show ref: ref-zh.with(num-style: num-style) // 引用

  // https://github.com/typst/typst/issues/1896
  show heading.where(level: 1): it => {
    if num-style == "1-1" {
      counter(math.equation).update(0)
      for kind in (image, table, raw) {
        counter(figure.where(kind: kind)).update(0)
      }
    }
    it
  }

  show heading: it => set-heading(it)
  show: show-cn-fakebold

  show "“": it => text("“", font: "SimSun")
  show "”": it => text("”", font: "SimSun")

  // 链接
  show link: underline
  show link: set text(fill: rgb(0, 0, 255))

  // 代码
  show raw: set text(font: ("consolas", "Microsoft Yahei", "SimSun"))
  show regex("==(\w+)=="): mk-highlight

  // 页眉页脚
  // footer
  if pagenum {
    set page(
      footer: context [
        #text(footer, weight: "bold")
        #h(1fr)
        #counter(page).display("1/1", both: true)
      ],
      header: align(right)[#text(header, weight: "bold")],
      numbering: "1",
    )
    doc
  } else {
    doc
  }
}
