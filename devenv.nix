{ pkgs, ... }:

{
  languages.javascript = {
    enable = true;
    package = pkgs.nodejs_24;
    pnpm = {
      enable = true;
      install.enable = true;
    };
  };

  scripts = {
    dev.exec = "pnpm run dev";
    build.exec = "pnpm run build";
  };

  # Project's own prettier/eslint so their plugins and configs resolve; `devenv test` runs these on all files.
  git-hooks.hooks = {
    prettier = {
      enable = true;
      name = "prettier";
      entry = "pnpm exec prettier --write --ignore-unknown";
      types = [ "text" ];
    };
    eslint = {
      enable = true;
      name = "eslint";
      entry = "pnpm exec eslint";
      files = "\\.(js|mjs|cjs|ts|astro)$";
    };
    nixfmt.enable = true;
  };
}
