require("lazydev").setup()
return {
	cmd = { 'lua-language-server' },
	filetypes = { 'lua' },
	root_markers = { '.git', 'flake.nix' },
}
