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
| Custom colors & styles | `assets/css/main.scss` |

## Common updates

**Add a news item:** create `_posts/2027-01-15-my-news.md`:

```markdown
---
title: "My news title"
date: 2027-01-15
---

Text of the news. ![a photo](/assets/images/news/photo.jpg)
```

**Add a paper:** copy an entry in `_data/publications.yml` and edit it (`type`: conference, workshop, journal or preprint).

**Add a project:** copy a file in `_portfolio/` and change `title`, `order`, `excerpt`, `header.teaser` and the text.

## Preview locally

```bash
./serve.sh        # needs Docker; then open http://localhost:4000
```

## Publish

Commit and push to `main`: GitHub Pages rebuilds the site in about a minute.
