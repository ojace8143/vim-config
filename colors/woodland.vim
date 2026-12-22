" woodland colorscheme. static copy of the "Woodland" theme from void-rice.
" theme: Woodland

set background=dark
set termguicolors
if exists("syntax_on")
  syntax reset
endif
highlight clear
let g:colors_name = "woodland"

" s:hl(group, fg, bg, flags [, sp]): set one group. empty fg/bg clears the
" attribute, so Vim's built-in defaults (ErrorMsg's red bg, etc.) cannot leak.
function s:hl(group, fg, bg, flags, ...)
  let l:attrs = #{name: a:group, force: v:true}
  if a:fg !=# ""
    let l:attrs.guifg = a:fg
  else
    let l:attrs.guifg = "NONE"
  endif
  if a:bg !=# ""
    let l:attrs.guibg = a:bg
  else
    let l:attrs.guibg = "NONE"
  endif
  let l:gui = {}
  for l:flag in a:flags
    let l:gui[l:flag] = 1
  endfor
  if !empty(l:gui)
    let l:attrs.gui = l:gui
    let l:attrs.cterm = l:gui
  endif
  if a:0 > 0 && a:1 !=# ""
    let l:attrs.guisp = a:1
  endif
  call hlset([l:attrs])
endfunction

" s:style(name): "none" means no attribute.
function s:style(name)
  return a:name ==# "none" ? [] : [a:name]
endfunction

