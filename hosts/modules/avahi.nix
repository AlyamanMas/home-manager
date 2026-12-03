_: {
  # Enable Avahi for NDI discovery
  services.avahi = {
    enable = true;
    nssmdns4 = true; # crucial for resolving .local names
    settings = {
      publish = {
        disable-publishing = false;
        disable-user-service-publishing = false;
        publish-addresses = true;
      };
    };
  };
}
