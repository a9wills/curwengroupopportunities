# Curwen Group property opportunities

Investor and operator brochures, property imagery and PDF exports for <https://curwengroup.netlify.app>.

This is an existing static HTML site. Individual brochures are independent pages, so new brochures can be added without rebuilding the site or changing existing URLs. Use [BROCHURE_TEMPLATE.md](BROCHURE_TEMPLATE.md) as the approved design reference.

## Project map

| Location | Purpose |
| --- | --- |
| `index.html` | Site homepage |
| `properties/` | Existing web brochures; preserve filenames and case |
| `images/<propertyName>/` | Published photos, plans, maps and illustrative CGI |
| `output/pdf/` | Current tracked PDF exports |
| `pdf/`, `posters/` | Existing published material; audit before reorganising |
| `scripts/` | Brochure and poster PDF exporters |
| `dist/` | Ignored local exports; not included in a Git-based deployment |
| `tmp/` | Existing research extracts and review images; some are already tracked |
| `docs/` | Workflow templates and repository review |

The GitHub repository is **public**. Keep confidential briefs, investor information, internal financial analysis and original private documents outside this checkout and the publish directory. Commit only material intended to be public. An ignored file is not protected from a manual folder upload to a host.

## Preview locally

Requirements: Node.js/npm and Python 3. For PDF export, install the project's existing dependencies with `npm ci` and install Chromium with `npx playwright install chromium` if it is not already available.

From the project folder:

```sh
npm run dev
```

Open <http://127.0.0.1:4173> and then the exact HTML path, for example:

```text
http://127.0.0.1:4173/properties/bassetsManorFullSite.html
http://127.0.0.1:4173/properties/whitstableRoad.html
```

Stop the server with Ctrl+C. It binds only to this computer. This simple file server serves the checkout for development; it does not reproduce Netlify's extensionless URLs, redirects, access controls or deployment settings. Use a Netlify Deploy Preview to check hosted behaviour. If port 4173 is occupied, stop the old server or run `python3 -m http.server 4174 --bind 127.0.0.1` and use port 4174.

## One branch per brochure or task

1. Check `git status` first. Preserve any existing work before changing branches.
2. Start from an up-to-date `main`, then create a branch such as `codex/brochure-property-name`. Keep repository cleanup on a separate branch.
3. Gather the brief, research and proposed imagery using [docs/PROPERTY_BRIEF.md](docs/PROPERTY_BRIEF.md). Keep private working documents outside this public repository.
4. Create `properties/<propertyName>.html` and `images/<propertyName>/` using the approved template. Use a consistent name for new files; keep all existing names unchanged.
5. Review the web brochure locally on desktop and mobile, then export and inspect its PDF.
6. Review `git diff` and stage the intended files explicitly. Commit and push the feature branch, then open a **draft pull request** targeting `main`.
7. When the site's Netlify configuration has been verified, use the pull request's Deploy Preview for hosted review. Follow the actual successful deployment link; do not assume a guessed preview URL is ready.
8. After the user has reviewed the brochure and authorized release, merge the pull request. Verify the production deploy and the property page, images and PDF before calling it live.

Example commands for a clean checkout, after committing or otherwise preserving existing work:

```sh
git switch main
git pull --ff-only origin main
git switch -c codex/brochure-property-name
npm run dev
```

