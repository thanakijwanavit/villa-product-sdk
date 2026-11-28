# Dependencies

The package and developer dependencies are intentionally separate. Regenerate
this page offline from the repository root:

```sh
python3 scripts/render-dependencies.py > docs/architecture/dependencies.md
```

`setup.py` reads runtime metadata from `settings.ini`.
`requirements-dev.txt` pins the Python 3.12 smoke/test environment, including
transitive packages. Its urllib3 pin intentionally differs from the package
pin. The legacy notebook toolchain is separate from these pins. The Ruby
reference-site inventory comes from `docs/Gemfile` and `docs/Gemfile.lock`.
Gortex is a navigation tool and is not an SDK dependency.

## SDK package metadata

- `Python >= 3.6 (declared floor)`
- `dataclasses-json>=0.3.7,<0.7`
- `boto3>=1.20.0,<2`
- `requests>=2.25.0,<3`
- `lambdasdk>=0.1.2,<0.2`
- `s3bz>=0.1.0,<0.1.6`
- `ujson>=5.8.0,<7`
- `awsSchema>=0.0.13,<0.1`
- `urllib3==1.25.10`
- `nicHelper>=0.0.99,<0.1`

## Python 3.12 development and test pins

- `attrs==26.1.0`
- `awsSchema==0.0.27`
- `beartype==0.23.1`
- `boto3==1.43.123`
- `botocore==1.43.123`
- `cachetools==7.2.8`
- `certifi==2026.10.23`
- `charset-normalizer==3.5.2`
- `colorama==0.4.6`
- `dataclasses-json==0.6.7`
- `dataclasses-jsonschema==2.16.0`
- `dpath==2.2.0`
- `genson==1.4.0`
- `idna==3.20`
- `iniconfig==2.3.1`
- `jmespath==1.1.0`
- `jsonschema==4.26.0`
- `jsonschema-specifications==2025.9.1`
- `lambdasdk==0.1.4`
- `marshmallow==3.26.2`
- `mypy-extensions==1.1.0`
- `nicHelper==0.0.123`
- `packaging==26.3`
- `pillow==13.0.0`
- `pluggy==1.7.0`
- `pycryptodome==4.2.0`
- `pygments==2.21.0`
- `pytest==9.2.0`
- `python-dateutil==2.9.0.post0`
- `pyyaml==6.0.3`
- `referencing==0.37.0`
- `requests==2.34.2`
- `rpds-py==2026.9.1`
- `s3bz==0.1.5`
- `s3transfer==0.19.3`
- `six==1.17.0`
- `typing-extensions==4.16.0`
- `typing-inspect==0.9.0`
- `ujson==6.0.0`
- `urllib3==2.8.0`

## Reference-site direct Ruby dependencies

- `gem 'github-pages', group: :jekyll_plugins`
- `gem "nokogiri", "< 1.10.9"`
- `gem "jekyll", ">= 3.7"`
- `gem "kramdown", ">= 2.3.0"`

## Reference-site Ruby lockfile

- `Bundler 2.0.2`
- `activesupport (6.0.3.2)`
- `addressable (2.7.0)`
- `coffee-script (2.4.1)`
- `coffee-script-source (1.11.1)`
- `colorator (1.1.0)`
- `commonmarker (0.17.13)`
- `concurrent-ruby (1.1.7)`
- `dnsruby (1.61.4)`
- `em-websocket (0.5.1)`
- `ethon (0.12.0)`
- `eventmachine (1.2.7)`
- `execjs (2.7.0)`
- `faraday (1.0.1)`
- `ffi (1.13.1)`
- `forwardable-extended (2.6.0)`
- `gemoji (3.0.1)`
- `github-pages (207)`
- `github-pages-health-check (1.16.1)`
- `html-pipeline (2.14.0)`
- `http_parser.rb (0.6.0)`
- `i18n (0.9.5)`
- `jekyll (3.9.0)`
- `jekyll-avatar (0.7.0)`
- `jekyll-coffeescript (1.1.1)`
- `jekyll-commonmark (1.3.1)`
- `jekyll-commonmark-ghpages (0.1.6)`
- `jekyll-default-layout (0.1.4)`
- `jekyll-feed (0.13.0)`
- `jekyll-gist (1.5.0)`
- `jekyll-github-metadata (2.13.0)`
- `jekyll-mentions (1.5.1)`
- `jekyll-optional-front-matter (0.3.2)`
- `jekyll-paginate (1.1.0)`
- `jekyll-readme-index (0.3.0)`
- `jekyll-redirect-from (0.15.0)`
- `jekyll-relative-links (0.6.1)`
- `jekyll-remote-theme (0.4.1)`
- `jekyll-sass-converter (1.5.2)`
- `jekyll-seo-tag (2.6.1)`
- `jekyll-sitemap (1.4.0)`
- `jekyll-swiss (1.0.0)`
- `jekyll-theme-architect (0.1.1)`
- `jekyll-theme-cayman (0.1.1)`
- `jekyll-theme-dinky (0.1.1)`
- `jekyll-theme-hacker (0.1.1)`
- `jekyll-theme-leap-day (0.1.1)`
- `jekyll-theme-merlot (0.1.1)`
- `jekyll-theme-midnight (0.1.1)`
- `jekyll-theme-minimal (0.1.1)`
- `jekyll-theme-modernist (0.1.1)`
- `jekyll-theme-primer (0.5.4)`
- `jekyll-theme-slate (0.1.1)`
- `jekyll-theme-tactile (0.1.1)`
- `jekyll-theme-time-machine (0.1.1)`
- `jekyll-titles-from-headings (0.5.3)`
- `jekyll-watch (2.2.1)`
- `jemoji (0.11.1)`
- `kramdown (2.3.0)`
- `kramdown-parser-gfm (1.1.0)`
- `liquid (4.0.3)`
- `listen (3.2.1)`
- `mercenary (0.3.6)`
- `mini_portile2 (2.4.0)`
- `minima (2.5.1)`
- `minitest (5.14.1)`
- `multipart-post (2.1.1)`
- `nokogiri (1.10.8)`
- `octokit (4.18.0)`
- `pathutil (0.16.2)`
- `public_suffix (3.1.1)`
- `rb-fsevent (0.10.4)`
- `rb-inotify (0.10.1)`
- `rexml (3.2.4)`
- `rouge (3.19.0)`
- `ruby-enum (0.8.0)`
- `rubyzip (2.3.0)`
- `safe_yaml (1.0.5)`
- `sass (3.7.4)`
- `sass-listen (4.0.0)`
- `sawyer (0.8.2)`
- `simpleidn (0.1.1)`
- `terminal-table (1.8.0)`
- `thread_safe (0.3.6)`
- `typhoeus (1.4.0)`
- `tzinfo (1.2.7)`
- `unf (0.1.4)`
- `unf_ext (0.0.7.7)`
- `unicode-display_width (1.7.0)`
- `zeitwerk (2.4.0)`
