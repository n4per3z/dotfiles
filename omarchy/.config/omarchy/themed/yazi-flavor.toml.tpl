# Generated for Yazi by Omarchy's theme template renderer.

[mgr]
cwd = { fg = "{{ accent }}" }
find_keyword = { fg = "{{ yellow }}", bold = true, italic = true, underline = true }
find_position = { fg = "{{ magenta }}", bg = "reset", bold = true, italic = true }
marker_copied = { fg = "{{ green }}", bg = "{{ green }}" }
marker_cut = { fg = "{{ red }}", bg = "{{ red }}" }
marker_marked = { fg = "{{ cyan }}", bg = "{{ cyan }}" }
marker_selected = { fg = "{{ yellow }}", bg = "{{ yellow }}" }
count_copied = { fg = "{{ background }}", bg = "{{ green }}" }
count_cut = { fg = "{{ background }}", bg = "{{ red }}" }
count_selected = { fg = "{{ background }}", bg = "{{ yellow }}" }
border_style = { fg = "{{ muted }}" }

[tabs]
active = { fg = "{{ background }}", bg = "{{ accent }}", bold = true }
inactive = { fg = "{{ accent }}", bg = "{{ color0 }}" }

[mode]
normal_main = { fg = "{{ background }}", bg = "{{ accent }}", bold = true }
normal_alt = { fg = "{{ accent }}", bg = "{{ color0 }}" }
select_main = { fg = "{{ background }}", bg = "{{ cyan }}", bold = true }
select_alt = { fg = "{{ cyan }}", bg = "{{ color0 }}" }
unset_main = { fg = "{{ background }}", bg = "{{ red }}", bold = true }
unset_alt = { fg = "{{ red }}", bg = "{{ color0 }}" }

[status]
perm_sep = { fg = "{{ muted }}" }
perm_type = { fg = "{{ accent }}" }
perm_read = { fg = "{{ yellow }}" }
perm_write = { fg = "{{ red }}" }
perm_exec = { fg = "{{ green }}" }
progress_label = { fg = "{{ foreground }}", bold = true }
progress_normal = { fg = "{{ green }}", bg = "{{ color8 }}" }
progress_error = { fg = "{{ yellow }}", bg = "{{ red }}" }

[pick]
border = { fg = "{{ accent }}" }
active = { fg = "{{ magenta }}", bold = true }
inactive = {}

[input]
border = { fg = "{{ accent }}" }
title = {}
value = {}
selected = { reversed = true }

[cmp]
border = { fg = "{{ accent }}" }

[icon]
prepend_conds = [
  { if = "dir", text = "", fg = "{{ accent }}" },
]