Netlify provides separate preview URLs for pull requests to a configured site. See [Netlify Deploy Previews](https://docs.netlify.com/deploy/deploy-types/deploy-previews/). Its connection and deploy settings for this project still need to be verified; this guide does not change them.

## PDF export

Use an explicit output path for any PDF that needs to be deployed:

```sh
npm run pdf -- properties/<propertyName>.html output/pdf/<propertyName>-brochure.pdf
```

Update the brochure's download link to the matching PDF and include the file in the branch. Calling the exporter without an output path writes to ignored `dist/pdf/`, so that output will stay local. Preserve the approved reference PDF's current filename and links.

For the approved reference export:

```sh
npm run pdf -- properties/whitstableRoad.html output/pdf/monte-bre-ssh-brochure.pdf
```

Only re-export an existing brochure when the task calls for it. Inspect every exported page for text overflow, complete plans, image quality, actual rendered fonts and correct page numbering.

## Research and CGI

- Start with the address, listing particulars, supplied plans and intended investor/operator audience. Record the claim, source URL or document page, date checked and whether it is confirmed, indicative or unresolved.
- Check current sources for planning, local market and transport claims. Keep detailed research in the working brief; publish concise supported copy and appropriate attribution.
- Write a CGI brief describing the source view, intended alterations, features to preserve, materials, camera angle and output format. Generate and review images before placing them into a brochure.
- Preserve originals. Give concept outputs distinct filenames such as `cgi-front-proposed-v01.png`, and label their published use as illustrative. Use supplied technical plans for measured layouts.
- Give each property its own task/chat in this Codex project when useful. The shared files, this guide and `AGENTS.md` provide continuity between tasks.

## Deployment configuration

The user supplied these values from [Netlify's Developer settings](https://app.netlify.com/projects/curwengroup/configuration/developer-settings) on 14 December 2026:

| Setting | Reported value |
| --- | --- |
| Repository | `github.com/a9wills/curwengrouplewesopp` (redirects to the renamed repository below) |
| Production branch | `main` (from the earlier deploy summary) |
| Branch deploys | Deploy only the production branch |
| Deploy Previews | Any pull request against the production branch / branch deploy branches |
| Untrusted deploys | Require approval |
| Base directory | `/` |
| Build command | Not set |
| Publish directory | Not set |
| Runtime / package directory | Not set |
| Functions directory | `netlify/functions` |
| Build status | Active |
| Deploy log visibility | Public |
| Production deployment methods | All deployment methods allowed |

These settings are consistent with the existing static HTML site. Preserve them during workflow setup. A blank publish-directory field is not an explicit configured path; verify the effective publish directory in a successful deployment log before reorganising published files. `npm run dev` is the local preview server, not a Netlify build command.

The user confirmed the branch and preview settings in a screenshot of **Developer settings > Continuous deployment > Branches and deploy contexts**. Pushing a feature branch alone does not create a branch deploy with this configuration; opening a pull request targeting `main` is the route to a Deploy Preview. Verify the actual successful preview before sharing it as ready. No Netlify settings need changing for this first test.

Also establish the latest production deployment revision before production cleanup. The earlier summary showed `main@85b77a5`, four commits behind the initial checkout, but the live Whitstable Road page already loads; the pasted revision alone does not establish a deployment problem.

The local checkout still uses the old remote name `curwengrouplewesopp`; GitHub resolves it to [a9wills/curwengroupopportunities](https://github.com/a9wills/curwengroupopportunities). Both names returned the same repository ID during the initial review. Terminal fetch, commits and pushing the feature branch were verified during setup. The connected GitHub integration rejected pull request creation with an integration-permissions error; the installed GitHub CLI successfully created the draft pull request instead.

The first workflow test succeeded on 14 December 2026: [draft pull request #1](https://github.com/a9wills/curwengroupopportunities/pull/1) produced a successful [Whitstable Road Deploy Preview](https://deploy-preview-1--curwengroup.netlify.app/properties/whitstableRoad), which was opened and checked in the browser. This is a preview deployment of the setup branch, separate from production. The first verified preview revision was `fe196ac`; the preview URL updates when subsequent branch commits deploy successfully.

Consider a rule requiring pull requests for `main`, with force pushes and deletion blocked. For a solo workflow, avoid requiring an approval from another person unless that reviewer exists. Configure required checks only after they are running successfully. See [GitHub protected branches](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches).

See [docs/REPOSITORY_REVIEW.md](docs/REPOSITORY_REVIEW.md) for the initial findings and a gradual cleanup plan.
