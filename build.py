"""Build every src/*.html into site/ with images inlined as data URIs.
Image tokens: {{00}}..{{06}} (wall videos, ranked) and {{16}}..{{22}} (day-strip thumbs)."""
import base64, pathlib
d = pathlib.Path(__file__).parent
imgs = {f.stem: "data:image/jpeg;base64," + base64.b64encode(f.read_bytes()).decode()
        for f in sorted((d / "img").glob("*.jpg"))}
(d / "site").mkdir(exist_ok=True)
for p in sorted((d / "src").glob("*.html")):
    s = p.read_text()
    for k, v in imgs.items():
        s = s.replace("{{%s}}" % k, v)
    (d / "site" / p.name).write_text(s)
    print(p.name, len(s))
