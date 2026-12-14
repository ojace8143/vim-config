" zon syntax (build.zig.zon). small standalone highlighter.

if exists("b:current_syntax")
	finish
endif

" comments.
syntax match zonComment /\/\/.*$/ contains=zonTodo
syntax keyword zonTodo contained TODO FIXME XXX NOTE

" strings.
syntax region zonString start=/"/ skip=/\\./ end=/"/

" numbers.
syntax match zonNumber /\<0x[0-9a-fA-F_]\+\>/
syntax match zonNumber /\<0b[01_]\+\>/
syntax match zonNumber /\<0o[0-7_]\+\>/
syntax match zonNumber /\<\d[0-9_]*\%(\.\d[0-9_]*\)\=\%([eE][-+]\=\d\+\)\=\>/

" booleans and null.
syntax keyword zonBoolean true false
syntax keyword zonNull null

" field names (.name before =).
syntax match zonField /\.[A-Za-z_][A-Za-z0-9_]*\ze\s*=/

" punctuation and assignment.
syntax match zonPunct /[{}()\[\],]/
syntax match zonOperator /=/

" default links, so a colorscheme can override them.
highlight default link zonComment Comment
highlight default link zonTodo Todo
highlight default link zonString String
highlight default link zonNumber Number
highlight default link zonBoolean Boolean
highlight default link zonNull Keyword
highlight default link zonField Identifier
highlight default link zonPunct Delimiter
highlight default link zonOperator Operator

let b:current_syntax = "zon"
