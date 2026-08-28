; extends

; Highlight imported bindings with a dedicated capture (@variable.import).
; priority 200 keeps it above LSP semantic tokens (default 125) so the
; import name stays this color even when tsserver would repaint it.

; import { a, b } from "..."
((import_specifier
  name: (identifier) @variable.import)
 (#set! priority 200))

; import { a as b } from "..."   -> the local alias
((import_specifier
  alias: (identifier) @variable.import)
 (#set! priority 200))

; import x from "..."
((import_clause
  (identifier) @variable.import)
 (#set! priority 200))

; import * as ns from "..."
((namespace_import
  (identifier) @variable.import)
 (#set! priority 200))
