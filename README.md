# brainardphilemon.github.io

Source for <https://brainardphilemon.github.io>, a one-page site built with [Jekyll](https://jekyllrb.com/).
The design is adapted from [David Heineman's website](https://davidheineman.com/); the code here is written from scratch.

## Where things live

| What | File |
|---|---|
| Intro line, highlight box, about me | `index.md` |
| News | `_news/announcement_*.md` (add a file with a `date` and one line of text) |
| Papers | `_data/papers.yml` |
| Experience | `_data/experience.yml` |
| Projects | `_data/projects.yml` |
| Blog posts | `_posts/` |
| CV | `assets/pdf/cv.pdf` (and a copy at `cv.pdf`) |
| Email, resume, scholar, github, linkedin links | `_config.yml` |
| Old addresses that redirect | `_data/redirects.yml` |
| Page structure and styles | `_layouts/`, `assets/css/main.css` |

## Preview locally

Requires Docker:

```bash
make serve   # http://localhost:4000
```

## Publishing

Push to `main`. GitHub Actions builds the site and publishes it to the `gh-pages`
branch, which GitHub Pages serves.
