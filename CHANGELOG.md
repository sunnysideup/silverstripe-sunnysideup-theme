# Changelog

## [Unreleased] — from a211868 to 4a169c2 (2026-12-05)

### Added
- **Splash screen**: pages now open with a short full-screen title splash (with an underlined page title). Its background colour depends on the page's calculated level.
- **Elemental block layout**: every content block now gets a decorative divider on top. The divider is chosen per block in the CMS, from a large library of New Zealand-themed motifs (koru, silver fern, kiwi, Southern Cross, pāua, waka and many more) plus classic ones (dots, wave, diamond and so on). Text blocks use a two-column layout (title left, content right) on wider screens. New templates for the element holder and element content render these.
- **Work example carousel**: screenshots are shown in a window-style frame with minimise/maximise/close icons. Visitors can swipe, drag or use arrows. A "Shown" caption in the info panel follows the current slide and flashes when it changes.
- **"All work examples" grid**: new styling for a tile view where tapping an image reveals its details.
- **Footer support icons**: optional pride flag, climate-action chart and Ellis Park logo (shown when `ShowSupportIcons` is set).
- **Custom checkboxes, radio buttons and range sliders** for forms. The native inputs are kept, so keyboard and screen-reader use still works.
- **Hero background options**: new full-colour overlays (blue, yellow, green, purple) over the hero image or video. The hero background now also marks when it has loaded, so the page background doesn't flash.
- **Design tokens**: colours, fonts and layout sizes are now CSS custom properties that can be changed at runtime. The old SCSS variable names still work as aliases.
- **Animated down-arrow** (heartbeat) on the hero quote link. It respects reduced-motion settings.
- **Schema.org include** wired into the page templates (the template is currently empty).
- **Reduced-motion support** for smooth scrolling and the quote animation.

### Changed
- **Scroll handling rewritten**: the old scroll listener that toggled many `header-N`/`footer-N` classes is replaced by an IntersectionObserver. It publishes `--header-progress` and `--footer-progress`, and CSS handles the fading. Scroll direction tracking now only runs on small screens. The result is smoother and cheaper to run.
- **Theme handling rewritten**: sun/moon selection, cookie memory, the dark-mode preference and the temporary rocket hero mode now go through one place. The moon theme is mostly variable overrides, and the slideshow overrides are split into their own file.
- **JavaScript reorganised** into small focused modules (menu toggle, hash scroll, background, carousel and so on). The page-load and idle-detection code is simpler. The battery-saver screen now resets on any pointer, key or scroll activity after 60 seconds idle.
- **Form fields**: empty-field marking uses one delegated listener instead of several listeners per field.
- **Typography and forms refreshed**: larger body text, solid and dotted borders in place of dashed ones, highlighted bold text, stronger link underlines, and green-bordered forms with right-aligned buttons.
- **Hero quote** is sized by CSS variables. The "blinker" is renamed "shiner" and now glows instead of blinking. On desktop the quote starts at the vertical centre.
- **Header markup**: the title is now a `div.logo-header` that contains the `h1`. The print header title is no longer an `h1`.
- **Menu**: new arrow icon with hover rotation, a white border on the round button, and a third nav level removed from the menu template.
- **Table of contents**: jumping to a heading now waits for the layout to settle and no longer jumps the URL. Headings are centred vertically on arrival.
- **Footer theme selector icons** are larger. The page background is now yellow, then grey, to avoid flashes before the hero loads.
- **Body tag**: `theme-rocket` is only added when the hero is enabled. `data-theme` always has a value and defaults to `theme-sun`.
- Siblings/children ("Delve Deeper", "Also See", photo credit) are now rendered as regular blocks with their own dividers.
- Rebuilt compiled CSS/JS bundles and the image manifest.

### Removed
- Mouse-hover tilt/zoom effect on images (script and styles).
- Old `body-class`, `scroll-manager`, `mouse-over-logo` and `image-hover` scripts, the unused collapsible-menu backup, and the unused "planet" and "star" theme sketches.
- Old `colours.scss` and `fonts.scss` definitions (replaced by tokens).
- Old per-step `header-N`/`footer-N` opacity rules.

### Dependencies
- `silverstripe/framework`: `^4.0 || ^5.0` → `^5` (**Silverstripe 4 is no longer supported**).
- `sunnysideup/webpack_requirements_backend`: `dev-master` → `*`.
- `sunnysideup/sswebpack_engine_only` (dev): `dev-master` → `5.x-dev`.
- No lock-file delta was supplied, so installed version changes are not listed.

### ⚠️ Review carefully
- **Dropped Silverstripe 4 support**: the framework constraint is now `^5` only.
- **Loosened constraint**: `webpack_requirements_backend` now accepts any version (`*`), so a future major release could be installed unexpectedly.
- **Templates depend on new model properties**: the new templates expect `SeparatorClass`, `ExtraSeparatorClass(n)`, `CalculatedLevel` and `ShowSupportIcons`. If the matching site or module code is missing, the dividers, splash colour and footer icons will render empty.
- **Renamed markup and classes**: `.blinker` → `.shiner`, the header `h1` → `.logo-header`, and `#SiblingsAndChildren` → `.siblings-and-children`. Custom CSS or JS elsewhere that targets the old names will break. The removal of `body.mouse-over-logo` and the `header-N`/`footer-N` classes could break other code that relies on them too.
- **Build input paths**: `src/main.js` uses `PROJECT_ROOT_DIR/vendor` for the optional slideshow package. Check that the webpack setup resolves it.
- **Stray files committed**: `src/images/` includes merge-conflict leftovers (`*_BACKUP_`, `*_BASE_`, `*_LOCAL_`, `*_REMOTE_` PNGs) and an image whose name contains a "×" character. These should probably be removed.
- **Visual regressions**: this is a large front-end overhaul (scroll, themes, typography, forms, menu). Check the sun, moon and rocket themes and mobile and desktop layouts before release.
- **Third-party content**: the hero video is loaded from Vimeo, and fonts come from Google Fonts.
