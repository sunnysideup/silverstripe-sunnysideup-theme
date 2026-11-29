# Changelog

## [Unreleased] — from 2ed8d46 to 2b6eb62 (2026-11-29)

### Added
- Elemental blocks now get a consistent layout: each block has a decorative divider on top, with a large library of small motif separators (koru, silver fern, kiwi, Southern Cross and many more NZ-themed designs). Blocks are chosen per block in the CMS. Text blocks use a two-column title/body layout on wider screens.
- A splash screen on page load that shows the page title with an underline, coloured by page level, then fades out.
- Work example blocks are redesigned: an info panel next to a swipeable screenshot carousel in a window-style frame, with previous/next arrows, mouse drag, and a "Shown" caption that follows the current slide. A new "all work examples" grid shows captions on tap or click.
- Footer support icons (pride flag, climate action, Ellis Park) behind a new "ShowSupportIcons" option, plus a new site-wide schema.org include placeholder.
- Hero background can now use image focal-point positions, and extra overlay colours (blue, yellow, green, purple).
- Custom styled sliders, checkboxes and radio buttons for forms.
- A beating "down" arrow animation on the hero quote link.
- Design tokens: colours, fonts and layout values are now CSS custom properties, making themes easier to adjust.
- Simple layout option for plain pages without the hero.

### Changed
- Scroll behaviour was rewritten: instead of a heavy scroll listener, the page uses observers that drive CSS variables for fading the hero, shrinking the logo and revealing the footer. Better performance and smoother transitions.
- Theme handling (sun, moon, rocket) was rewritten into one clear system. The chosen theme is remembered in a cookie and respects the visitor's dark-mode preference.
- The main menu, table of contents, form, battery-saver (now resets on any interaction) and hash-link scrolling scripts were simplified and rewritten.
- Header title is now a proper logo block with the page title as its H1; the hero quote link "blinker" is renamed "shiner".
- Typography refreshed: larger body text, highlighted bold text, styled links, dotted tables, updated form and button styling, and restyled menu arrows.
- "Delve Deeper", "Also See" and photo credit sections now render as regular blocks with their own dividers. Third-level menu items were removed from the navigation.
- Moon theme now mostly works by overriding variables; slideshow block overrides are in a separate file.
- Hero quote and layout sizing now scale with viewport width and height.
- The slideshow block's JS and styles are now pulled in from the vendor package when installed.
- The Nunito Sans font now includes weight 300.

### Removed
- The old image hover 3D effect, mouse-over-logo script, old scroll manager and body-class scripts.
- Unused legacy files: old theme drafts (planet, star), old collapsible menu backup, leftover colour and font definition files.

### Fixed
- Anchor links and table-of-contents jumps now land correctly, with headings placed in the middle of the screen.
- Hash links reliably scroll after images and fonts finish loading.

### Dependencies
- silverstripe/framework: `^4.0 || ^5.0` → `^5 || ^6.0` (drops Silverstripe 4 support).
- sunnysideup/webpack_requirements_backend: `dev-master` → `5.x-dev`.
- sunnysideup/sswebpack_engine_only (dev): `dev-master` → `5.x-dev`.

### ⚠️ Review carefully
- **Dropped Silverstripe 4 support**: the framework requirement is now `^5 || ^6.0`. Sites still on 4 cannot install this.
- **Dev branch dependencies**: the Sunny Side Up packages now track `5.x-dev` branches, which can change without notice.
- **New template expectations**: the new `ElementHolder.ss` uses `$SeparatorClass`, `SiblingsAndChildren.ss` uses `$ExtraSeparatorClass(n)`, Footer uses `$ShowSupportIcons`, the body tag uses `$RandomImageX/Y`, and the header splash uses `$CalculatedLevel`. These need matching PHP/CMS support in the site or modules, or the output will be blank.
- **Renamed CSS/JS hooks**: `.blinker` → `.shiner`, header `h1` → `.logo-header`, `#SiblingsAndChildren` → `.siblings-and-children`. Custom site CSS or JS using the old names will break.
- **Webpack build**: `src/main.js` now uses `import.meta.webpackContext` with a `PROJECT_ROOT_DIR` placeholder; the build must resolve it.
- **Stray files committed**: merge-conflict backup images (`*_BACKUP_`, `*_BASE_`, `*_LOCAL_`, `*_REMOTE_`) were added to `src/images`; they should probably be removed.
- Large rebuild of compiled assets in `dist/` (including a reformatted `app.css`); check caching and the visual result across all themes.
