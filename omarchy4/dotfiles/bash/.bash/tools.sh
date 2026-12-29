# Tools setup that requires more than one line or 
# is more complex than a simple path addition.
# Simple path additions is in paths.sh.
# This is sourced by .bashrc and should not be run directly.

export ANDROID_SDK_ROOT="$HOME/Android/sdk"
export PATH="$ANDROID_SDK_ROOT/cmdline-tools/latest:$PATH"
export PATH="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$PATH"
export PATH="$ANDROID_SDK_ROOT/platform-tools:$PATH"
export ANDROID_SDK="$ANDROID_SDK_ROOT"
export PATH="$ANDROID_SDK:$PATH"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
SDKMAN_BIN="$SDKMAN_DIR/bin"
if [[ -s "$SDKMAN_BIN/sdkman-init.sh" ]]; then
  source "$SDKMAN_BIN/sdkman-init.sh"
fi
