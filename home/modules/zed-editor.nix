{ pkgs, ... }:{
  programs.zed-editor = {
    enable = true;

    extensions = [
      "material-icon-theme"
      "nix"
    ];

    extraPackages = with pkgs; [
      nil
      nixd
    ];

    userSettings = {
      autosave.after_delay.milliseconds = 1000;

      buffer_font_family = "JetBrainsMono Nerd Font Mono";
      buffer_font_size = 14;

      disable_ai = true;

      icon_theme = "Material Icon Theme";
      
      session.trust_all_worktrees = true;

      telemetry = {
        diagnostics = false;
        metrics = false;
      };

      theme = "Noctalia Dark";
    };
  };
}
