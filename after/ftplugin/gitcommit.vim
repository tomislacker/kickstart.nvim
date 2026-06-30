" Conventional commits syntax highlighting
" Highlights the structure of conventional commit messages

" Type: feat, fix, refactor, perf, test, docs, style, chore, ci, revert
syntax match ccType "^\(feat\|fix\|refactor\|perf\|test\|docs\|style\|chore\|ci\|revert\)"
      \ nextgroup=ccScope,ccBreaking,ccColon skipwhite

" Scope: optional text in parentheses
syntax match ccScope "([^)]*)"
      \ contained nextgroup=ccBreaking,ccColon skipwhite

" Breaking change indicator: ! after scope or type
syntax match ccBreaking "!"
      \ contained nextgroup=ccColon skipwhite

" Colon separator
syntax match ccColon ":"
      \ contained nextgroup=ccDescription skipwhite

" Description: everything after colon on first line
syntax match ccDescription ".*$"
      \ contained

" BREAKING CHANGE footer
syntax match ccBreakingFooter "^BREAKING CHANGE:"
      \ nextgroup=ccBreakingBody skipwhite
syntax match ccBreakingBody ".*$"
      \ contained

" Color scheme mappings
highlight default link ccType Statement
highlight default link ccScope Function
highlight default link ccBreaking Error
highlight default link ccColon Normal
highlight default link ccDescription Normal
highlight default link ccBreakingFooter Error
highlight default link ccBreakingBody Normal
