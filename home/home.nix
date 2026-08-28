

{ pkgs, dotfiles, ... }:


 {
   home.stateVersion = "26.05";

   home.packages = with pkgs; [
     gcc
     clang-tools
     lua-language-server
     rust-analyzer
     cargo
     gnumake
     just
     ruff
     basedpyright
     gdb
     tree-sitter
     neovim
     tmux
     zsh
     starship
     btop
     yazi
     fzf
     ripgrep
     fd
     eza
     zoxide
    ];

    programs.git.enable = true;


    xdg.configFile = {
      "nvim".source = "${dotfiles}/.config/nvim";
      "tmux".source = "${dotfiles}/.config/tmux";
      "starship.toml".source = "${dotfiles}/.config/starship.toml";
      "yazi".source = "${dotfiles}/.config/yazi";

    };

    home.file = {
      ".zshrc".source = "${dotfiles}/.zshrc";
      ".zprofile".source = "${dotfiles}/.zprofile";
      ".zshrc.d".source = "${dotfiles}/.zshrc.d";
    };

 }
