# Results tab prototype: shared brief for every version

Each version is ONE file in `src/` (e.g. `src/c-poster.html`), plain HTML + CSS + inline JS, no external JS libs.
Fonts: Google Fonts link is fine. Images: use the tokens below as literal strings inside `src` attributes or JS strings,
e.g. `<img src="{{00}}">`. `python3 build.py` replaces them with data URIs and writes `site/<name>.html`.
Look at `src/a-bento.html` (version A) for the data wiring, the real numbers and the tone. Do NOT copy its layout.

## What the page is
The Results tab a brand opens in the Benable Brand Portal when a campaign ends. It answers "was this worth it?"
for the brand and their boss. Order of ideas (Tony, decided): content first, then the numbers as a bonus, then the work
our team did. Feeling wanted (Julia): ABUNDANCE ("whoa, we got so much out of so little work"), "Benable has us out there
almost every day", views should FEEL like a lot, comments should feel alive/dynamic not static, and the team-work part
should show the HUMAN side (not "AI green checks").

## Frame
Every version sits inside the Brand Portal frame: top bar "28 Litsea / Campaigns / Experience 28 Litsea's Award Winning Body Oil",
tabs Overview · Creators · Content · **Results** · Rights, page title "Results", subline "April 22 to May 21, 2026 · Views read October 28",
buttons "Download CSV" and "Share results" (primary). Inside the frame: only real brand-facing copy. No designer notes inside the frame.

Above the frame: a small line "Results tab · Version X: <name>" and a link "← All versions" to `index.html`.
Below the frame: "Notes for Amine": 3 to 6 short notes (what the idea is, what's real vs placeholder). Tags: decided / proposed / open.

## Real data (28 Litsea campaign)
- 5 creators, 18 pieces: 8 videos, 4 photos, 1 story, 5 Benable recommendations. 13 of 13 posts live on time.
- Videos ranked by views (name, views, platform, image token):
  Samantha 460 IG {{00}} · Marina 457 IG {{01}} · Lulu 377 TikTok {{02}} · Samantha 310 TikTok {{03}} ·
  Emma 280 TikTok {{04}} · Lulu 271 TikTok {{05}} · Lulu 224 IG {{06}} · Marina 126 TikTok (no thumbnail: plain tile)
- Post dates (date, small thumb token): Apr 22 {{17}} · May 2 {{18}} · May 10 {{16}} · May 10 {{19}} · May 12 {{21}} ·
  May 12 {{22}} · May 19 (no thumb) · May 21 {{20}}. "8 posts on 6 of 30 days". Campaign Apr 22 to May 21 (30 days).
- Views: 2,505 on 8 videos, about 313 each. Reported by Instagram and TikTok; stories/photos not counted.
- Reactions per 100 views: 23 = (likes+comments+shares+saves) ÷ views × 100. Short videos usually get 2 to 6.
- Comments saved: 24 (the number of real viewer comments we kept).
- Katie's note (use exactly): "Samantha's reel got 64 comments, more than any other post. She'd be a good pick to ask for ad rights. I can set that up if you'd like." — Katie, Benable
- 3 real comments (all "Viewer on TikTok", no handles):
  1. "Your skin looks so smooth and glowy!! I need to try @28litsea"
  2. "Omggg okay. This is the second time I've heard of a body serum this week. I need!!"
  3. "The glow is so pretty your skin looks so healthy @28litsea"
- Team work: 15 profiles screened · 105 checks run (7 per creator) · 8 creators invited · 5 kits shipped ·
  13 drafts reviewed against the brief · 13 of 13 live on time and checked · 14 to 16 hours of work (estimate) ·
  90 to 140 messages and touchpoints · 0 messages you had to send.
  Hours receipt: 15 profiles × 6 min = 1.5 h · 105 checks × 2 min = 3.5 h · 90 to 140 messages × 3 min = 4.5 to 7 h ·
  13 drafts × 12 min = 2.6 h · 5 kits × 20 min = 1.7 h · total 13.8 to 16.3 h, "about 14 to 16".
- Views benchmark is OPEN. If you show one, label it a placeholder in the notes (version A uses "their usual video: 200").
- Never: cost per view, earned media value, comparisons to other Benable campaigns, "0 clicks", dashes for missing numbers.
- Don't invent extra comments, handles, or numbers. If you need stand-in tiles (photos/recs), say so in the notes.

## Visual system (Benable / benable.com/concierge)
Inter. Background #f6f6fa, paper #fff, ink #161a35, ink2 #3d4163, muted #7a7d96, line #e7e6f0, wash #f3f2f9,
violet #5035e3, lavender #efeafe / #d9cffc, gradient word #4f7cf7 → #8b5cf6 → #e07aa8, good #178a60 / #e4f5ec,
Instagram dot #e1306c, TikTok dot #161a35. Rounded corners, soft shadows, light dotted textures.
Each version may push this system (dark mode section, bigger type, different density) but must still feel like Benable,
polished and production-grade, not "AI pastel chips". Julia likes: stacked cards peeking behind, a pill on the photo seam,
a note card laid over imagery, verified real content.

Width: frame max ~1180px, desktop first. Motion is welcome where it carries meaning (respect prefers-reduced-motion).
Use IntersectionObserver for scroll-triggered animation AND make sure the final state is visible if never scrolled
(e.g. trigger on load for anything above the fold).
