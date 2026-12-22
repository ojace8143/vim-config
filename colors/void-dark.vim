" void-dark colorscheme. static copy of the "Void Dark" theme from void-rice.
" theme: Void Dark

set background=dark
set termguicolors
if exists("syntax_on")
  syntax reset
endif
highlight clear
let g:colors_name = "void-dark"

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

call s:hl("Normal", "#c9d1cf", "#1b1f23", [])
call s:hl("NormalNC", "#c9d1cf", "#1b1f23", [])
call s:hl("Cursor", "#1b1f23", "#c9d1cf", [])
call s:hl("lCursor", "#1b1f23", "#c9d1cf", [])
call s:hl("CursorLine", "", "#23282d", [])
call s:hl("CursorColumn", "", "#23282d", [])
call s:hl("ColorColumn", "", "#23282d", [])
call s:hl("LineNr", "#505a63", "", [])
call s:hl("CursorLineNr", "#478061", "", ["bold"])
call s:hl("CursorLineFold", "#2a3036", "", [])
call s:hl("SignColumn", "", "#1b1f23", [])
call s:hl("FoldColumn", "#505a63", "#1b1f23", [])
call s:hl("Folded", "#505a63", "#23282d", [])
call s:hl("WinSeparator", "#2a3036", "", [])
call s:link("VertSplit", "WinSeparator")
call s:hl("StatusLine", "#c9d1cf", "#23282d", [])
call s:hl("StatusLineNC", "#505a63", "#23282d", [])
call s:hl("TabLine", "#505a63", "#23282d", [])
call s:hl("TabLineSel", "#1b1f23", "#478061", ["bold"])
call s:hl("TabLineFill", "", "#23282d", [])
call s:hl("Pmenu", "#c9d1cf", "#23282d", [])
call s:hl("PmenuSel", "#1b1f23", "#478061", ["bold"])
call s:hl("PmenuKind", "#d8b26b", "#23282d", [])
call s:hl("PmenuKindSel", "#1b1f23", "#478061", [])
call s:hl("PmenuExtra", "#505a63", "#23282d", [])
call s:hl("PmenuSbar", "", "#23282d", [])
call s:hl("PmenuThumb", "", "#2a3036", [])
call s:hl("Visual", "", "#33463d", [])
call s:hl("VisualNOS", "", "#33463d", [])
call s:hl("Search", "#1b1f23", "#478061", [])
call s:hl("IncSearch", "#1b1f23", "#d8b26b", [])
call s:hl("CurSearch", "#1b1f23", "#d8b26b", [])
call s:hl("MatchParen", "#d8b26b", "", ["bold"])
call s:hl("NonText", "#2a3036", "", [])
call s:hl("SpecialKey", "#505a63", "", [])
call s:hl("Whitespace", "#2a3036", "", [])
call s:hl("Title", "#478061", "", ["bold"])
call s:hl("Directory", "#478061", "", [])
call s:hl("ErrorMsg", "#d98a8a", "", [])
call s:hl("WarningMsg", "#d8b26b", "", [])
call s:hl("MoreMsg", "#478061", "", [])
call s:hl("Question", "#478061", "", [])
call s:hl("ModeMsg", "#c9d1cf", "", ["bold"])
call s:hl("Error", "#d98a8a", "", [])
call s:hl("Todo", "#1b1f23", "#d8b26b", ["bold"])
call s:hl("QuickFixLine", "", "#23282d", [])
call s:hl("qfFileName", "#478061", "", [])
call s:hl("qfLineNr", "#505a63", "", [])
call s:hl("Conceal", "#505a63", "", [])
call s:hl("Added", "#6fae86", "", [])
call s:hl("Removed", "#d98a8a", "", [])
call s:hl("Changed", "#8fb8e0", "", [])
call s:hl("DiffAdd", "#6fae86", "#1e2b24", [])
call s:hl("DiffChange", "#8fb8e0", "#1e2530", [])
call s:hl("DiffDelete", "#c46a6a", "#2b1e1e", [])
call s:hl("DiffText", "#1b1f23", "#6f9fd1", [])
call s:hl("Comment", "#505a63", "", ["italic"])
call s:hl("Constant", "#d8b26b", "", [])
call s:hl("String", "#6fae86", "", [])
call s:hl("Character", "#6fae86", "", [])
call s:hl("Number", "#d8b26b", "", [])
call s:hl("Boolean", "#d8b26b", "", [])
call s:hl("Float", "#d8b26b", "", [])
call s:hl("Identifier", "#c9d1cf", "", [])
call s:hl("Function", "#6f9fd1", "", s:style("none"))
call s:hl("Statement", "#b184c9", "", s:style("none"))
call s:hl("Conditional", "#b184c9", "", s:style("none"))
call s:hl("Repeat", "#b184c9", "", s:style("none"))
call s:hl("Label", "#b184c9", "", s:style("none"))
call s:hl("Keyword", "#b184c9", "", s:style("none"))
call s:hl("Exception", "#b184c9", "", s:style("none"))
call s:hl("Include", "#b184c9", "", s:style("none"))
call s:hl("Define", "#b184c9", "", s:style("none"))
call s:hl("StorageClass", "#b184c9", "", [])
call s:hl("Operator", "#68b0a8", "", s:style("none"))
call s:hl("PreProc", "#68b0a8", "", s:style("none"))
call s:hl("Macro", "#68b0a8", "", s:style("none"))
call s:hl("PreCondit", "#68b0a8", "", s:style("none"))
call s:hl("Type", "#d8b26b", "", [])
call s:hl("Structure", "#d8b26b", "", [])
call s:hl("Typedef", "#d8b26b", "", [])
call s:hl("Special", "#84c6bf", "", [])
call s:hl("SpecialChar", "#d8b26b", "", [])
call s:hl("Tag", "#478061", "", [])
call s:hl("Delimiter", "#c9d1cf", "", [])
call s:hl("SpecialComment", "#505a63", "", ["italic"])
call s:hl("Debug", "#c46a6a", "", [])
call s:hl("Underlined", "", "", ["underline"])
call s:hl("Bold", "", "", ["bold"])
call s:hl("Italic", "", "", ["italic"])
call s:hl("EndOfBuffer", "", "#23282d", [])
call s:link("WildMenu", "PmenuSel")
call s:hl("MsgSeparator", "#505a63", "#1b1f23", [])
call s:link("StatusLineTerm", "StatusLine")
call s:link("StatusLineTermNC", "StatusLineNC")
call s:hl("LineNrAbove", "#505a63", "", [])
call s:hl("LineNrBelow", "#505a63", "", [])
call s:hl("CursorLineSign", "", "#23282d", [])
call s:link("TermCursor", "Cursor")
call s:link("CursorIM", "Cursor")
call s:hl("Substitute", "#1b1f23", "#c46a6a", [])
call s:hl("SpellBad", "", "", ["undercurl"], "#c46a6a")
call s:hl("SpellCap", "", "", ["undercurl"], "#d8b26b")
call s:hl("SpellLocal", "", "", ["undercurl"], "#68b0a8")
call s:hl("SpellRare", "", "", ["undercurl"], "#b184c9")

" terminal colors (ansi palette).
let g:terminal_color_0 = "#1b1f23"
let g:terminal_color_1 = "#c46a6a"
let g:terminal_color_2 = "#478061"
let g:terminal_color_3 = "#d8b26b"
let g:terminal_color_4 = "#6f9fd1"
let g:terminal_color_5 = "#b184c9"
let g:terminal_color_6 = "#68b0a8"
let g:terminal_color_7 = "#c9d1cf"
let g:terminal_color_8 = "#505a63"
let g:terminal_color_9 = "#d98a8a"
let g:terminal_color_10 = "#6fae86"
let g:terminal_color_11 = "#e6c88a"
let g:terminal_color_12 = "#8fb8e0"
let g:terminal_color_13 = "#c79ed6"
let g:terminal_color_14 = "#84c6bf"
let g:terminal_color_15 = "#f0f4f2"
