{ inputs, ... }:

{
  imports = [ inputs.nirinit.nixosModules.nirinit ];

  services.nirinit.enable = true;
}
