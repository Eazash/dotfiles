{ ... }:
{
  homebrew = {
    enable = true;
    taps = [
      "altinity/clickhouse"
      "aws/tap"
      "circleci-public/circleci"
      "dart-lang/dart"
      "leoafarias/fvm"
      "libsql/sqld"
      "nikitabobko/tap"
      "sst/tap"
      "stripe/stripe-cli"
      "supabase/tap"
      "tursodatabase/tap"
      "dimentium/autoraise"
      "darrylmorley/whatcable"
      "abue-ammar/tinycast"
      "aboudjem/tap"
    ];
    brews = [
      # Run your GitHub Actions locally
      "act"
      # GNU internationalization (i18n) and localization (l10n) library
      "gettext"
      # Core application library for C
      "glib"
      # OpenType text shaping engine
      "harfbuzz"
      # General-purpose data compression with high compression ratio
      "xz"
      # Development kit for the Java programming language
      "openjdk"
      # Tool for reverse engineering 3rd party, closed, binary Android apps
      "apktool"
      # Cryptography and SSL/TLS Toolkit
      "openssl@3"
      # Utility to check whether MAC addresses are already taken on a LAN
      "arping"
      # Extendable version manager with support for Ruby, Node.js, Erlang & more
      "asdf"
      # Automatic configure script builder
      "autoconf"
      # Client for Amazon Elastic Beanstalk web service
      "aws-elasticbeanstalk"
      # CLI tool to build, test, debug, and deploy Serverless applications using AWS SAM
      "aws-sam-cli"
      # Official Amazon AWS command-line interface
      "awscli"
      # Microsoft Azure CLI 2.0
      "azure-cli"
      # Programmable completion for Bash 3.2
      "bash-completion"
      # Clone of cat(1) with syntax highlighting and Git integration
      "bat"
      # Powerful, enterprise-ready, open source web server with automatic HTTPS
      "caddy"
      # Tool to obtain certs from Let's Encrypt and autoenable HTTPS
      "certbot"
      # Validate CloudFormation templates against the CloudFormation spec
      "cfn-lint"
      # Manage your dotfiles across multiple diverse machines, securely
      "chezmoi"
      # Enables you to reproduce the CircleCI environment locally
      "circleci"
      # Cloudflare Tunnel client (formerly Argo Tunnel)
      "cloudflared"
      # Dependency manager for Cocoa projects
      "cocoapods"
      # Apjanke's fork of the classic cowsay project
      "cowsay"
      # Secure runtime for JavaScript and TypeScript
      "deno"
      # Diff that understands syntax
      "difftastic"
      # Lightweight DNS forwarder and DHCP server
      "dnsmasq"
      # Run arbitrary commands when files change
      "entr"
      # Modern, maintained replacement for ls
      "eza"
      # Simple, fast and user-friendly alternative to find
      "fd"
      # Play, record, convert, and stream select audio and video codecs
      "ffmpeg"
      # Infamous electronic fortune-cookie generator
      "fortune"
      # Generic library support script
      "libtool"
      # Command-line fuzzy finder written in Go
      "fzf"
      # New file format for still image compression
      "jpeg-xl"
      # Interact with Google Gemini AI models from the command-line
      "gemini-cli"
      # GitHub command-line tool
      "gh"
      # Distributed revision control system
      "git"
      # Github MCP server
      "github-mcp-server"
      # Render markdown on the CLI
      "glow"
      # GNU multiple precision arithmetic library
      "gmp"
      # GNU Privacy Guard (OpenPGP)
      "gnupg"
      # Open source programming language to build simple/reliable/efficient software
      "go"
      # Graph visualization software from AT&T and Bell Labs
      "graphviz"
      # Tool for glamorous shell scripts
      "gum"
      # Hugging Face Hub CLI
      "hf"
      # Command-line benchmarking tool
      "hyperfine"
      # API Support for your favorite torrent trackers
      {
        name = "jackett";
        restart_service = "changed";
      }
      # Lightweight and flexible command-line JSON processor
      "jq"
      # Lazier way to manage everything docker
      "lazydocker"
      # Postgres C API library
      {
        name = "libpq";
        link = true;
      }
      # Control external displays (USB-C/DisplayPort Alt Mode) using DDC/CI on M1 Macs
      "m1ddc"
      # Sudoless performance monitoring for Apple Silicon processors
      "macmon"
      # Show markdown documents on text terminals
      "mdcat"
      # Polyglot runtime manager (asdf rust clone)
      "mise"
      # Deep clean and optimize your Mac
      "mole"
      # Open source relational database management system
      "mysql-client"
      # Package manager auto selector (@antfu/ni)
      "ni"
      # NCurses Disk Usage
      "ncdu"
      # Fast, highly customisable system info script
      "neofetch"
      # Incremental parsing library
      "tree-sitter"
      # Ambitious Vim-fork focused on extensibility and agility
      "neovim"
      # Libraries for security-enabled client and server applications
      "nss"
      # Modern shell for the GitHub era
      "nushell"
      # PostgreSQL syntax beautifier
      "pgformatter"
      # General-purpose scripting language
      "php@8.1"
      # AI agent toolkit
      "pi-coding-agent"
      # Execute binaries from Python packages in isolated environments
      "pipx"
      # Fast, security focused package manager
      "pnpm"
      # Python version management
      "pyenv"
      # Interpreted, interactive, object-oriented programming language
      "python@3.10"
      # Interpreted, interactive, object-oriented programming language
      "python@3.11"
      # Interpreted, interactive, object-oriented programming language
      "python@3.12"
      # Develop and deploy code with zero configuration
      "railway"
      # Search tool like grep and The Silver Searcher
      "ripgrep"
      # Soak up standard input and write to a file
      "sponge"
      # Cross-shell prompt for astronauts
      "starship"
      # Command-line tool for Stripe
      "stripe-cli"
      # Log file highlighter
      "tailspin"
      # Tool Command Language
      "tcl-tk"
      # User interface to the TELNET protocol
      "telnet"
      # Terminal multiplexer
      "tmux"
      # High-performance data structure server that primarily serves key/value workloads
      "valkey"
      # Convert HTML to PDF
      "weasyprint"
      # Internet file retriever
      "wget"
      # Little beautifier tool for xcodebuild
      "xcbeautify"
      # Generate your Xcode project from a spec file and your folder structure
      "xcodegen"
      # Process YAML, JSON, XML, CSV and properties documents from the CLI
      "yq"
      # Download videos from YouTube and other sites
      "yt-dlp"
      # Fish-like fast/unobtrusive autosuggestions for zsh
      "zsh-autosuggestions"
      # Fish shell like syntax highlighting for zsh
      "zsh-syntax-highlighting"
      # Supabase CLI
      "supabase/tap/supabase"
      # Vite Plus, Unified toolchain
      "vite-plus"
      # Kimi Code
      "kimi-code"
    ];
    casks = [
      # Professional creative suite; photo editor, illustrator, etc
      {
        name = "affinity";
        greedy = true;
      }
      # Android SDK platform tools (adb, fastboot)
      "android-platform-tools"
      # Official IDE for Android development
      {
        name = "android-studio";
        greedy = true;
      }
      # Auto switch focus on mouse hover
      "autoraiseapp"
      # Privacy First browser
      {
        name = "brave-browser";
        greedy = true;
      }
      # Cross platform SQL editor and database management app
      {
        name = "beekeeper-studio";
        greedy = true;
      }
      # Display manager; HiDPI scaling, virtual screens, DDC control
      {
        name = "betterdisplay";
        greedy = true;
      }
      # OpenAI's official ChatGPT desktop app
      {
        name = "chatgpt";
        greedy = true;
      }
      # Claude desktop app
      {
        name = "claude";
        greedy = true;
      }
      # OpenAI's coding agent that runs in your terminal
      "codex"
      # Claude Code parallelisation
      {
        name = "conductor";
        greedy = true;
      }
      # AI-powered code editor
      {
        name = "cursor";
        greedy = true;
      }
      # Switch light/dark mode based on the ambient light sensor
      {
        name = "darkmodebuddy";
        greedy = true;
      }
      # Discord is discord
      {
        name = "discord";
        greedy = true;
      }
      # Photography workflow application and raw developer
      "darktable"
      # Mozilla Firefox web browser
      {
        name = "firefox";
        greedy = true;
      }
      "font-hack-nerd-font"
      # Free and open-source image editor
      "gimp"
      # Cross-platform Git credential storage for multiple hosting providers
      "git-credential-manager"
      {
        name = "google-chrome";
        greedy = true;
      }
      # Menu bar application that displays the CPU speed limit due to thermal issues
      "hot"
      # Terminal emulator as alternative to Apple's Terminal app
      {
        name = "iterm2";
        greedy = true;
      }
      # Keyboard keymap customizer
      {
        name = "karabiner-elements";
        greedy = true;
      }
      # Open-source keystroke visualiser
      "keycastr"
      {
        name = "linear";
        greedy = true;
      }
      # Manual fan control for macs
      "macs-fan-control"
      # Privacy First VPN
      {
        name = "mullvad-vpn";
        greedy = true;
      }
      # AI usage tracker for Cursor, Claude Code, Codex, Copilot and more
      {
        name = "openusage";
        greedy = true;
      }
      # Office Suite
      "onlyoffice"
      # Replacement for Docker Desktop
      {
        name = "orbstack";
        greedy = true;
      }
      # Peer to peer Bitorrent client
      "qbittorrent"
      # AI meeting notes
      {
        name = "granola";
        greedy = true;
      }
      # RAW photo processor
      "rawtherapee"
      {
        name = "raycast";
        greedy = true;
      }
      # Create desktop apps by chatting with AI (requires macOS 26 + arm64)
      "raycast-glaze"
      # Window management
      {
        name = "rectangle";
        greedy = true;
      }
      # Screen recorder and editor
      {
        name = "screen-studio";
        greedy = true;
      }
      # Keeps the Mac awake with the lid closed, on battery
      "aboudjem/tap/sleepless"
      # Team communication and collaboration software
      {
        name = "slack";
        greedy = true;
      }
      {
        name = "Spotify";
        greedy = true;
      }
      # Open-source media center
      {
        name = "stremio";
        greedy = true;
      }
      # Minimal GUI for AI code agents
      {
        name = "t3-code";
        greedy = true;
      }
      # Tiny native launcher, hotkeys, and clipboard history
      "abue-ammar/tinycast/tinycast"
      # Opensource Dictation App
      "typewhisper"
      # 3D printer slicing software
      "ultimaker-cura"
      # Virtual machines UI using QEMU
      "utm"
      {
        name = "visual-studio-code";
        greedy = true;
      }
      # Free and open source cross-platform multimedia player
      "vlc"
      # Menu bar app for USB-C cable diagnostics
      "darrylmorley/whatcable/whatcable"
      # # All-in-one office suite
      # "wpsoffice"
    ];
    masApps = {
      "Snap" = 418073146;
      "Telegram" = 747648890;
      "WhatsApp Messenger" = 310633997;
      "Xcode" = 497799835;
    };
    enableZshIntegration = true;
    onActivation = {
      autoUpdate = false;
	  upgrade = true;
      cleanup = "uninstall";
      extraFlags = [
        # Reduce brew bundle verbosity
        "--quiet"
      ];
    };
  };
}
