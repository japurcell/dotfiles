#!/bin/sh
#
# Installs antigravity-cli if it is not already installed
#

if test ! $(which agy)
then
  echo "  Installing antigravity-cli for you."
  curl -fsSL https://antigravity.google/cli/install.sh | bash
fi

DIR="$( cd "$( dirname "$BASH_SOURCE" )" && pwd )"

ln -sf "$DIR/statusline.sh" ~/.gemini/antigravity-cli/statusline.sh
ln -sf "$DIR/settings.json" ~/.gemini/antigravity-cli/settings.json

exit 0
