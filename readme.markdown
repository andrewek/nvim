# Andrew's Basic Neovim Setup

## Directions:

Clone it (or don't!) into `~/.config/nvim` (or clone it elsewhere and make a symlink)

Next, open up Neovim.

It should install packages for you automatically via Lazy

Otherwise, check out `lua/config/lazy.lua` for other plugins which you can add
or remove at will. We're using [`lazy.nvim` as the package
manager](https://github.com/folke/lazy.nvim). You can use `:Lazy` to open the manager.

If you don't want GitHub Copilot (no shame there!), delete lines 12-18 of
`init.lua`. Or just let it be there and don't use it.

## Useful-ish Keyboard Commands

### Copilot
- `:Copilot setup` to do initial auth
- `:Copilot help` to see help, manual, etc. Lots of good commands here
- `:Copilot enable` / `:Copilot disable`
- `CTRL-J` to accept Copilot's suggestion wholesale (this is `TAB` normally)
- `CTRL-K` to accept just the first line

### Copilot Chat

[Docs](https://github.com/CopilotC-Nvim/CopilotChat.nvim)

- `:CopilotChat` to open Copilot Chat

See docs above for more info.

### Other Commands Not Baked into Vim

- `space` is the leader key. 
- `space-space` will open up the fuzzy file finder
- `space/` (space-slash) will open up RipGrep
- `--` will open Oil for file tree nav
- `gcc` (normal mode) will comment out the current line. `gc` in visual mode
  (with lines selected) will comment out all lines
