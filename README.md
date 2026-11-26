# Subash Neupane — personal site

Live at **https://coolsubash.github.io**. Built by GitHub Pages (Jekyll), so there is nothing to install.

## Pages

| URL | File |
| --- | --- |
| `/` | `index.html` |
| `/about/` | `about/index.html` |
| `/experience/` | `experience/index.html` |
| `/projects/` | `projects/index.html` |
| `/contact/` | `contact/index.html` |

## Where to change things

| To change | Edit |
| --- | --- |
| Name, email, links, headline | `_config.yml` |
| Jobs | `_data/experience.yml` |
| Projects (`featured: true` shows it on the home page) | `_data/projects.yml` |
| "Recent" list on the home page | `_data/news.yml` |
| Education, skills | `_data/education.yml`, `_data/skills.yml` |
| Menu | `_data/nav.yml` |
| Bio and interests | `about/index.html` |
| Header, footer, every page's frame | `_layouts/default.html` |
| Colors, fonts, spacing | `assets/css/style.css` |
| Photo | replace `assets/photo.jpg` (square, at least 400×400) |

## Publish

```bash
./publish.sh "What you changed"
```

It commits, pushes, waits for GitHub Pages to finish (usually 30–60 seconds),
and opens the new version in your browser.
