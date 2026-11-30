if exists("current_compiler")
	finish
endif
let current_compiler = "oxlint"

" TODO if oxlint isn't executable fallback to npx

CompilerSet makeprg=oxlint\ -f\ unix
" The %-G parts ignore empty lines and `x problems` lines
CompilerSet errorformat=
			\%-G,
			\%-G%\\d%\\+\ problem%.%#,
			\%f:%l:%c:\ %m

