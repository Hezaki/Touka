<h1 align="center">Touka</h1>
<p align="center">Кто такой Чубайс?</p>
<img src="./.other/1.png" alt="gay">

## About
A config for a single host. I try to keep extra software to a minimum, so there are no trendy Nix utilities here. I’m lazy.

## Installation
I recommend using  [nh](https://github.com/viperML/nh), if you don't have it then:

```nix
nix shell nixpkgs#nh
```

Rebuild the system:
```nix
nh os switch . -a                         # or nixos-rebuild switch --flake .#think
```

Rebuild Home Manager on the desktop:
```nix
nh home switch . -a                       # or home-manager switch --flake .#hezaki
```

Why Touka? I’m just a big fan of Touka Kirishima from Tokyo Ghoul :)))

[Wallpaper](./home/hezaki/stylix/wp.png)
[Goatsex cfg](https://github.com/unazikx/nix-config)
