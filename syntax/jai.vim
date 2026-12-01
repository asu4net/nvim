" Avoid loading twice if syntax is already set
if exists("b:current_syntax")
  finish
endif

" 1. Exact words (Keywords, types, booleans)
syntax keyword jaiKeyword if else while for return struct enum #run ifx then inline continue break xx in out using defer
syntax keyword jaiType int float string bool void s8 s16 s32 s64 u8 u16 u32 u64 float32 float64 vec2 vec4 vec3
syntax keyword jaiBoolean true false null

" 2. Patterns using Regex (Numbers, function calls, operators)
syntax match jaiNumber "\<\d\+\>"
syntax match jaiComment "//.*$"

" 3. Start-to-end blocks (Strings, multiline comments)
syntax match jaiKeyword "#[a-zA-Z_][a-zA-Z0-9_]*\>"
syntax region jaiString start=/"/ skip=/\\"/ end=/"/
syntax region jaiBlockComment start="/\*" end="\*/"

" 4. Link your custom groups to standard Neovim highlight groups
highlight default link jaiKeyword Keyword
highlight default link jaiType Type
highlight default link jaiBoolean Boolean
highlight default link jaiNumber Number
highlight default link jaiComment Comment
highlight default link jaiString String
highlight default link jaiBlockComment Comment

let b:current_syntax = "jai"
