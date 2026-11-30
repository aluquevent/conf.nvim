# Neovim Cheatsheet

## Navigation

```
gd          → go to definition (where function is written)
gD          → go to declaration (the .hpp prototype)
gI          → go to implementation
gr          → find all references to symbol under cursor
gf          → jump to file under cursor (#include lines)
K           → hover docs (full signature + description)
<leader>ch  → switch .cpp <> .hpp (clangd only)
<C-o>       → jump back (after any gd/gf/gr)
<C-i>       → jump forward
```

## Fuzzy Find (fzf-lua)

```
<leader>ff  → find files in project
<leader>fg  → live grep (search text in all files)
<leader>fw  → grep word under cursor
<leader>/   → live grep current buffer only
<leader>fo  → recent files
<leader>fd  → diagnostics (errors/warnings list)
<leader>ds  → document symbols (functions/classes in file)
<leader>ws  → workspace symbols (across all files)
<leader>fp  → switch between projects
<leader><leader> → open buffers list
```

## Buffers & Windows

```
<Tab>       → next buffer
<S-Tab>     → previous buffer
<leader>x   → close buffer
<leader><leader> → fuzzy pick buffer (FASTEST way)

<leader>v   → split vertical
<leader>h   → split horizontal
<C-h/j/k/l> → move between splits
<leader>xs  → close split
```

## Code Actions

```
<leader>ca  → code action (fix suggestions)
<leader>cr  → rename symbol everywhere
<leader>mp  → format file (clang-format/stylua)
<leader>k   → signature help (function args)
gl          → show diagnostic in float
<leader>th  → toggle inlay hints
```

## Fast Movement (flash.nvim)

```
s           → flash jump: type 2 chars, pick label
S           → treesitter select: visually select by syntax node
```

## Code Structure

```
<leader>o   → toggle code outline (aerial)
[a / ]a     → jump between symbols in outline
<Enter>     → expand treesitter selection
<Backspace> → shrink treesitter selection
```

## Text Objects (visual/operator mode)

```
vaf         → select around function
vif         → select inner function
vac         → select around class
vic         → select inner class
<leader>a   → swap parameter with next
<leader>A   → swap parameter with previous
```

## File Management

```
-           → open Oil file browser (floating)
<C-s>       → save
<C-q>       → quit
<F1>        → 42 header
```
