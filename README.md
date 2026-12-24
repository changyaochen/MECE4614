# Industrial Machine Vision course website

The course website is a Quarto project in [site/](site/). With Quarto installed, run these commands from the repository root to preview or render it locally:

```sh
quarto preview site
quarto render site
```

The rendered site is written to `site/_site/`.

## Publish with GitHub Pages

The [publishing workflow](.github/workflows/publish.yml) runs when changes to `site/` or the workflow reach `master`. It renders the site and publishes it to the root of the `gh-pages` branch. Make changes on a feature branch and merge them into `master` to publish.

For initial setup, the remote `gh-pages` branch must exist. In GitHub, open **Settings → Pages → Build and deployment** and select **Deploy from a branch**, then choose **gh-pages** and **/ (root)**.

To run the workflow manually, open **Actions → Publish Quarto site → Run workflow** and select `master`.