" s:link(group, target): alias one group to another.
function s:link(group, target)
  call hlset([#{name: a:group, linksto: a:target, force: v:true}])
endfunction

call s:hl("Normal", "#D8C8A8", "#211D18", [])
call s:hl("NormalNC", "#D8C8A8", "#211D18", [])
call s:hl("Cursor", "#211D18", "#D8C8A8", [])
call s:hl("lCursor", "#211D18", "#D8C8A8", [])
call s:hl("CursorLine", "", "#30291F", [])
call s:hl("CursorColumn", "", "#30291F", [])
call s:hl("ColorColumn", "", "#30291F", [])
call s:hl("LineNr", "#514333", "", [])
call s:hl("CursorLineNr", "#777B50", "", ["bold"])
call s:hl("CursorLineFold", "#403629", "", [])
call s:hl("SignColumn", "", "#211D18", [])
call s:hl("FoldColumn", "#514333", "#211D18", [])
call s:hl("Folded", "#A69A7E", "#30291F", [])
call s:hl("WinSeparator", "#514333", "", [])
call s:link("VertSplit", "WinSeparator")
call s:hl("StatusLine", "#D8C8A8", "#30291F", [])
call s:hl("StatusLineNC", "#A69A7E", "#30291F", [])
call s:hl("TabLine", "#A69A7E", "#30291F", [])
call s:hl("TabLineSel", "#211D18", "#777B50", ["bold"])
call s:hl("TabLineFill", "", "#30291F", [])
call s:hl("Pmenu", "#D8C8A8", "#30291F", [])
call s:hl("PmenuSel", "#211D18", "#777B50", ["bold"])
call s:hl("PmenuKind", "#7E8B87", "#30291F", [])
call s:hl("PmenuKindSel", "#211D18", "#777B50", [])
call s:hl("PmenuExtra", "#A69A7E", "#30291F", [])
call s:hl("PmenuSbar", "", "#30291F", [])
call s:hl("PmenuThumb", "", "#403629", [])
call s:hl("Visual", "", "#777B50", [])
call s:hl("VisualNOS", "", "#777B50", [])
call s:hl("Search", "#211D18", "#777B50", [])
call s:hl("IncSearch", "#211D18", "#B47743", [])
call s:hl("CurSearch", "#211D18", "#B47743", [])
call s:hl("MatchParen", "#B47743", "", ["bold"])
call s:hl("NonText", "#403629", "", [])
call s:hl("SpecialKey", "#A69A7E", "", [])
call s:hl("Whitespace", "#403629", "", [])
call s:hl("Title", "#777B50", "", ["bold"])
call s:hl("Directory", "#777B50", "", [])
call s:hl("ErrorMsg", "#A65D45", "", [])
call s:hl("WarningMsg", "#B47743", "", [])
call s:hl("MoreMsg", "#777B50", "", [])
call s:hl("Question", "#777B50", "", [])
call s:hl("ModeMsg", "#D8C8A8", "", ["bold"])
call s:hl("Error", "#A65D45", "", [])
call s:hl("Todo", "#211D18", "#B47743", ["bold"])
call s:hl("QuickFixLine", "", "#30291F", [])
call s:hl("qfFileName", "#777B50", "", [])
call s:hl("qfLineNr", "#514333", "", [])
call s:hl("Conceal", "#A69A7E", "", [])
call s:hl("Added", "#9A9A6B", "", [])
call s:hl("Removed", "#A65D45", "", [])
call s:hl("Changed", "#B47743", "", [])
call s:hl("DiffAdd", "#9A9A6B", "#232A1B", [])
call s:hl("DiffChange", "#B47743", "#2B2A20", [])
call s:hl("DiffDelete", "#A65D45", "#2E211B", [])
call s:hl("DiffText", "#211D18", "#B47743", [])
call s:hl("Comment", "#A69A7E", "", ["italic"])
call s:hl("Constant", "#B47743", "", [])
call s:hl("String", "#9A9A6B", "", [])
call s:hl("Character", "#9A9A6B", "", [])
call s:hl("Number", "#B47743", "", [])
call s:hl("Boolean", "#B47743", "", [])
call s:hl("Float", "#B47743", "", [])
call s:hl("Identifier", "#D8C8A8", "", [])
call s:hl("Function", "#D8C8A8", "", s:style("bold"))
call s:hl("Statement", "#777B50", "", s:style("bold"))
call s:hl("Conditional", "#777B50", "", s:style("bold"))
call s:hl("Repeat", "#777B50", "", s:style("bold"))
call s:hl("Label", "#777B50", "", s:style("bold"))
call s:hl("Keyword", "#777B50", "", s:style("bold"))
call s:hl("Exception", "#777B50", "", s:style("bold"))
call s:hl("Include", "#777B50", "", s:style("bold"))
call s:hl("Define", "#777B50", "", s:style("bold"))
call s:hl("StorageClass", "#7E8B87", "", [])
call s:hl("Operator", "#777B50", "", s:style("bold"))
call s:hl("PreProc", "#777B50", "", s:style("bold"))
call s:hl("Macro", "#777B50", "", s:style("bold"))
call s:hl("PreCondit", "#777B50", "", s:style("bold"))
call s:hl("Type", "#7E8B87", "", [])
call s:hl("Structure", "#7E8B87", "", [])
call s:hl("Typedef", "#7E8B87", "", [])
call s:hl("Special", "#C98F5C", "", [])
call s:hl("SpecialChar", "#C98F5C", "", [])
call s:hl("Tag", "#777B50", "", [])
call s:hl("Delimiter", "#D8C8A8", "", [])
call s:hl("SpecialComment", "#A69A7E", "", ["italic"])
call s:hl("Debug", "#A65D45", "", [])
call s:hl("Underlined", "", "", ["underline"])
call s:hl("Bold", "", "", ["bold"])
call s:hl("Italic", "", "", ["italic"])
call s:hl("EndOfBuffer", "", "#30291F", [])
call s:link("WildMenu", "PmenuSel")
call s:hl("MsgSeparator", "#A69A7E", "#211D18", [])
call s:link("StatusLineTerm", "StatusLine")
call s:link("StatusLineTermNC", "StatusLineNC")
call s:hl("LineNrAbove", "#514333", "", [])
call s:hl("LineNrBelow", "#514333", "", [])
call s:hl("CursorLineSign", "", "#30291F", [])
call s:link("TermCursor", "Cursor")
call s:link("CursorIM", "Cursor")
call s:hl("Substitute", "#211D18", "#A65D45", [])
call s:hl("SpellBad", "", "", ["undercurl"], "#A65D45")
call s:hl("SpellCap", "", "", ["undercurl"], "#B47743")
call s:hl("SpellLocal", "", "", ["undercurl"], "#777B50")
call s:hl("SpellRare", "", "", ["undercurl"], "#777B50")

" terminal colors (ansi palette).
let g:terminal_color_0 = "#211D18"
let g:terminal_color_1 = "#A65D45"
let g:terminal_color_2 = "#777B50"
let g:terminal_color_3 = "#B47743"
let g:terminal_color_4 = "#7E8B87"
let g:terminal_color_5 = "#96706A"
let g:terminal_color_6 = "#9A9A6B"
let g:terminal_color_7 = "#D8C8A8"
let g:terminal_color_8 = "#6E6350"
let g:terminal_color_9 = "#C47A60"
let g:terminal_color_10 = "#9A9A6B"
let g:terminal_color_11 = "#C98F5C"
let g:terminal_color_12 = "#9AA7A2"
let g:terminal_color_13 = "#AD8780"
let g:terminal_color_14 = "#B0B083"
let g:terminal_color_15 = "#EDE0C6"
