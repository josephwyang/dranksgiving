# Dranksgiving Superlatives

A click-through presentation of the group superlative votes. Each question gets an animated pie chart that fills clockwise from 12 o'clock, revealing people from fewest votes to most (people with zero votes are skipped).

## View it

Open `index.html` in a browser, or enable GitHub Pages for this repo (Settings → Pages → deploy from `main`, root).

The deck ends with a recap slide (most talked about, always second choice, flew under the radar, golden child, biggest villain, secret admirer), computed from the same data. Which questions count as "shady" vs "nice" is set by `SHADY` / `NICE` in `index.html`; since ballots are anonymous, the secret admirer's name comes from `BALLOT_VOTERS`.

**Jump to a slide:** add `#<number>` to the URL — `index.html#5` opens question 5, `#24` opens the recap, no hash is the title slide. The URL updates as you click through.

**Controls:** → / space / click to advance · ← / click the left edge to go back · Home / End to jump. People tied on votes are revealed together.

## Updating the data

1. Edit `responses.tsv` (tab-separated; row 1 = questions, each later row = one person's ballot).
2. Run `python3 build_data.py` to regenerate `data.js`.

Colors live in the `COLORS` map at the top of the script in `index.html`.
