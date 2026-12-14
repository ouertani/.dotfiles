; inherits: css
;; Adapted from nvim-treesitter queries/scss/highlights.scm for the
;; savetheclocktower/tree-sitter-scss fork (see lua/plugins/treesitter.lua).
;; No "; extends": this file replaces the nvim-treesitter one.

[
  "@at-root"
  "@debug"
  "@error"
  "@extend"
  "@forward"
  "@mixin"
  "@use"
  "@warn"
  "as"
  "with"
  "hide"
  "show"
] @keyword

"@function" @keyword.function

"@return" @keyword.return

"@include" @keyword.import

[
  "@while"
  "@each"
  "@for"
  "from"
  "through"
  "in"
] @keyword.repeat

(single_line_comment) @comment @spell

(function_name) @function

[
  ">="
  "<="
] @operator

(mixin_statement
  (name) @function)

(mixin_statement
  (parameters
    (parameter) @variable.parameter))

(function_statement
  (name) @function)

(function_statement
  (parameters
    (parameter) @variable.parameter))

(plain_value) @string

(keyword_query) @function

(identifier) @variable

(variable_name) @variable

(each_statement
  (key) @variable.parameter)

(each_statement
  (value) @variable.parameter)

(each_statement
  (variable_value) @variable.parameter)

(for_statement
  (variable_name) @variable.parameter)

(argument) @variable.parameter

(arguments
  (variable_value) @variable.parameter)

[
  "["
  "]"
] @punctuation.bracket

(include_statement
  (mixin_name) @function)

; Sass module system (@use / @forward)
(use_alias) @module

(module) @module

(with_parameter
  (variable_name) @variable.parameter)
