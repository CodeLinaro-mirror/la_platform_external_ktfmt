#!/bin/bash
if [[ "$(uname)" == "Linux" ]]; then
  # On Linux, we use the same ktfmt binary as google3.
  /google/bin/releases/kotlin-google-eng/ktfmt/ktfmt "$@"
else
  # Otherwise, we use ktfmt from the PATH.
  if command -v ktfmt >/dev/null 2>&1; then
    ktfmt "$@"
  else
    echo "ktfmt is not on the PATH" >&2
    echo "On macOS, you should install it using: sudo mule install ktfmt"
    exit 1
  fi
fi
