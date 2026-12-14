# Curwen Group property brochure template

Use the current Monte Bre / 5 Whitstable Road brochure as the design reference for future property brochures. Preserve its typography, spacing, colour palette, image treatment and clear placeholders, while adapting the content to each property.

This is a project design guide, rather than a separate Codex skill or an automatically generated brochure.

## Reference files

- [Editable web brochure and complete CSS](properties/whitstableRoad.html)
- [Reference PDF](output/pdf/monte-bre-ssh-brochure.pdf)
- [Reference image assets](images/whitstableRoad/)
- [PDF export script](scripts/export-pdf.mjs)
- Reference Netlify address: <https://curwengroup.netlify.app/properties/whitstableRoad>

The reference includes the revised address-led cover, a navy fade confined to the lower text area, enlarged context images within the site-and-setting section, Steve Curwen as the contact, and the garage restored to the ground-floor plan.

## 1. Fonts: the distinctive Monte Bre appearance

**The font responsible for the thin headings is Helvetica Neue Thin.** Font resources embedded in the current PDF were inspected directly and include:

| Actual PDF font | Use in the design |
| --- | --- |
| `HelveticaNeue-Thin` | Fine, light display typography, including the cover and section headings |
| `HelveticaNeue` | Regular paragraphs, captions and supporting text |
| `HelveticaNeue-Medium` | Selected facts and contact details |
| `HelveticaNeue-Bold` | Branding, small uppercase labels and stronger emphasis |

The HTML currently declares this fallback stack:

```css
font-family: Inter, "Helvetica Neue", Arial, sans-serif;
```

**Inter is listed, but is not loaded by the reference page.** There is no Inter stylesheet, font import or bundled webfont in this brochure. The checked PDF therefore used the locally available Helvetica Neue faces above. A CSS font-family declaration alone does not identify which font actually rendered.

To reproduce the approved appearance, use Helvetica Neue with its Thin, Regular, Medium and Bold faces available in the rendering environment. Keep the requested CSS weights below. The checked renderer resolved the light headings to `HelveticaNeue-Thin`.

The current HTML relies on locally available fonts, so another computer may use a different fallback. For consistent typography across platforms, supply the chosen webfont assets and verify the rendered result before changing the reference font setup. Loading Inter would change the appearance and should not be treated as reproducing the checked Helvetica Neue design.

### Typography settings

| Element | CSS weight | Desktop / screen size | Mobile size | PDF size |
| --- | --- | --- | --- | --- |
| Cover title, `.cover h1` | `200` | `clamp(40px, 5.3vw, 76px)` | `34px` | `40pt` |
| Main section title, `h2` | `300` | `clamp(36px, 4.5vw, 60px)` | `39px` | `31pt` |
| Standard subheading, `h3` | `400` | `23px` | `23px` | `17pt` |
| Body copy, `.body-copy` | `400` | `16px` | `15px` | `10pt` |
| Cover introduction, `.cover .lead` | `300` | `19px` | `16px` | `12pt` |
| Cover metric value, `.metric strong` | `300` | `31px` | `23px` | `21pt` |
| Gold section label, `.eyebrow` | `700` | `10px` | `10px` | `7pt` |
| Page wordmark, `.wordmark` | `750` | `14px` | `11px` | `10pt` |
| Page category label | Normal | `9px` | `8px` | `6.5pt` |
| Notes, `.note` | Normal | `11px` | `11px` | `7pt` |
| Contact name | `400` | `22px` | `22px` | `17pt` |

These are the base styles; particular components have their own adjustments in the reference HTML. For example, the final enquiries heading is larger than a normal section title.

Preserve the details that give the typography its character:

- Cover title: uppercase, `letter-spacing: -.045em`, `line-height: 1.06`.
- Main section titles: `letter-spacing: -.045em`, `line-height: 1.08`.
- Standard subheadings: `letter-spacing: -.025em`, `line-height: 1.2`.
- Gold section labels: uppercase, `letter-spacing: .22em`, `line-height: 1.5`.
- Body copy: comfortable line spacing of `1.75` on screen and `1.65` in print.
- Use light headings and regular body text. Reserve heavier weights for small labels and selected facts.
- Keep values and units together where possible, for example `45&nbsp;m&sup2;`.
- Keep postcode parts together in the cover title, for example `CT2&nbsp;9EA`, so a responsive line break does not split the postcode.

## 2. Colour palette

| Role | Colour | CSS token / use |
| --- | --- | --- |
| Main navy | `#0A1D37` | `--navy`; dark pages, navigation buttons and cover overlay |
| Warm gold | `#B08D57` | `--gold`; section labels, accents and focus outlines |
| Warm white | `#FAF9F6` | `--paper`; main page background |
| Main ink | `#18283B` | `--ink`; headings and important text on light pages |
| Muted slate | `#647181` | `--muted`; supporting copy and captions |
| Light rule | `#DCE0E3` | `--line`; table dividers and page rules |
| White | `#FFFFFF` | Plan pages and text on dark backgrounds |
| Light-page placeholder fill | `#F3F1EC` | Reserved content panels |
| Light-page placeholder border | `#B59B75` | Fine dashed border |
| Dark-page placeholder fill | `#142B45` | Reserved panels on navy pages |

