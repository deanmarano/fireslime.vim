# Fireslime Colorscheme Test - Markdown

Open this file in Vim with fireslime loaded to preview Markdown syntax highlighting.

Highlight groups tested: Title, mkdCode, htmlLink, Comment, String, Bold, Italic

## Headers

### Third Level
#### Fourth Level
##### Fifth Level

## Inline Code (mkdCode - builtin #910c08) - Can you read this?

Here is `inline code` in a sentence. What about `#910c08` or `attr_accessor`?

Compare: `this is mkdCode` versus regular text.

And another: `function_name()` and `CONSTANT_VALUE` and `some_variable`.

## Code Blocks (mkdCode - builtin #910c08)

```
This is a fenced code block.
Can you read this text?
builtin color #910c08 on bg #350e01
```

    This is an indented code block.
    Same question - is this readable?

## Links

[Regular link](https://example.com)
[Another link](https://github.com/fireslime)

## Text Formatting

**Bold text** and *italic text* and ***bold italic***.

~~Strikethrough text~~

## Lists

- Unordered item one
- Unordered item two
  - Nested item
  - Another nested item
- Unordered item three

1. Ordered item one
2. Ordered item two
3. Ordered item three

## Blockquotes

> This is a blockquote.
> It can span multiple lines.
>
> > Nested blockquote.

## Horizontal Rules

---

***

## Table

| Group    | Foreground | Background | Contrast |
|----------|-----------|-----------|----------|
| builtin  | #910c08   | #350e01   | ~1.2     |
| func     | #c40000   | #350e01   | ~2.1     |
| comment  | #595859   | #350e01   | ~3.4     |
| folded   | #4e440a   | #350e01   | ~1.1     |

## Mixed Content

Here is a paragraph with `inline code`, a [link](https://example.com),
**bold**, *italic*, and a reference to `#910c08` which is the builtin color.
