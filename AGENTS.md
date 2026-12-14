# Property brochure completion

## Communication preference

For replies or questions involving technical topics, give the technical version first, followed by a clearly labelled plain-English version for a beginner. Explain unfamiliar terms, what the action means and why it matters, so the user can learn while working. Keep both versions concise and make any requested next action clear in the beginner version.

## Design reference

When creating property brochures, read [BROCHURE_TEMPLATE.md](BROCHURE_TEMPLATE.md) for the approved Monte Bre layout, typography, colours, placeholders and export settings. Use it as the project design reference unless the user requests a different style.

## Completion links

Whenever a property brochure is created or completed, include its Netlify URL in the final response.

- Site base URL: `https://curwengroup.netlify.app`.
- For a page at `properties/<name>.html`, provide `https://curwengroup.netlify.app/properties/<name>` and preserve the filename's case.
- Distinguish the expected URL from a verified live deployment. If deployment has not been verified, say the URL will be available once the changes are deployed.

## Working process

- Read [README.md](README.md) for local preview and the brochure workflow. Use [docs/PROPERTY_BRIEF.md](docs/PROPERTY_BRIEF.md) to gather property information.
- Work on a `codex/<task-or-property>` branch. Give the user a local preview and reviewable changes before a production release. Merge or deploy only when the user's instructions authorize that release.
- Preserve existing brochure filenames, URL case and asset paths. Audit references before moving, renaming or removing assets; handle repository cleanup separately from brochure creation.
- Keep research grounded in sources, recording URLs and dates checked. Distinguish verified facts, proposals, assumptions and missing information.
- Label generated property images as illustrative CGI or proposed concepts. Preserve source photos and plans, and do not present generated images as measured or approved layouts.
- This repository is public. Keep confidential research, investor details, financial models and credentials outside the repository and published site files.
