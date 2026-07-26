return {
  cmd = { 'R', '--slave', '-e', 'languageserver::run()' },
  filetypes = { 'r', 'rmd' },
  root_markers = { 'flake.nix', '.git' },
}
