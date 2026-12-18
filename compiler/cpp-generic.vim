" Vim compiler file that handles all major compilers (Clang, GCC, clang-cl, MSVC)
" NOTE: The patterns with a column must stay before the ones without, otherwise the column can be
" parsed as the line number.

                       " clang-cl: file(line,col): error: msg
CompilerSet errorformat=%f(%l\\,%c):\ %trror:\ %m,
                       \%f(%l\\,%c):\ fatal\ %trror:\ %m,
                       \%f(%l\\,%c):\ %tarning:\ %m,
                       \%f(%l\\,%c):\ %tote:\ %m,
                       "\ MSVC: file(line[,col]): error C1234: msg
                       \%f(%l\\,%c):\ %trror\ %m,
                       \%f(%l\\,%c):\ fatal\ %trror\ %m,
                       \%f(%l\\,%c):\ %tarning\ %m,
                       \%f(%l):\ %trror\ %m,
                       \%f(%l):\ fatal\ %trror\ %m,
                       \%f(%l):\ %tarning\ %m,
                       \%f(%l):\ %tote:\ %m,
                       "\ GCC/Clang: file:line:col: error: msg
                       \%f:%l:%c:\ %trror:\ %m,
                       \%f:%l:%c:\ fatal\ %trror:\ %m,
                       \%f:%l:%c:\ %tarning:\ %m,
                       \%f:%l:%c:\ %tote:\ %m,
                       "\ GCC without column: file:line: error: msg
                       \%f:%l:\ %trror:\ %m,
                       \%f:%l:\ fatal\ %trror:\ %m,
                       \%f:%l:\ %tarning:\ %m,
                       \%f:%l:\ %tote:\ %m,
                       "\ MSVC link.exe: foo.obj : error LNK2019: msg
                       \%.%#\ :\ fatal\ %trror\ LNK%n:\ %m,
                       \%.%#\ :\ %trror\ LNK%n:\ %m,
                       "\ GNU ld: ld: file.cpp:12: undefined reference to `foo'
                       \%.%#ld%.%#:\ %f:%l:\ %m,
                       "\ GNU ld without debug info: file.cpp:(.text+0x10): msg
                       \%f:(%.%#):\ %m,
                       "\ lld, lld-link, clang++, collect2: tool: error: msg
                       \%.%#:\ %trror:\ %m,
                       \%-G%.%#
let g:current_compiler = 'cpp-generic'
