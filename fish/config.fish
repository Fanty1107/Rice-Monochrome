source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

set -q GHCUP_INSTALL_BASE_PREFIX[1]; or set GHCUP_INSTALL_BASE_PREFIX $HOME ; set -gx PATH $HOME/.cabal/bin /home/fanty/.ghcup/bin $PATH # ghcup-envset -gx JAVA_HOME /usr/lib/jvm/java-21-openjdk
fish_add_path $JAVA_HOME/bin
