#!/bin/sh
# Builds ../index.html from the parts in this folder. Run it from inside src:  sh build.sh
cd "$(dirname "$0")"
awk '/<!--DEFS-->/{while((getline l < "defs.svg")>0)print l;next} /<!--ANIM-->/{while((getline l < "anim.html")>0)print l;next} {print}' body2.html > body.built
{ cat head2.html body.built imgs.html pximgs.html plateimgs.html script2a.html
  sed '/^<\/body>/,$d' tail2.html | awk '{print} /^<\/script>/&&!d{d=1;while((getline l < "three.html")>0)print l}'
  cat tp3d.html svc3d.html wahide.html; printf '</body>\n</html>\n'; } > ../index.html
rm -f body.built
wc -c ../index.html
