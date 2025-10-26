# Healthcare Claims Testing - Project IDX Configuration
{ pkgs, ... }: {
  # Use stable channel
  channel = "stable-25.05";
  
  # Package installations
  packages = [
    pkgs.python311
    pkgs.python311Packages.pip
    pkgs.chromium
    pkgs.chromedriver
    pkgs.sqlite
    
    # Python packages for Robot Framework
    (pkgs.python311.withPackages (ps: with ps; [
      robotframework
      requests
      selenium
    ]))
  ];
  
  # Environment variables
  env = {
    PYTHONUNBUFFERED = "1";
    CHROME_BIN = "${pkgs.chromium}/bin/chromium";
    CHROMEDRIVER_PATH = "${pkgs.chromedriver}/bin/chromedriver";
  };
  
  # IDX extensions
  idx = {
    extensions = [
      "ms-python.python"
      "robocorp.robotframework-lsp"
    ];
    
    # Workspace setup
    workspace = {
      onCreate = {
        install-deps = ''
          # Install additional Robot Framework libraries that aren't in nixpkgs
          pip install --user robotframework-seleniumlibrary
          pip install --user robotframework-requests
          pip install --user robotframework-databaselibrary
          pip install --user robotframework-datadriver
          pip install --user PyMySQL
          pip install --user webdriver-manager
        '';
      };
      
      onStart = {
        welcome = ''
          echo "🏥 Healthcare Claims Testing Project"
          echo "Run tests: robot -d results tests/"
        '';
      };
    };
  };
}