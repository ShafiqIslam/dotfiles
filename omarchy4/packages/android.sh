#!/usr/bin/env bash
set -euo pipefail

# The Android tools need Java, which comes from sdkman (see curl.sh).
# sdkman's own code doesn't work with "set -eu", so that is off meanwhile.
if [[ -s ~/.sdkman/bin/sdkman-init.sh ]]; then
  set +eu
  source ~/.sdkman/bin/sdkman-init.sh
  sdkman_auto_answer=true
  command -v java > /dev/null || sdk install java
  set -eu
fi
if ! command -v java > /dev/null; then
  echo "Java is missing. Run curl.sh first, then: sdk install java"
  exit 1
fi

ANDROID_SDK_ROOT="$HOME/Android/sdk"
mkdir -p "$ANDROID_SDK_ROOT/cmdline-tools"
mkdir -p "$ANDROID_SDK_ROOT/platform-tools"

# Download cmdline-tools if not already
if [ ! -d "$ANDROID_SDK_ROOT/cmdline-tools/latest" ]; then
  echo "Downloading Android command-line tools..."
  cd "$(mktemp -d)"
  curl -fL https://dl.google.com/android/repository/commandlinetools-linux-9477386_latest.zip -o cmdline-tools.zip
  unzip cmdline-tools.zip
  mkdir -p "$ANDROID_SDK_ROOT/cmdline-tools/latest"
  mv cmdline-tools/* "$ANDROID_SDK_ROOT/cmdline-tools/latest/"
fi

# Add to PATH temporarily, permanent addition is in dotfiles/.bash/tools.sh
export PATH="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools:$PATH"

# Accept licenses
# "yes" is always cut off when sdkmanager finishes, which is not an error
(yes || true) | sdkmanager --licenses

# Install required SDK platforms & build-tools
sdkmanager --install \
  "platform-tools" \
  "platforms;android-34" \
  "platforms;android-36" \
  "build-tools;34.0.0" \
  "build-tools;36.0.0"
