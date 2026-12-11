" void.vim — colorscheme matching the Void Linux "void-dark" rice.
"
" A faithful port of ~/.config/nvim/colors/void.lua for Vim (no plugins).
"
" Every color below is taken verbatim from the "void-dark" palette in
" ~/.colors (the single source of truth for this desktop's colors). None
" are invented: each hex value is copied from the matching VD_* entry
" (the name is noted in the trailing comment), or from the raw palette
" block in ~/.colors for the handful that have no named entry.
"
" Note: this Vim build rejects the short :highlight attributes (fg=/bg=)
" and has no sethl(); all groups are set through hlset() so the scheme
" loads cleanly. With `set termguicolors` the terminal renders the
" guifg/guibg hex colors at 24-bit.

" ── Palette (all values come from ~/.colors) ───────────────────────────
let s:bg0 = "#1b1f23"      " VD_BG
let s:bg1 = "#23282d"      " raw palette (no named entry)
let s:bg2 = "#2a3036"      " raw palette (no named entry)
let s:fg = "#c9d1cf"       " VD_FG
let s:muted = "#505a63"    " VD_BORDER
let s:green = "#478061"    " VD_GREEN
let s:green_br = "#6fae86" " VD_GREEN_BR
let s:red = "#c46a6a"      " VD_RED
let s:red_br = "#d98a8a"   " VD_RED_BR
let s:yellow = "#d8b26b"   " VD_YELLOW
let s:yellow_br = "#e6c88a" " VD_YELLOW_BR
let s:blue = "#6f9fd1"     " VD_BLUE
let s:blue_br = "#8fb8e0"  " VD_BLUE_BR
let s:magenta = "#b184c9"  " VD_MAGENTA
let s:magenta_br = "#c79ed6" " VD_MAGENTA_BR
let s:cyan = "#68b0a8"     " VD_CYAN
let s:cyan_br = "#84c6bf"  " VD_GREEN_SOFT
let s:white = "#f0f4f2"    " VD_FG_BRIGHT

" Diff/visual accents that live only in the raw palette block of ~/.colors.
let s:visual_bg = "#33463d"
let s:diff_add_bg = "#1e2b24"
let s:diff_change_bg = "#1e2530"
let s:diff_delete_bg = "#2b1e1e"

" ── s:hl() — set one highlight group via hlset() ──────────────────────
" Usage: s:hl("Comment", ["guifg", s:muted, "italic"])
"
" Color attributes (guifg, guibg, guisp, linksto, ...) are set as top-level
" keys. Style attributes (bold, italic, underline, undercurl, reverse, ...)
" are set in BOTH the "gui" (GUI) and "cterm" (terminal) attribute dicts so
" they render in both. With `set termguicolors` the terminal uses the
" guifg/guibg hex colors at 24-bit.
function s:hl(group, opts)
	let l:attrs = #{name: a:group, force: v:true}
	let l:gui = {}
	let l:cterm = {}
	let l:i = 0
	while l:i + 1 < len(a:opts)
		let l:key = a:opts[l:i]
		let l:val = a:opts[l:i + 1]
		if l:key ==# "bold" || l:key ==# "italic" || l:key ==# "underline" || l:key ==# "undercurl" || l:key ==# "reverse" || l:key ==# "inverse" || l:key ==# "standout" || l:key ==# "strikethrough"
			let l:gui[l:key] = 1
			let l:cterm[l:key] = 1
		else
			let l:attrs[l:key] = l:val
		endif
		let l:i += 2
	endwhile
	" A trailing bare style attribute (odd number of arguments).
	if l:i < len(a:opts)
		let l:gui[a:opts[l:i]] = 1
		let l:cterm[a:opts[l:i]] = 1
	endif
	if !empty(l:gui)
		let l:attrs["gui"] = l:gui
	endif
	if !empty(l:cterm)
		let l:attrs["cterm"] = l:cterm
	endif
	call hlset([l:attrs])
endfunction

" ── Base setup ─────────────────────────────────────────────────────────
set background=dark
set termguicolors
if exists("syntax_on") && &syntax ==# "on"
	syntax reset
endif
highlight clear
let g:colors_name = "void"

