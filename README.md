# day to day

A short internal survey for the Amplified talent managers, about how they actually use the roster today.

One file, no build step, no backend, no tracking. `index.html` is the whole thing.

## How it works

Someone fills the form in and hits Finish. Their answers get packed into a code that starts with `AMP3-`. They send that code over Slack. Nothing leaves their browser on its own.

To read the answers, open the same page, hit **Inbox** in the footer, and paste the codes in. One code or a whole pasted thread, it picks out every code it finds and skips duplicates. From there you get counts per question, the full written answers, and a CSV export.

The inbox is stored in `localStorage`, so it lives in one browser on one machine. Clearing site data clears it.

## Running it

Open `index.html`. That is it.

To publish, push this repo and turn on GitHub Pages, serving from the root of `main`.

## Editing the questions

The three choice lists are arrays at the top of the script block in `index.html`: `Q2`, `Q3`, `Q4`. Adding or reordering options changes what old codes decode to, so if any codes are already out there, add to the end of a list rather than reshuffling it.
