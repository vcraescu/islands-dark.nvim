; extends

; The printf parser reads the Go verbs "%w" and "%t" as C size prefixes.
; It then includes the text up to the next letter in the same format node.
((format
  (size) @_size
  (type) @string) @_format
  (#any-of? @_size "w" "t")
  (#lua-match? @_format "^%%[wt][^%w]")
  (#set! priority 101))

((format
  (size) @_size
  (ERROR) @string) @_format
  (#any-of? @_size "w" "t")
  (#lua-match? @_format "^%%[wt][^%w]")
  (#set! priority 101))

; A second verb after "%w" or "%t", as in "%w: %s"
((format
  (size) @_size
  (type) @character) @_format
  (#any-of? @_size "w" "t")
  (#lua-match? @_format "^%%[wt][^%w].*%%%a$")
  (#set! priority 102))

((ERROR
  "%" @character .)
  (#set! priority 102))

; More than one "%w" or "%t", as in "%w: %t"
(ERROR
  "%" @character
  .
  (size) @character @_size
  (#any-of? @_size "w" "t"))