" ── Editor UI ──────────────────────────────────────────────────────────
call s:hl("Normal", ["guifg", s:fg, "guibg", s:bg0])
call s:hl("NormalNC", ["guifg", s:fg, "guibg", s:bg0])
call s:hl("Cursor", ["guifg", s:bg0, "guibg", s:fg])
call s:hl("lCursor", ["guifg", s:bg0, "guibg", s:fg])
call s:hl("CursorLine", ["guibg", s:bg1])
call s:hl("CursorColumn", ["guibg", s:bg1])
call s:hl("ColorColumn", ["guibg", s:bg1])
call s:hl("LineNr", ["guifg", s:muted])
call s:hl("CursorLineNr", ["guifg", s:green, "bold"])
call s:hl("CursorLineFold", ["guifg", s:bg2])
call s:hl("SignColumn", ["guibg", s:bg0])
call s:hl("FoldColumn", ["guifg", s:muted, "guibg", s:bg0])
call s:hl("Folded", ["guifg", s:muted, "guibg", s:bg1])
call s:hl("WinSeparator", ["guifg", s:bg2])
call s:hl("VertSplit", ["linksto", "WinSeparator"])
call s:hl("StatusLine", ["guifg", s:fg, "guibg", s:bg1])
call s:hl("StatusLineNC", ["guifg", s:muted, "guibg", s:bg1])
call s:hl("TabLine", ["guifg", s:muted, "guibg", s:bg1])
call s:hl("TabLineSel", ["guifg", s:bg0, "guibg", s:green, "bold"])
call s:hl("TabLineFill", ["guibg", s:bg1])
call s:hl("Pmenu", ["guifg", s:fg, "guibg", s:bg1])
call s:hl("PmenuSel", ["guifg", s:bg0, "guibg", s:green, "bold"])
call s:hl("PmenuKind", ["guifg", s:blue, "guibg", s:bg1])
call s:hl("PmenuKindSel", ["guifg", s:bg0, "guibg", s:green])
call s:hl("PmenuExtra", ["guifg", s:muted, "guibg", s:bg1])
call s:hl("PmenuSbar", ["guibg", s:bg1])
call s:hl("PmenuThumb", ["guibg", s:bg2])
call s:hl("Visual", ["guibg", s:visual_bg])
call s:hl("VisualNOS", ["guibg", s:visual_bg])
call s:hl("Search", ["guifg", s:bg0, "guibg", s:green])
call s:hl("IncSearch", ["guifg", s:bg0, "guibg", s:yellow])
call s:hl("CurSearch", ["guifg", s:bg0, "guibg", s:yellow])
call s:hl("MatchParen", ["guifg", s:yellow, "bold"])
call s:hl("NonText", ["guifg", s:bg2])
call s:hl("SpecialKey", ["guifg", s:muted])
call s:hl("Whitespace", ["guifg", s:bg2])
call s:hl("Title", ["guifg", s:green, "bold"])
call s:hl("Directory", ["guifg", s:green])
call s:hl("ErrorMsg", ["guifg", s:red_br])
call s:hl("WarningMsg", ["guifg", s:yellow])
call s:hl("MoreMsg", ["guifg", s:green])
call s:hl("Question", ["guifg", s:green])
call s:hl("ModeMsg", ["guifg", s:fg, "bold"])
call s:hl("Error", ["guifg", s:red_br])
call s:hl("Todo", ["guifg", s:bg0, "guibg", s:yellow, "bold"])
call s:hl("QuickFixLine", ["guibg", s:bg1])
call s:hl("qfFileName", ["guifg", s:green])
call s:hl("qfLineNr", ["guifg", s:muted])
call s:hl("Conceal", ["guifg", s:muted])
call s:hl("Added", ["guifg", s:green_br])
call s:hl("Removed", ["guifg", s:red_br])
call s:hl("Changed", ["guifg", s:blue_br])

" ── Diff ───────────────────────────────────────────────────────────────
call s:hl("DiffAdd", ["guifg", s:green_br, "guibg", s:diff_add_bg])
call s:hl("DiffChange", ["guifg", s:blue_br, "guibg", s:diff_change_bg])
call s:hl("DiffDelete", ["guifg", s:red, "guibg", s:diff_delete_bg])
call s:hl("DiffText", ["guifg", s:bg0, "guibg", s:blue])

