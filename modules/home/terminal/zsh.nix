{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initExtra = ''
      # Noctalia-inspired aesthetic prompt
      PROMPT="%F{cba6f7}╭─%F{89b4fa}%n%f@%F{89b4fa}%m%f %F{a6e3a1}%~%f
%F{cba6f7}╰─%F{f38ba8}λ%f "
    '';
  };
}