```css
:root {
  --navy: #0a1d37;
  --gold: #b08d57;
  --paper: #faf9f6;
  --ink: #18283b;
  --muted: #647181;
  --line: #dce0e3;
}
```

Use restrained gold accents, generous warm-white space and occasional full navy pages. Keep borders thin and corners square. The reference avoids decorative shadows on brochure content cards.

## 3. Page structure

The reference has nine A4 portrait pages. Use this as the starting structure for an SSH brochure, adapting sections and page count to the actual property and audience. The site-and-setting section spans two pages so the context images can be shown at a useful size.

| Page | Content | Layout |
| --- | --- | --- |
| 1 | Cover | Full-page property photograph with its upper area untinted; a local navy fade behind the lower text, opportunity label, address-led title, short introduction and three headline metrics |
| 2 | Opportunity and property summary | Light background, large heading, narrative and facts table in two columns, wide exterior photograph below |
| 3 | Existing ground-floor plan | White background, short introduction and a large uncropped plan, including the garage and other relevant outbuildings |
| 4 | Existing first-floor plan | Same plan-page treatment, with a large image and a short reference caption |
| 5 | Proposed accommodation | Short concept statement, three key indicators, reserved proposed-plan panel and apartment-schedule panel |
| 6 | Location and connections | Large location/site map, two concise information columns and a local-amenities panel |
| 7 | Site and setting: context views | Two larger aerial images side by side, followed by a larger street-level view; captions and image enlargement controls |
| 8 | Grounds and support facilities | Navy background, wide photograph, two supporting text columns and two reserved panels |
| 9 | Enquiries | Large closing heading, contact name and email, address and concise notes |

Add or remove pages when the building, available evidence or intended use requires it. For example, provide another plan page for an additional floor. Keep the visual system consistent rather than forcing every property into the same content count.

### Cover hierarchy

1. Curwen Group wordmark at top left; small draft tag at top right while incomplete.
2. Opportunity type in a small gold uppercase label.
3. Main title: `[STREET ADDRESS, POSTCODE]`.
4. Smaller location line: `[VILLAGE / TOWN, COUNTY]`.
5. One short paragraph describing the property and opportunity.
6. Three evenly spaced metric cards using supported facts or clearly labelled targets.
7. Footer rule, property reference, contact email and page number.

Keep the photograph bright above the lower text block. Put the navy gradient on `.cover-content::before`, covering the introduction, title, metric cards and footer, rather than applying a blue overlay to the entire photograph. The gradient begins transparently just above the writing and becomes dark enough behind the text for legibility. Use navy branding and draft-tag text over the clear upper photo.

The approved Whitstable Road cover uses:

```text
5 WHITSTABLE ROAD, CT2 9EA

BLEAN, CANTERBURY, KENT
```

A supplied building name may be used elsewhere, but do not invent one or replace an address-led cover without instruction.

### Repeated page furniture

- Top left: Curwen Group wordmark.
- Top right: property reference or page category.
- Thin horizontal rule below the header.
- Small gold numbered section label, followed by a large light heading.
- Footer rule, short page/property label and `01 / 09` style numbering.
- Adjust every page total when pages are added or removed.

## 4. Layout and spacing

### Web layout

- Maximum content width: `1100px`.
- Standard section padding: `64px 6% 30px`.
- Standard page minimum height: `850px`; plan pages use `1100px`.
- Header rule-to-content spacing: `38px` below the page header.
- Two-column content: `1.08fr 1fr`, with a `44px` gap.
- Metric cards: three equal columns with a `16px` gap.
- Cover text maximum width: `830px`; cover lead maximum width: `650px`.
- Cover fade belongs to the lower `.cover-content` wrapper, which includes the copy and footer. Fade-in space above the text: `72px` on desktop and `56px` on mobile.
- Context gallery: two equal columns with a `26px` gap, followed by a street-level image spanning both columns, up to `900px` wide. Images retain their natural aspect ratios.
- Desktop navigation height: `72px`.
- Mobile breakpoint: `700px`; navigation height becomes `64px`.
- Mobile section padding: `36px 24px 24px`.
- Narrative columns and paired placeholders stack vertically on mobile.
- All context-gallery images stack individually at full content width on mobile, with a `24px` gap.

### PDF layout

