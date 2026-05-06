{ config, pkgs, ... }:

{
  programs.wofi = {
    enable = true;
    settings = {
      allow_images = true;
      allow_markup = true;
      width = 500;
      height = 400;
      show = "drun";
      prompt = "Search...";
      normal_window = true;
      layer = "top";
      term = "kitty";
    };
    style = ''
      window {
          margin: 0px;
          border: 2px solid #cba6f7;
          background-color: rgba(30, 30, 46, 0.9);
          border-radius: 12px;
          font-family: "Fira Code", "Nerdfonts", monospace;
          font-size: 16px;
      }

      #input {
          margin: 15px;
          border: 2px solid #313244;
          color: #cdd6f4;
          background-color: #181825;
          padding: 10px;
          border-radius: 8px;
      }

      #input:focus {
          border: 2px solid #cba6f7;
          outline: none;
      }

      #inner-box {
          margin: 5px;
          border: none;
          background-color: transparent;
      }

      #outer-box {
          margin: 5px;
          border: none;
          background-color: transparent;
      }

      #scroll {
          margin: 0px;
          border: none;
      }

      #text {
          margin: 5px;
          color: #cdd6f4;
      }

      #entry:selected {
          background-color: #313244;
          border-radius: 8px;
          outline: none;
      }

      #entry:selected #text {
          font-weight: bold;
          color: #cba6f7;
      }
      
      #entry {
          padding: 5px;
          margin: 0px;
      }
    '';
  };
}