" ── Classic syntax ─────────────────────────────────────────────────────
call s:hl("Comment", ["guifg", s:muted, "italic"])
call s:hl("Constant", ["guifg", s:yellow])
call s:hl("String", ["guifg", s:green_br])
call s:hl("Character", ["guifg", s:green_br])
call s:hl("Number", ["guifg", s:yellow])
call s:hl("Boolean", ["guifg", s:yellow])
call s:hl("Float", ["guifg", s:yellow])
call s:hl("Identifier", ["guifg", s:fg])
call s:hl("Function", ["guifg", s:blue])
call s:hl("Statement", ["guifg", s:magenta])
call s:hl("Conditional", ["guifg", s:magenta])
call s:hl("Repeat", ["guifg", s:magenta])
call s:hl("Label", ["guifg", s:magenta])
call s:hl("Operator", ["guifg", s:cyan])
call s:hl("Keyword", ["guifg", s:magenta])
call s:hl("Exception", ["guifg", s:magenta])
call s:hl("PreProc", ["guifg", s:cyan])
call s:hl("Include", ["guifg", s:magenta])
call s:hl("Define", ["guifg", s:magenta])
call s:hl("Macro", ["guifg", s:cyan])
call s:hl("PreCondit", ["guifg", s:cyan])
call s:hl("Type", ["guifg", s:yellow])
call s:hl("StorageClass", ["guifg", s:magenta])
call s:hl("Structure", ["guifg", s:yellow])
call s:hl("Typedef", ["guifg", s:yellow])
call s:hl("Special", ["guifg", s:cyan_br])
call s:hl("SpecialChar", ["guifg", s:yellow])
call s:hl("Tag", ["guifg", s:green])
call s:hl("Delimiter", ["guifg", s:fg])
call s:hl("SpecialComment", ["guifg", s:muted, "italic"])
call s:hl("Debug", ["guifg", s:red])
call s:hl("Underlined", ["underline"])
call s:hl("Bold", ["bold"])
call s:hl("Italic", ["italic"])

" ── Vim-only groups (no void.lua counterpart) ──────────────────────
" Vim exposes a handful of highlight groups that Neovim does not. Their
" built-in defaults clash with the void palette (SpellBad underlines in a
" pure "Red", WildMenu uses cterm color 0, ...), so set them here from the
" same palette. Every color is one already defined above.
call s:hl("EndOfBuffer", ["guifg", s:bg1])
call s:hl("WildMenu", ["linksto", "PmenuSel"])
call s:hl("MsgSeparator", ["guifg", s:muted, "guibg", s:bg0])
call s:hl("StatusLineTerm", ["linksto", "StatusLine"])
call s:hl("StatusLineTermNC", ["linksto", "StatusLineNC"])
call s:hl("LineNrAbove", ["guifg", s:muted])
call s:hl("LineNrBelow", ["guifg", s:muted])
call s:hl("CursorLineSign", ["guibg", s:bg1])
call s:hl("TermCursor", ["linksto", "Cursor"])
call s:hl("CursorIM", ["linksto", "Cursor"])
call s:hl("Substitute", ["guifg", s:bg0, "guibg", s:red])
call s:hl("SpellBad", ["guisp", s:red, "undercurl"])
call s:hl("SpellCap", ["guisp", s:yellow, "undercurl"])
call s:hl("SpellLocal", ["guisp", s:cyan, "undercurl"])
call s:hl("SpellRare", ["guisp", s:magenta, "undercurl"])

" ── Terminal palette (matches the ANSI 0–15 block in ~/.colors) ────────
let g:terminal_color_0 = s:bg0
let g:terminal_color_1 = s:red
let g:terminal_color_2 = s:green
let g:terminal_color_3 = s:yellow
let g:terminal_color_4 = s:blue
let g:terminal_color_5 = s:magenta
let g:terminal_color_6 = s:cyan
let g:terminal_color_7 = s:fg
let g:terminal_color_8 = s:muted
let g:terminal_color_9 = s:red_br
let g:terminal_color_10 = s:green_br
let g:terminal_color_11 = s:yellow_br
let g:terminal_color_12 = s:blue_br
let g:terminal_color_13 = s:magenta_br
let g:terminal_color_14 = s:cyan_br
let g:terminal_color_15 = s:white
