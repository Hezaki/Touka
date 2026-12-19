{ inputs, ... }:
let
  path = "/home/hezaki/.config";
in
{
  imports = with inputs; [ sops-nix.nixosModules.sops ];

  sops = {
    defaultSopsFile = ../../../../../secrets.yaml;
    defaultSopsFormat = "yaml";
    age.keyFile = "${path}/sops/age/keys.txt";

    secrets = {
      "passroot".neededForUsers = true;
      "passuser".neededForUsers = true;
      "tgwsp-secret" = { };
      "vepen" = { };
      "email" = { };
    };
  };
}
