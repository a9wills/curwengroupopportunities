# Initial repository review

Reviewed 14 December 2026 against starting commit `eb56888` (`Updates`). This records the initial state before workflow setup. Approximate sizes refer to the local checkout, not deployment transfer sizes.

## Verified starting state

- The checkout was clean on `main`, matching GitHub's `main` commit.
- The old remote URL and `a9wills/curwengroupopportunities` resolved to the same GitHub repository ID. The connector reported read/write access and public visibility.
- GitHub's `main` branch response reported `protected: false`. Repository rulesets were not separately audited; no protections or permissions were changed.
- The supplied live URL loaded in the browser: <https://curwengroup.netlify.app/properties/bassetsmanorfullsite>.
- The user selected Whitstable Road as the first property for the new process. Both its local preview and <https://curwengroup.netlify.app/properties/whitstableRoad> loaded. Netlify redirected the live address to lowercase; the tracked HTML filename remains unchanged.
- There are 330 tracked files, including 17 HTML pages under `properties/`, 234 files under `images/`, two PDF export scripts, and an existing approved brochure design guide.
- The local folder is approximately 1.4 GB, including 705 MB of Git metadata/history, 481 MB of images/media and 62 MB of temporary material. Large files include two videos of approximately 59 MB and 50 MB and a 36 MB published PDF.
- There was no tracked `netlify.toml`, README, local preview command or pull request template. Netlify may be configured entirely in its dashboard; absence of a config file does not mean deployment is unconfigured.

## Findings to address separately

| Finding | Practical effect | Next action |
| --- | --- | --- |
| 64 tracked files under `tmp/`, plus three tracked `.DS_Store` files | Working extracts and review images add clutter and some unnecessary repository size | Audit all references, then remove only confirmed temporary material in a cleanup branch. New ignore rules do not untrack existing files. |
| Large original images, video files and PDFs | Larger clones and slower page downloads | Create optimized derivatives for one property at a time, compare visually and check every changed reference. Preserve originals appropriately. |
| `dist/` is ignored, but is the PDF exporter's default destination | A locally generated PDF may never reach a Git-based deployment | Give published exports an explicit path under `output/pdf/` and verify their download links. |
| Mixed-case brochure and asset names | Case-only errors can be missed on a case-insensitive Mac filesystem | Preserve exact Git-tracked filenames. Verify hosted paths in a Deploy Preview before release. |
| `properties/wilmingtonHouse.html` references missing `../images/wilmington/Wilmington%20House%20Minimum%20Playspace%20.jpg` | This image cannot resolve from the current checkout | Obtain or identify the intended source and correct it in a targeted brochure fix. No replacement was invented. |
| Public GitHub repository | Any committed research or working documents are publicly readable | Keep confidential source material and internal investment work outside the repository; publish approved output only. |

The link audit read static `src`, `href` and `poster` attributes in tracked site HTML. It found the missing Wilmington image above. It did not validate every CSS or JavaScript URL, remote resource, fragment, layout, or production route, so it is not a complete regression test.

The live lowercase Bassetts Manor URL worked when checked. Its tracked filename is `bassetsManorFullSite.html`. Preserve the existing filename and working shared link; verify current hosting behaviour before changing URL case or adding redirects.

## Cleanup sequence

1. Record the Netlify connection, build command, publish directory, production branch and last successful deploy. Confirm Deploy Previews work with a small draft pull request.
2. Finish and review the workflow setup separately from brochure changes.
3. Audit temporary files and metadata against HTML, CSS, scripts and PDF references. Remove confirmed non-production files through a dedicated pull request with a preview.
4. Fix known broken references in focused brochure changes, checking the original material and any affected PDF.
5. Optimize large media incrementally. Keep public paths stable where possible and check both desktop/mobile rendering and downloads.
6. Consider a staged publish directory only after the existing deployment is understood. Do not change the publish root during the first cleanup.

Removing a large file in a new commit does not erase its older versions from Git history. History rewriting, Git LFS migration, mass renaming and repository replacement are outside this initial setup and need their own migration plan.

## Deployment settings supplied after the initial review

On 14 December 2026, the user supplied [Netlify Developer settings](https://app.netlify.com/projects/curwengroup/configuration/developer-settings) showing base directory `/`, no build command, no explicit publish directory, no runtime or package directory, default functions directory `netlify/functions`, active builds, public deploy logs and all production deployment methods allowed. The repository remains linked using its old redirecting URL. No Netlify settings were changed. These are user-supplied settings rather than an independent dashboard inspection; the effective publish path should be confirmed from a successful deploy log before reorganising files.

A subsequent user-supplied screenshot confirmed production branch `main`, branch deploys set to **Deploy only the production branch**, Deploy Previews set to **Any pull request against your production branch / branch deploy branches**, and untrusted deploys set to **Require approval**. This configuration supports testing the setup through a pull request targeting `main` without enabling branch deploys or changing production settings. Terminal Git access was subsequently verified by a successful `git fetch origin`.

## First preview test completed

The setup commits were pushed successfully to `codex/project-workflow`. The GitHub integration rejected pull request creation with `Resource not accessible by integration`; the installed GitHub CLI successfully created [draft pull request #1](https://github.com/a9wills/curwengroupopportunities/pull/1). Netlify reported `SUCCESS` for the preview of commit `fe196ac`. The [Whitstable Road preview](https://deploy-preview-1--curwengroup.netlify.app/properties/whitstableRoad) was opened in the browser and its cover appearance checked. No existing brochure content was changed, and no merge or production release was performed. This verifies the branch-to-draft-PR-to-preview path; it is not a full regression test of every brochure.

## Still unverified

- The user supplied Netlify's summary showing deployment from the old repository URL and `main@85b77a5`. This is four commits behind the initial checkout, but the live Whitstable Road page loads even though its file was added after that commit. The pasted summary therefore does not establish the current deployed revision. Confirm the current dashboard metadata before diagnosing the apparent difference.
- Effective publish path and current production deployment revision. The dashboard URL and raw build settings have now been supplied; the linked repository and production branch are supported by the user's supplied information, rather than an independent settings inspection.
- Complete regression coverage of existing brochures and published PDFs.

No existing brochure HTML, production assets, PDF outputs, GitHub settings or Netlify settings were changed during the initial workflow setup.
