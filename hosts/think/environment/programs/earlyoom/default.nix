{
  services.earlyoom = {
    enable = true;
    enableNotifications = true;

    extraArgs = [
      "-M"
      "409600,307200"
      "-S"
      "409600,307200"
    ];
  };
}
