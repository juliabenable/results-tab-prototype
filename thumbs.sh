#!/bin/zsh
# Screenshot the top of each version and save a small JPEG thumbnail for the gallery.
cd "${0:a:h}"
mkdir -p shots
CH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
for f in site/[a-h]-*.html; do
  k=$(basename $f | cut -c1)
  "$CH" --headless=new --hide-scrollbars --window-size=1280,1500 --virtual-time-budget=8000 \
    --screenshot="$PWD/shots/top-$k.png" "file://$PWD/$f" >/dev/null 2>&1
  sips -s format jpeg -s formatOptions 70 --resampleWidth 640 "shots/top-$k.png" --out "img/thumb-$k.jpg" >/dev/null
  echo "thumb $k"
done
