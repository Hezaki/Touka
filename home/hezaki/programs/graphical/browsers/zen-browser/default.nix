{
  pkgs,
  lib,
  inputs,
  config,
  ...
}:
with config.lib.stylix.colors;
{
  imports = [ inputs.zen-browser.homeModules.default ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
    nativeMessagingHosts = [ pkgs.tridactyl-native ];

    languagePacks = [
      "en-US"
      "ru-RU"
    ];

    profiles = {
      hqzk = {
        id = 0;
        isDefault = true;
        presets.betterfox.enable = true;
        containersForce = true;
        spacesForce = true;

        keyboardShortcuts = [
          # profile/customKeys.json
          {
            id = "key_quitApplication";
            disabled = true;
          }

          {
            id = "zen-glance-expand";
            disabled = true;
          }

          {
            id = "zen-compact-mode-sidebar";
            key = "s";
            modifiers.control = true;
          }

          {
            id = "zen-close-all-unpinned-tabs";
            key = "w";
            modifiers = {
              control = true;
              alt = true;
            };
          }
        ];

        sine = {
          enable = true;

          mods = [
            "f7c71d9a-bce2-420f-ae44-a64bd92975ab" # Better Unloaded Tabs
            "642854b5-88b4-4c40-b256-e035532109df" # Zen transparent
          ];
        };

        userChrome = # css
          ''
            statuspanel[type="overLink"],
            #statuspanel[type="overLink"] {
              right: 0;
              display: inline;
            }
          '';

        extensions = {
          force = true;

          packages = with pkgs.firefox-addons; [
            clearurls
            privacy-badger17
            return-youtube-dislikes
            sponsorblock
            tridactyl-vim
            ublock-origin
            ultrawideo
            voice-over-translation
            w2g
            youtube-tweaks
            zen-internet
          ];

          settings = {
            "uBlock0@raymondhill.net".settings = {
              userSettings = {
                uiTheme = "dark";
                uiAccentCustom = true;
                uiAccentCustom0 = "#${base00}";
                cloudStorageEnabled = lib.mkForce false;
              };

              selectedFilterLists = [
                "ublock-filters"
                "ublock-badware"
                "ublock-privacy"
                "ublock-unbreak"
                "ublock-quick-fixes"
                "easylist"
                "easyprivacy"
                "adguard-spyware-url"
                "urlhaus-1"
                "plowe-0"
                "fanboy-cookiemonster"
                "ublock-cookies-easylist"
                "fanboy-social"
                "easylist-annoyances"
                "fanboy-ai-suggestions"
                "easylist-chat"
                "easylist-newsletters"
                "easylist-notifications"
                "ublock-annoyances"
                "RUS-0"
                "RUS-1"
              ];
            };

            "{2339288d-f701-45d0-a57f-a847e9adc6cc}".settings = {
              mode = "normal";
            };
          };
        };

        settings = {
          "browser.ctrlTab.sortByRecentlyUsed" = true;
          "browser.startup.page" = 1;
          "browser.startup.homepage" =
            "moz-extension://01aaeaad-c952-4297-b815-8232820ece10/static/newtab.html";
          "browser.display.use_system_colors" = true;
          "browser.tabs.unloadOnLowMemory" = true;
          "layout.css.devPixelsPerPx" = 1.05;
          "dom.webgpu.enabled" = true;
          "nglayout.initialpaint.delay" = 2;
          "nglayout.initialpaint.delay_in_oopif" = 2;

          # https://gist.github.com/omniscientpolymath/ae1a5579b3584ae3f5d865c0f760a2ae
          "widget.gtk.rounded-bottom-corners.enabled" = false;
          "browser.cache.disk.enable" = true;

          # zen
          "zen.view.compact.hide-tabbar" = true;
          "zen.view.compact.hide-toolbar" = true;
          "zen.urlbar.behavior" = "float";
          "zen.urlbar.open-on-startup" = false;
          "zen.window-sync.enabled" = false;
          "zen.glance.enabled" = false;
          "zen.theme.gradient.show-custom-colors" = "#${base00}";
          "zen.theme.border-radius" = 20;
          "zen.urlbar.replace-newtab" = false;
          "zen.little-window.urlbar-opens-new-window" = false;

          # disable geo & notify
          "permissions.default.geo" = 0;
          "permissions.default.desktop-notification" = 0;
          "geo.enabled" = false;

          # ff sync disable
          "identity.fxaccounts.enabled" = false;
          "browser.firefox-view.feature-tour" = "{\"screen\":\"\",\"complete\":true}";

          # disable login manager & autofill
          "signon.rememberSignons" = false;
          "extensions.formautofill.addresses.enabled" = false;
          "extensions.formautofill.creditCards.enabled" = false;

          # DNS
          "network.trr.mode" = 5;
        };

        search = {
          force = true;
          default = "Brave";

          engines = {
            "Brave" = {
              urls = [
                {
                  template = "https://search.brave.com/search";

                  params = [
                    {
                      name = "q";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];
            };
          };
        };
      };
    };

    policies = {
      AppAutoUpdate = false;
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      BackgroundAppUpdate = false;
      CaptivePortal = false;
      DisableAppUpdate = true;
      DisableBuiltinPDFViewer = true;
      DisableFirefoxScreenshots = true;
      DisableFirefoxStudies = true;
      DisableFormHistory = true;
      DisableMasterPasswordCreation = true;
      DisablePasswordReveal = true;
      DisablePocket = true;
      DisableProfileRefresh = true;
      DisableSetDesktopBackground = true;
      DisableTelemetry = true;
      DisplayBookmarksToolbar = false;
      DisplayMenuBar = "never";
      DontCheckDefaultBrowser = true;
      HardwareAcceleration = true;
      ManualAppUpdateOnly = true;
      NetworkPrediction = false;
      OfferToSaveLogins = false;
      OfferToSaveLoginsDefault = false;
      PDFjs.Enabled = false;
      PasswordManagerEnabled = false;
      PictureInPicture.Enabled = true;
      PrimaryPassword = false;
      PromptForDownloadLocation = false;
      ShowHomeButton = false;

      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = false; # true -> force light theme
        EmailTracking = true;
      };

      ExtensionSettings = {
        "*" = {
          default_area = "menupanel";
          installation_mode = "allowed";
        };
      };

      FirefoxHome = {
        Pocket = false;
        Snippets = false;
      };

      SanitizeOnShutdown = {
        Cache = true;
        Cookies = false;
        Downloads = true;
        FormData = true;
        History = false;
        OfflineApps = true;
        Sessions = false;
      };

      SearchEngines = {
        Remove = [
          "Amazon.com"
          "Bing"
          "DuckDuckGo"
          "DuckDuckGo Lite"
          "eBay"
          "MetaGer"
          "Mojeek"
          "Perplexity"
          "StartPage"
          "Twitter"
          "Wikipedia"
          "Wikipedia (en)"
          "Google"
        ];
      };
    };
  };
}
