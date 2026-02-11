" Fireslime Colorscheme - Visual Highlight Test
" Usage: Open in Vim, then run :source %
"
" This creates a scratch buffer showing every highlight group
" defined in fireslime.vim with labeled sample text.

function! s:Pad(str, width)
  return a:str . repeat(' ', a:width - len(a:str))
endfunction

function! FireslimeColorTest()
  enew
  setlocal buftype=nofile bufhidden=wipe noswapfile nowrap
  setlocal nonumber norelativenumber signcolumn=no
  silent file [Fireslime\ Colorscheme\ Test]

  let groups = []

  " ── UI Highlights ──
  call add(groups, {'section': 'UI HIGHLIGHTS'})
  call add(groups, {'name': 'Normal',       'color': 'fg=#ccbb59  bg=#350e01', 'sample': 'The quick brown fox jumps over the lazy dog'})
  call add(groups, {'name': 'Cursor',       'color': 'fg=#350e01  bg=#ccbb59', 'sample': 'Block cursor appearance'})
  call add(groups, {'name': 'CursorLine',   'color': 'bg=#452115',             'sample': 'Current line background highlight'})
  call add(groups, {'name': 'CursorColumn', 'color': 'bg=#452115',             'sample': 'Current column background highlight'})
  call add(groups, {'name': 'ColorColumn',  'color': 'bg=#452115',             'sample': 'Color column (e.g. textwidth marker)'})
  call add(groups, {'name': 'LineNr',       'color': 'fg=#b2a34e  bg=#452115', 'sample': ' 42  Line number in the gutter'})
  call add(groups, {'name': 'VertSplit',    'color': 'fg=#b2a34e  bg=#55352a', 'sample': '│ Vertical split divider'})
  call add(groups, {'name': 'MatchParen',   'color': 'fg=#f8c100  bg=#55352a  bold', 'sample': '( matching ) parentheses'})
  call add(groups, {'name': 'StatusLine',   'color': 'fg=#b2a34e  bg=#55352a', 'sample': '[No Name] [+]   1,1   All'})
  call add(groups, {'name': 'Pmenu',        'color': 'fg=#ccbb59  bg=#452115', 'sample': 'Popup menu item (unselected)'})
  call add(groups, {'name': 'PmenuSel',     'color': 'bg=#55352a',             'sample': 'Popup menu item (SELECTED) ← can you tell the difference?'})
  call add(groups, {'name': 'IncSearch',    'color': 'fg=#350e01  bg=#ed6840', 'sample': 'Incremental search match'})
  call add(groups, {'name': 'Search',       'color': 'underline only!',        'sample': 'Search result highlight ← is this visible enough?'})
  call add(groups, {'name': 'Directory',    'color': 'fg=#c54600',             'sample': 'my_directory/'})
  call add(groups, {'name': 'Folded',       'color': 'fg=#4e440a  bg=#350e01', 'sample': '+-- 42 lines folded ---  ← can you read this?'})
  call add(groups, {'name': 'NonText',      'color': 'fg=#65483e  bg=#452115', 'sample': '~ ~ ~ (empty lines beyond buffer)'})
  call add(groups, {'name': 'SpecialKey',   'color': 'fg=#b2a34e  bg=#452115', 'sample': '^I  (displayed for tabs, etc.)'})
  call add(groups, {'name': 'Visual',       'color': '(NOT DEFINED!)',         'sample': 'Visual selection ← using Vim default, may clash!'})

  " ── Diff Highlights ──
  call add(groups, {'section': 'DIFF HIGHLIGHTS'})
  call add(groups, {'name': 'DiffAdd',    'color': 'fg=#000000  bg=#a8b878', 'sample': '+ This line was added'})
  call add(groups, {'name': 'DiffDelete', 'color': 'fg=#000000  bg=#c97a6a', 'sample': '- This line was deleted'})
  call add(groups, {'name': 'DiffChange', 'color': 'bg=#452115',             'sample': '~ This line was changed'})
  call add(groups, {'name': 'DiffText',   'color': 'fg=#000000  bg=#d4a040', 'sample': 'The specific changed text within a DiffChange line'})

  " ── Messages ──
  call add(groups, {'section': 'MESSAGES'})
  call add(groups, {'name': 'ErrorMsg',   'color': 'fg=#ff0000  bg=#452115', 'sample': 'E492: Not an editor command: asdf'})
  call add(groups, {'name': 'WarningMsg', 'color': 'fg=#350e01  bg=#f8c100', 'sample': 'W10: Warning: Changing a readonly file'})
  call add(groups, {'name': 'Title',      'color': 'fg=#ccbb59  bold',       'sample': 'Title / Header Text'})

  " ── Syntax Highlights ──
  call add(groups, {'section': 'SYNTAX HIGHLIGHTS (General)'})
  call add(groups, {'name': 'Comment',      'color': 'fg=#595859',             'sample': '# This is a comment - can you read it easily?'})
  call add(groups, {'name': 'Keyword',      'color': 'fg=#ed6840  bold',       'sample': 'if else end while for do return'})
  call add(groups, {'name': 'Conditional',  'color': 'fg=#ed6840',             'sample': 'if elsif else unless case when'})
  call add(groups, {'name': 'Statement',    'color': 'fg=#ed6840',             'sample': 'return break next yield'})
  call add(groups, {'name': 'Define',       'color': 'fg=#ed6840',             'sample': 'def class module'})
  call add(groups, {'name': 'PreProc',      'color': 'fg=#ed6840',             'sample': '#include #define #ifdef'})
  call add(groups, {'name': 'Function',     'color': 'fg=#c40000',             'sample': 'my_function()  ← is this readable?'})
  call add(groups, {'name': 'Identifier',   'color': 'fg=#c93938  italic',     'sample': 'identifier_name'})
  call add(groups, {'name': 'Type',         'color': 'fg=#c93938',             'sample': 'String Integer Array Hash MyClass'})
  call add(groups, {'name': 'StorageClass', 'color': 'fg=#c93938  italic',     'sample': 'static const volatile'})
  call add(groups, {'name': 'String',       'color': 'fg=#bc9210',             'sample': '"Hello, World!" ''single quoted'''})
  call add(groups, {'name': 'Number',       'color': 'fg=#c54600',             'sample': '42 3.14 0xFF 0b1010'})
  call add(groups, {'name': 'Float',        'color': 'fg=#c54600',             'sample': '3.14159 2.718 1.0e10'})
  call add(groups, {'name': 'Boolean',      'color': 'fg=#c54600',             'sample': 'true false'})
  call add(groups, {'name': 'Constant',     'color': 'fg=#c54600',             'sample': 'CONSTANT_VALUE MY_CONST'})
  call add(groups, {'name': 'Character',    'color': 'fg=#c54600',             'sample': '''a'' ''\n'' ''\t'''})
  call add(groups, {'name': 'Label',        'color': 'fg=#fcdb00',             'sample': 'label_name:'})
  call add(groups, {'name': 'Tag',          'color': 'fg=#ed6840',             'sample': '<tag> </tag>'})
  call add(groups, {'name': 'Special',      'color': 'fg=#ccbb59',             'sample': 'Special characters and tokens'})
  call add(groups, {'name': 'Operater',     'color': 'fg=#ed6840',             'sample': '+ - * / = == != < > <= >='})
  call add(groups, {'name': 'Todo',         'color': 'fg=#f8c100  bg=#452115  bold', 'sample': 'TODO: FIXME: HACK: XXX:'})
  call add(groups, {'name': 'Underlined',   'color': 'underline',              'sample': 'Underlined text (e.g. links)'})

  " ── Language-Specific ──
  call add(groups, {'section': 'RUBY-SPECIFIC'})
  call add(groups, {'name': 'rubyAttribute',             'color': 'fg=#910c08',          'sample': 'attr_accessor attr_reader  ← VERY hard to read?'})
  call add(groups, {'name': 'rubyLocalVariableOrMethod', 'color': 'fg=#fcdb00',          'sample': 'local_var some_method'})
  call add(groups, {'name': 'rubyGlobalVariable',        'color': 'fg=#fcdb00  italic',  'sample': '$global_variable $stdout $LOAD_PATH'})
  call add(groups, {'name': 'rubyInstanceVariable',      'color': 'fg=#fcdb00',          'sample': '@instance_variable @name @id'})
  call add(groups, {'name': 'rubyKeyword',               'color': 'fg=#ed6840',          'sample': 'def end class module do begin rescue'})
  call add(groups, {'name': 'rubyKeywordAsMethod',       'color': 'fg=#ed6840  bold',    'sample': 'puts require raise'})
  call add(groups, {'name': 'rubyClass',                 'color': 'fg=#ed6840  bold',    'sample': 'class MyClass < BaseClass'})
  call add(groups, {'name': 'rubyClassDeclaration',      'color': 'fg=#ed6840  bold',    'sample': 'class module'})
  call add(groups, {'name': 'rubyNumber',                'color': 'fg=#c54600',          'sample': '42 0xFF 1_000_000'})

  call add(groups, {'section': 'JAVASCRIPT-SPECIFIC'})
  call add(groups, {'name': 'jsBuiltins',       'color': 'fg=#910c08',       'sample': 'parseInt parseFloat isNaN  ← VERY hard to read?'})
  call add(groups, {'name': 'jsFunction',       'color': 'fg=#ed6840  bold', 'sample': 'function'})
  call add(groups, {'name': 'jsGlobalObjects',  'color': 'fg=#c93938',       'sample': 'Array Object Math JSON Promise'})
  call add(groups, {'name': 'jsAssignmentExps', 'color': 'fg=#fcdb00',       'sample': 'const x = 42; let y = "hello"'})

  call add(groups, {'section': 'PYTHON-SPECIFIC'})
  call add(groups, {'name': 'pythonBuiltinFunc', 'color': 'fg=#910c08', 'sample': 'print() len() range() map()  ← VERY hard to read?'})

  call add(groups, {'section': 'GO-SPECIFIC'})
  call add(groups, {'name': 'goBuiltins', 'color': 'fg=#910c08', 'sample': 'make() len() cap() append()  ← VERY hard to read?'})

  call add(groups, {'section': 'HTML-SPECIFIC'})
  call add(groups, {'name': 'htmlLink',           'color': 'fg=#fcdb00  underline', 'sample': 'https://example.com clickable link'})
  call add(groups, {'name': 'htmlStatement',      'color': 'fg=#ed6840',            'sample': '<div> <span> <p> <a>'})
  call add(groups, {'name': 'htmlSpecialTagName', 'color': 'fg=#ed6840',            'sample': '<script> <style> <body> <head>'})

  call add(groups, {'section': 'MARKDOWN-SPECIFIC'})
  call add(groups, {'name': 'mkdCode', 'color': 'fg=#910c08', 'sample': '`inline_code`  ← VERY hard to read?'})

  " ── Write to buffer ──
  let line_num = 1
  let hi_regions = []

  for item in groups
    if has_key(item, 'section')
      if line_num > 1
        call setline(line_num, '')
        let line_num += 1
      endif
      let header = '═══ ' . item.section . ' ' . repeat('═', 60 - len(item.section))
      call setline(line_num, header)
      let line_num += 1
      call setline(line_num, '')
      let line_num += 1
    else
      let name_col = s:Pad(item.name, 30)
      let color_col = s:Pad('[' . item.color . ']', 28)
      let line_text = '  ' . name_col . color_col . item.sample
      call setline(line_num, line_text)
      call add(hi_regions, {'line': line_num, 'group': item.name, 'col': 61, 'len': len(item.sample)})
      let line_num += 1
    endif
  endfor

  " Add instructions at the bottom
  call setline(line_num, '')
  let line_num += 1
  call setline(line_num, repeat('═', 70))
  let line_num += 1
  call setline(line_num, '  TIPS:')
  let line_num += 1
  call setline(line_num, '  - Sample text on the right uses the ACTUAL highlight group')
  let line_num += 1
  call setline(line_num, '  - Look for text that is hard to read against the background')
  let line_num += 1
  call setline(line_num, '  - Search for something (/test) to check Search highlight')
  let line_num += 1
  call setline(line_num, '  - Select text with Visual mode (v) to check Visual highlight')
  let line_num += 1
  call setline(line_num, '  - Groups marked "NOT DEFINED" fall back to Vim defaults')
  let line_num += 1
  call setline(line_num, '')
  let line_num += 1
  call setline(line_num, '  Also open the test files for real syntax highlighting:')
  let line_num += 1
  call setline(line_num, '    :e test/showcase.rb    (Ruby)')
  let line_num += 1
  call setline(line_num, '    :e test/showcase.js    (JavaScript)')
  let line_num += 1
  call setline(line_num, '    :e test/showcase.py    (Python)')
  let line_num += 1
  call setline(line_num, '    :e test/showcase.html  (HTML)')
  let line_num += 1
  call setline(line_num, '    :e test/showcase.md    (Markdown)')

  " ── Apply highlights to sample text ──
  for region in hi_regions
    " Check if the highlight group actually exists before applying
    if hlexists(region.group)
      call matchaddpos(region.group, [[region.line, region.col, region.len]])
    endif
  endfor

  " Make buffer read-only
  setlocal nomodifiable

  " Go to top
  normal! gg

  echo "Fireslime colorscheme test loaded. Scroll through to check contrast."
endfunction

command! FireslimeTest call FireslimeColorTest()

" Auto-run when sourced
call FireslimeColorTest()
