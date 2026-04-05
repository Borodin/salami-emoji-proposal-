# Unicode Emoji Proposal: Salami

Draft emoji proposal for the Unicode Consortium to add a **Salami** emoji.

Follows the official submission guidelines at https://unicode.org/emoji/proposals.html

[![Proposal Preview](preview/preview.png)](proposal_for_emoji_salami.pdf)

[**Download PDF**](proposal_for_emoji_salami.pdf)

## Build

Requires Docker.

```bash
docker build -t emoji-proposal .
docker run --rm -v "$(pwd)":/proposal emoji-proposal bash convert.sh
```

Output:
- `proposal_for_emoji_salami.pdf` — compiled proposal
- `preview/preview.png` — first-page preview

## Project Structure

```
latex/proposal.tex   — LaTeX source
images/*.svg         — Emoji artwork (color & B/W)
screenshots/         — Evidence of frequency screenshots
convert.sh           — Build script
Dockerfile           — Build environment
```

Images (`salami_color.pdf`, PNGs) are generated from SVG at build time.
