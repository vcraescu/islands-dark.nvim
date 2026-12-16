; extends

; The printf parser reads the Go verb "%w" as a C size prefix.
; It then includes the text up to the next letter in the same format node.
((format
  (size) @_size
  (type) @string) @_format
  (#eq? @_size "w")
  (#lua-match? @_format "^%%w[^%w]")
  (#set! priority 101))

((format
  (size) @_size
  (ERROR) @string) @_format
  (#eq? @_size "w")
  (#lua-match? @_format "^%%w[^%w]")
  (#set! priority 101))

; A second verb after "%w", as in "%w: %s"
((format
  (size) @_size
  (type) @character) @_format
  (#eq? @_size "w")
  (#lua-match? @_format "^%%w[^%w].*%%%a$")
  (#set! priority 102))

((ERROR
  "%" @character .)
  (#set! priority 102))

; More than one "%w", as in "%w: %w"
(ERROR
  "%" @character
  .
  (size) @character @_size
  (#eq? @_size "w"))
