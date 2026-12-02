# ble.sh settings (loaded by ble.sh itself)

# Tab does what Right does: takes the gray suggestion when one is showing (cursor at the end); with no
# suggestion it completes as usual. Right, End, Ctrl+F also take it; Alt+Right takes one word.
# the Tab key arrives as C-i; TAB is ble.sh's other name for it (both are bound, as in ble.sh's own defaults)
ble-bind -m auto_complete -f C-i 'auto_complete/@end insert'
ble-bind -m auto_complete -f TAB 'auto_complete/@end insert'

# Up/Down: earlier commands containing what's typed (fish's history search); on an empty line, plain history.
# Up/Down keep stepping through matches, Enter runs the shown command, any other key goes back to editing.
ble-bind -m emacs -f up   'history-search-backward substr:empty=history-move:hide-status:point=end'
ble-bind -m emacs -f down 'history-search-forward substr:empty=history-move:hide-status:point=end'
ble-bind -m nsearch -f RET nsearch/accept-line
ble-bind -m nsearch -f C-m nsearch/accept-line

# Colors: terminal palette numbers, so they follow the matugen Ghostty theme
# (4 primary, 5 secondary, 6 tertiary, 7 text, 8 dim; 1 red stays fixed for errors)
ble-face -s command_builtin   fg=4
ble-face -s command_alias     fg=4
ble-face -s command_function  fg=4
ble-face -s command_file      fg=4
ble-face -s command_keyword   fg=5,bold
ble-face -s command_directory fg=5,underline
ble-face -s filename_directory fg=5,underline
ble-face -s syntax_quoted     fg=6
ble-face -s syntax_quotation  fg=6,bold
ble-face -s syntax_varname    fg=6
ble-face -s syntax_param_expansion fg=6
ble-face -s syntax_comment    fg=8
ble-face -s syntax_error      fg=1,bold
ble-face -s auto_complete     fg=8
