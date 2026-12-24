; Replaces the indents.scm shipped with tree-sitter-blood, whose captures (@indent, @outdent) are
; Zed's: nvim-treesitter expects @indent.begin, @indent.branch...

; any node with its own brackets: blocks, struct / enum / trait / impl bodies, match, lists, calls
(_ "{" "}") @indent.begin
(_ "(" ")") @indent.begin
(_ "[" "]") @indent.begin

[
  "}"
  ")"
  "]"
] @indent.branch @indent.end

; attributes on their own line are part of the item: keep what follows at the same level
; @derive(Eq)
; pub struct Pt {
(_
  (attribute)
  .
  [
    (attribute)
    (visibility)
    "struct"
    "enum"
  ] @indent.branch)

[
  (line_comment)
  (doc_comment)
] @indent.auto

(block_string) @indent.ignore
