;; extends

; awk '<program>' - Inject AWK for the single-quoted program; double-quoted
; arguments, such as -v values, stay bash
((command
  name: (command_name) @_command
  argument: (raw_string) @injection.content)
  (#any-of? @_command "awk" "gawk" "mawk" "nawk")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "awk"))
