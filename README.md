# Lab 1 – HTML & CSS | Trần Kim Vinh

## Site Map

| Page | File | Description |
|------|------|-------------|
| Home | `index.html` | Hero section, quick intro cards, profile progress bar |
| About | `about.html` | Bio, skill bars, experience & education timelines |
| Projects | `projects.html` | Portfolio cards with tags and links |
| Gallery | `gallery.html` | Photo grid with `<figure>` / `<figcaption>` |
| Blog | `blog.html` | Article listing with dates and tags |
| Blog Post | `post-1.html` | Sample blog post (CSS Grid guide) |
| Contact | `contact.html` | Full-featured form (all input types) |
| Map | `map.html` | Google Maps embed + YouTube iframe |
| Policy | `policy.html` | Privacy Policy |

---

## Features Checklist
### HTML
- [x] 9 HTML files
- [x] Semantic tags (header, nav, main, section, article, footer, figure)
- [x] Consistent navbar on all pages
- [x] Internal + external links
- [x] 6+ images with alt text and lazy loading
- [x] figure/figcaption in gallery and blog
- [x] 2 iframes: Google Maps + YouTube

### Form
- [x] label for all inputs
- [x] fieldset + legend grouping
- [x] All input types: text, email, tel, password, number, url, date, range, color, file, radio, checkbox, select, textarea, datalist, hidden, submit, reset
- [x] Validation: required, pattern, min, max, minlength
- [x] Error messages with role="alert"

### CSS
- [x] External CSS file
- [x] Flexbox + Grid layout
- [x] Responsive (breakpoint 768px)
- [x] CSS variables for colors
- [x] Hover/focus effects

### Accessibility
- [x] Good color contrast
- [x] Font size ≥ 16px
- [x] Keyboard navigation
- [x] Correct heading order (h1 → h2 → h3)
- [x] Aria-label, aria-required where needed
---

## Folder Structure
Lab1/
├── index.html
├── about.html
├── projects.html
├── gallery.html
├── blog.html
├── post-1.html
├── contact.html
├── map.html
├── policy.html
├── exercise1_cv.html       ← Exercise 1: HTML-only CV
├── TranKimVinh_ITITIU23029.sql     ← Exercise 2: MySQL database
├── README.md
└── assets/
    ├── css/
    │   └── styles.css
    ├── js/
    │   └── main.js
    └── img/
        └── (add optimized images here)

---

## How to Run

1. Open the project folder in VS Code (or NetBeans).
2. Open `index.html` in a browser directly, **or** use the Live Server extension in VS Code.
3. All pages link to each other via the navigation bar.

## Deployment

- Recommended: [GitHub Pages](https://pages.github.com/)
- Push the project root to a public GitHub repo and enable GitHub Pages from the repo Settings.

## Credits

- Placeholder images: [Lorem Picsum](https://picsum.photos) (free, no attribution required)
- Icons: Unicode emoji (no external dependency)
- Fonts: System font stack (`Segoe UI`, Arial, sans-serif)
- IU Campus photo: [hcmiu.edu.vn](https://hcmiu.edu.vn) 

## AI Usage Log

Claude (Anthropic) was used to:
- Explain HTML semantic elements
- Help fix CSS skill bar percentage mismatch
- Guide folder structure setup
- Review nav logo consistency across pages


All code was written and understood by the student. No complete solution was copied.
