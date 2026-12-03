{ pkgs, ... }:

{
  documentation.dev.enable = true;
  documentation.man.cache.enable = false;
  environment.systemPackages = with pkgs; [
    man-pages
    man-pages-posix
  ];
}
