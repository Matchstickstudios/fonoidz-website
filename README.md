# FONOIDZ website

The website of **FONOIDZ**, a 3D printing and product design studio.

**Live site:** https://matchstickstudios.github.io/fonoidz-website/

The whole site is one file, `index.html`. The pictures, the 3D printer and the other 3D models are built into that file, so it doesn't need to load them from anywhere else. It only uses the internet for its fonts, and for smooth mouse-wheel scrolling on computers.

## What's on the page

| Section | What it does |
|---|---|
| Splash | The FONOIDZ logo builds itself, then the home page opens |
| Home | A 360° printed Spider-Man mask (drag to turn), the company intro and the key numbers |
| Test print | A 3D printer prints any word the visitor types, layer by layer |
| Can we print it? | The visitor adds an STL file. It's read on their own device and never uploaded. They get the size, volume, overhangs, weight, print time and an estimated cost for each material |
| Check price | Opens WhatsApp with the part's details typed in, then helps the visitor send the STL file |
| Featured products | The studio's headline products, each with a closer look |
| Product list | Five main categories, plus a filterable strip of ten more pieces ("Also on the plate") |
| What we do | Four services, each with a turning 3D model |
| How it works · Why FONOIDZ | The process and the reasons to choose the studio |
| Send it over | An enquiry form that sends the request to WhatsApp |
| WhatsApp button | Floating button for a quick chat, plus the Enquiry button in the menu |

Contact links on the site: WhatsApp **+91 81509 82619** and Instagram.

## Folders

```
index.html     the finished website (this is what's published)
src/           the parts the website is built from
  build.sh     joins the parts into index.html
  head2.html   page settings, fonts and the main styles
  anim.html    the splash animation
  body2.html   the page text and layout
  defs.svg     shared drawings (logo parts and icons)
  imgs.html    product photographs, built in
  pximgs.html  product list photographs, built in
  plateimgs.html  "Also on the plate" photographs, built in
  script2a.html   extra styles and most of the page behaviour
  tail2.html   the STL analyser and its 3D view
  three.html   the 3D library (three.js r160, MIT licence)
  tp3d.html    the 3D test printer
  svc3d.html   the What we do 3D models
  wahide.html  hides the WhatsApp button over the form on phones
.nojekyll      tells GitHub Pages to publish the files as they are
```

## Making changes

1. Edit the part you need in `src/`. For example, text is in `body2.html` and product details are in `script2a.html`.
2. Rebuild the page. On Windows, open **Git Bash** in the `src` folder and run:

   ```sh
   sh build.sh
   ```

3. Open `index.html` in a browser to check it.
4. Commit and push. GitHub Pages updates the live site within a minute or two.

The WhatsApp number is in `body2.html`, `script2a.html` and `tail2.html`. Search for `918150982619` to change it.

## Publishing

The site is hosted for free with **GitHub Pages** from the `main` branch, root folder. To change this, open the repository's **Settings → Pages**. To use your own domain, such as `fonoidz.com`, add it there and follow GitHub's DNS steps.

## Credits

- 3D rendering: [three.js](https://threejs.org) (MIT licence)
- Smooth scrolling on computers: [Lenis](https://github.com/darkroomengineering/lenis) (MIT licence)
- Fonts: Unbounded, Sora and JetBrains Mono, from Google Fonts
- Photographs, logo and product content © FONOIDZ
