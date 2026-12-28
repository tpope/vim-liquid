" Run from the repository root with Vim -Nu NONE -i NONE -n -es -S this file.
set runtimepath^=.
filetype plugin indent on

for s:marker in ['-', '*', '+', '1.']
  enew!
  setfiletype liquid.markdown
  setlocal textwidth=25 expandtab
  call setline(1, s:marker . ' Alpha bravo charlie delta echo foxtrot golf hotel india.')
  normal! gqq
  let s:expected = s:marker ==# '1.'
        \ ? ['1. Alpha bravo charlie', '   delta echo foxtrot', '   golf hotel india.']
        \ : [s:marker . ' Alpha bravo charlie', '  delta echo foxtrot golf', '  hotel india.']
  call assert_equal(s:expected, getline(1, '$'), s:marker)
endfor

enew!
setfiletype liquid.markdown
setlocal shiftwidth=2 expandtab
call setline(1, ['{% if visible %}', 'Text', '{% endif %}'])
normal! gg=G
call assert_equal(['{% if visible %}', '  Text', '{% endif %}'], getline(1, '$'))

if !empty(v:errors)
  for s:error in v:errors
    echomsg s:error
  endfor
  cquit
endif
qall!
