# Andrea Giuseppe Di Francesco — personal website

Built with [Jekyll](https://jekyllrb.com/) and the [Minimal Mistakes](https://mmistakes.github.io/minimal-mistakes/) theme, hosted on GitHub Pages.

## Where things live

| What | File(s) |
|---|---|
| Site title, sidebar profile, social links, theme skin | `_config.yml` |
| Top menu | `_data/navigation.yml` |
| Home / About me | `index.md` |
| News (one file per item) | `_posts/YYYY-MM-DD-title.md` |
| Publications (list of papers) | `_data/publications.yml` |
| Portfolio projects (one file per project) | `_portfolio/*.md` |
| Teaching, Contacts, News & Publications pages | `_pages/` |
| Images | `assets/images/` |
| Colors (dark-red palette at the top) & styles | `assets/css/main.scss` |
| Logo (SVG) | `assets/images/agdf-logo.svg`, `agdf-mark.svg` |
| Project videos | `assets/videos/` |

## Common updates

**Add a news item:** create `_posts/2027-01-15-my-news.md`:

```markdown
---
title: "My news title"
date: 2027-01-15
---

Text of the news. ![a photo]({{ '/assets/images/news/photo.jpg' | relative_url }})
```

**Add a paper:** copy an entry in `_data/publications.yml` and edit it (`type`: conference, workshop, journal or preprint).

**Add a project:** copy a file in `_portfolio/` and edit the front matter (`title`, `permalink`, `date`, `venue`, `role`, `links`, `header.teaser`) and the text. Projects are sorted by `date` and grouped by year automatically. Add `video: true` and `{% include project-video.html src="/assets/videos/x.mp4" poster="/assets/images/x.jpg" %}` for a video.

**Links & images inside pages:** the site lives under `/AGDF_website`, so write internal paths as `{{ '/assets/images/photo.jpg' | relative_url }}` (front-matter fields like `teaser` handle this by themselves).

## Preview locally

```bash
./serve.sh        # needs Docker; then open http://localhost:4000
```

## Publish

Commit and push to `main`: GitHub Pages rebuilds the site in about a minute. Live at https://difra100.github.io/AGDF_website/

## Updating the CV

The CV sources live in `myCV/A_Customised_CurVe_CV/` (git-ignored: they contain private details).

- `cv-llt.tex` → full CV, `cv-one-page-MLE_CV.tex` → one-page résumé.
- Edit the `.tex` files (or `own-bib.bib` for papers), then run `./build_cv.sh`.
  It compiles both and writes `assets/files/CV_Andrea_Giuseppe_Di_Francesco.pdf` and
  `assets/files/Resume_Andrea_Giuseppe_Di_Francesco.pdf`, which the website links to.
  The web PDFs hide the phone number (`\webversion`).
- Commit and push the two PDFs.
