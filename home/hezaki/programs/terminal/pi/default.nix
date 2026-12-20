{
  programs.pi-coding-agent = {
    enable = true;

    settings = {
      defaultProvider = "openai";
      defaultModel = "gpt-6-luna";

      packages = [
        "npm:pi-vim"
        "npm:pi-zentui"
        "npm:pi-hermes-memory"
        "npm:pi-web-access"
        "git:github.com/ahati/pi-ui-enhancement"
      ];
    };
  };

  home.file.".pi/agent/zentui.json".text = # js
    ''
      {
        "components": {
          "editor": {
            "enabled": true,
            "style": "accent-rail",
            "codexQuota": false,
            "colorSource": "terminal",
            "borderColorMode": "static",
            "modelLabel": "name",
            "viewportIndicators": true,
            "styles": {
              "opencode": {
                "metadataFormat": "$model  $provider(  $thinking)(  $fast_mode)(  $codex_quota)",
                "completionMenu": "palette"
              },
              "opencode-copy-friendly": {
                "metadataFormat": "$model  $provider(  $thinking)(  $fast_mode)(  $codex_quota)",
                "completionMenu": "palette"
              },
              "accent-rail": {
                "rail": "▎",
                "asciiRail": "|",
                "transparent": true
              },
              "minimalist": {
                "formats": {
                  "bottomLeft": "$session_name$join_sep($git_branch)"
                },
                "pathDisplay": "compact",
                "contextFormat": "percent-total",
                "contextGauge": false,
                "showSessionName": false,
                "showTimer": false,
                "showCost": true,
                "showCacheHit": false,
                "showGit": true,
                "contextThresholds": {
                  "warning": 70,
                  "error": 90
                },
                "separator": "dash"
              }
            },
            "rail": "┃",
            "asciiRail": "┃"
          },
          "footer": {
            "style": "hidden",
            "codexQuota": false,
            "colorSource": "terminal",
            "modelLabel": "id",
            "styles": {
              "starship": {
                "format": "",
                "responsive": true,
                "compactFormat": "$cwd$wrap(in $session_name)$wrap(on $git_branch) $git_status$wrap$context$wrap_sep$tokens$wrap_sep($codex_quota)",
                "compactMaxLines": 2,
                "separator": "pipe",
                "contextStyle": "text",
                "contextThresholds": {
                  "warning": 70,
                  "error": 90
                },
                "pathDisplay": {
                  "mode": "basename",
                  "depth": 0
                },
                "segments": {
                  "cwd": true,
                  "sessionName": true,
                  "gitBranch": true,
                  "gitStatus": true,
                  "gitCounts": false,
                  "gitCommit": false,
                  "gitMetrics": false,
                  "runtime": true,
                  "modelInfo": false,
                  "context": true,
                  "tokens": true,
                  "cost": true,
                  "sessionDuration": false,
                  "username": false,
                  "time": false,
                  "os": false,
                  "packageVersion": false
                },
                "gitBranch": {
                  "maxLength": "full"
                },
                "gitCommit": {
                  "hashLength": 7,
                  "onlyDetached": true,
                  "showTag": true
                },
                "gitMetrics": {
                  "onlyNonzero": true,
                  "ignoreSubmodules": false
                },
                "extensionStatuses": {
                  "defaultPlacement": "right",
                  "placements": {},
                  "colorModes": {}
                }
              }
            }
          },
          "userMessages": {
            "enabled": true,
            "style": "compact",
            "colorSource": "terminal",
            "styles": {
              "framed": {},
              "framed-copy-friendly": {},
              "compact": {},
              "labeled": {}
            }
          },
          "extensionStatuses": {
            "defaultVisibility": "hide",
            "hidden": {
              "defaultPlacement": "right"
            }
          },
          "thinkingSteps": {
            "enabled": false,
            "mode": "tree"
          },
          "workingLine": {
            "enabled": true,
            "turnSummary": true,
            "turnSummaryFormat": "Turn took $turn_duration$join_sep(thought for $thought_duration)$join_sep(↑$input_tokens ↓$output_tokens)$join_sep$token_rate",
            "spinner": "star-bloom",
            "spinnerIntervalMs": 100,
            "animateSpinnerColor": false,
            "textIntervalMs": 60,
            "textAnimation": "classic",
            "placement": "border",
            "colorSource": "terminal",
            "messages": {
              "custom": true,
              "values": [
                "Sautéing…",
                "Cooking…",
                "Ionizing…",
                "Zigzagging…",
                "Razzle-dazzling…",
                "Photosynthesizing…",
                "Nucleating…",
                "Brewing…",
                "Combobulating…",
                "Boogieing…",
                "Befuddling…",
                "Alchemizing…",
                "Conjuring…",
                "Baking…",
                "Simmering…",
                "Blanching…"
              ]
            },
            "segments": {
              "tokenRate": true,
              "tool": true,
              "elapsed": true,
              "thought": true,
              "tokens": true
            }
          },
          "toolDisplay": {
            "enabled": true,
            "style": "opencode",
            "registerToolOverrides": {
              "read": true,
              "write": true,
              "edit": true,
              "bash": true,
              "grep": true,
              "find": true,
              "ls": true
            },
            "builtinRendererOverrides": {},
            "compatibleToolSources": {},
            "customToolOverrides": {},
            "readOutputMode": "hidden",
            "searchOutputMode": "hidden",
            "mcpOutputMode": "hidden",
            "bashOutputMode": "opencode",
            "bashSyntax": "semantic",
            "bashCommandPreviewLines": 1,
            "previewLines": 8,
            "expandedPreviewMaxLines": 4000,
            "bashCollapsedLines": 10,
            "diffViewMode": "auto",
            "diffIndicatorMode": "bars",
            "diffSplitMinWidth": 120,
            "diffCollapsedLines": 24,
            "diffWordWrap": true,
            "showTruncationHints": false
          }
        }
      }
    '';
}
