" ZON (build.zig.zon): 4-space indentation, matching `zig init` output.
"
" The `zon` filetype has no ftplugin of its own; this after/ file supplies
" the indent rule so `>>` matches the style Zig writes.
call void#SetIndent(4)
