# Local build helpers. Everything runs inside Docker with the same Ruby
# version as GitHub Actions (read from .ruby-version).
#
#   make serve   -> live preview at http://localhost:4000 (rebuilds on save)
#   make check   -> build, then look for broken internal links and images
#   make update  -> update gem versions (rewrites Gemfile.lock)
#   make clean   -> delete build output and caches

PORT ?= 4000
TTY  := $(shell [ -t 0 ] && echo -it || echo -i)
RUN  := docker run --rm $(TTY) --user $(shell id -u):$(shell id -g) \
	-e HOME=/tmp -e BUNDLE_PATH=/site/vendor/bundle \
	-v "$(CURDIR)":/site -w /site

IMAGE := ruby:$(shell cat .ruby-version)

.PHONY: serve build check update clean

serve:
	$(RUN) -p $(PORT):$(PORT) $(IMAGE) sh -c "bundle install && bundle exec jekyll serve --host 0.0.0.0 --port $(PORT) --force_polling"

build:
	$(RUN) -e JEKYLL_ENV=production $(IMAGE) sh -c "bundle install && bundle exec jekyll build"

check: build
	python3 bin/check_site.py _site

update:
	$(RUN) $(IMAGE) bundle update

clean:
	rm -rf _site .jekyll-cache