- A4 portrait: `210mm × 297mm`.
- Standard internal padding: `14mm` top, `17mm` left/right and `11mm` bottom.
- Standard content width: `176mm`.
- Cover top padding: `12mm`.
- Cover fade-in space above the text: `14mm`. The upper photo remains free of the navy overlay in print as well as on screen.
- Each `.brochure-page` occupies one printed page.
- Plan stage: `208mm` high, with `object-fit: contain` to preserve the entire drawing.
- The context gallery has its own page within the location section: aerial images are `54mm` high and the street-level image is `95mm` high, with a `6mm` grid gap and `7pt` captions.
- Hide navigation, image-viewer controls and screen-only instructions when printing.
- Preserve background colours and image overlays in the exported PDF.

```html
<html lang="en" data-pdf-layout="paged">
```

The `data-pdf-layout="paged"` attribute tells the project's export script to retain this brochure's own A4 print layout instead of applying the generic export styles.

## 5. Photographs, plans and maps

- Use a strong exterior photograph for the cover. Keep the upper photograph untinted and apply a navy fade only behind the lower writing and footer. Do not use a full-image blue overlay or a horizontal tint across the whole hero.
- Use wide photographs with deliberate cropping for supporting property pages.
- **Keep technical plans complete. Include garages, outbuildings and other relevant accommodation shown in the source.** Do not crop them out to make the main building larger.
- Use `object-fit: contain` for plans and maps. Use `object-fit: cover` for photographs where a crop is appropriate.
- Separate floors onto their own pages when that improves legibility.
- Label existing layouts as existing and proposed layouts as proposed.
- Keep short captions and relevant map attribution visible.
- Place aerial and street-level context photographs in the site-and-setting section, alongside or after the map, rather than on the enquiries page. Give them enough room to be useful; use a continuation page in the PDF when needed.
- Use the original embedded image files from supplied documents when available, rather than enlarging screenshots of the document's thumbnails.
- Preserve the supplied drawing; do not redraw or invent rooms, dimensions, access points or boundaries.
- Use an indicative-boundary caption where the supplied map is not a confirmed title or site plan.
- On the web version, plans and key images can be selected to open the image viewer. Preserve keyboard access and Escape-to-close behaviour.
- Store production assets under `images/<propertyName>/`; do not rely on temporary rendering files.

## 6. Missing information and placeholders

Reserve a useful amount of space for missing material, so it can be inserted later without redesigning the page.

Use a pale panel on light pages, a darker navy panel on dark pages, a thin dashed gold border and a centred label. Keep placeholder wording specific:

```text
SPACE RESERVED
Proposed SSH floor plans
[Proposed layout to be added]
```

```html
<div class="placeholder layout-placeholder">
  <span class="corner-mark" aria-hidden="true"></span>
  <span class="placeholder-label">Space reserved</span>
  <h3>Proposed floor plans</h3>
  <p>[Proposed layout to be added]</p>
</div>
```

Common placeholders are the proposed layout, accommodation schedule, unit count, local amenities, retained outdoor-space plan and support facilities. Use `[To be confirmed]` in facts tables where a value is missing.

Keep targets clearly labelled as targets. Do not turn a target unit size into a verified specification or derive a flat count simply by dividing the building area by the target flat area.

## 7. Copy, contact and property-specific choices

- Use short, direct descriptions grounded in the supplied property information.
- Keep paragraphs readable and avoid long technical or due-diligence lists within the brochure.
- Default project contact: **Steve Curwen**, `steve@curwengroup.co.uk`, unless instructed otherwise.
- Replace all property-specific content when reusing the reference: names, addresses, figures, image descriptions, map captions, email subjects and PDF links.
- The Whitstable Road numbers and SSH targets are property-specific, not template defaults.
- Include commercial terms, planning detail, delivery programmes or refurbishment specifications when requested and supported by the brief.
- For the current Whitstable Road brochure, the user's instructions exclude the Christie & Co lease availability wording and the detailed planning-route and refurbishment/delivery sections. These are instructions for that property, not a blanket exclusion for every future brochure.
- Preserve clear draft status and concise source/approximation notes where applicable.

## 8. Reusing the template and delivering a brochure

1. Start from the structure and CSS in `properties/whitstableRoad.html`.
2. Save the new page as `properties/<propertyName>.html` and its images under `images/<propertyName>/`.
3. Replace property-specific content and links throughout the document.
4. Adapt sections to the new property, keeping the approved visual style and typography.
5. Leave specific placeholders for information or images that have not been supplied.
6. Export the matching PDF using the existing script:

```sh
npm run pdf -- properties/<propertyName>.html output/pdf/<propertyName>-brochure.pdf
```

7. Update the page's download link to the generated PDF.
8. Inspect every PDF page and check the web version on desktop and mobile. Confirm readable text, complete plans, working images, correct contact details and page numbering. Check the font that actually rendered if the rendering environment or font setup changes.
9. Provide the finished files and the property Netlify URL in the completion message:

```text
https://curwengroup.netlify.app/properties/<propertyName>
```

Preserve the HTML filename's case in the URL. If deployment has not been verified, say that changes will appear after deployment.

The reference HTML remains the source for the complete working CSS and image-viewer behaviour. Keep this guide aligned with any future approved changes to the brochure design.
