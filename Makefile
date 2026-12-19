# SPDX-License-Identifier: AGPL-3.0

#    -----------------------------------------------------
#    Copyright © 2024, 2025, 2026  Pellegrino Prevete
#
#    All rights reserved
#    -----------------------------------------------------
#
#    This program is free software: you can redistribute
#    it and/or modify it under the terms of the
#    GNU Affero General Public License as published by
#    the Free Software Foundation, either version 3 of
#    the License, or (at your option) any later version.
#
#    This program is distributed in the hope that it
#    will be useful, but WITHOUT ANY WARRANTY;
#    without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#    See the GNU Affero General Public License for
#    more details.
#
#    You should have received a copy of the
#    GNU Affero General Public License
#    along with this program.
#    If not, see <https://www.gnu.org/licenses/>.

SHELL ?= bash
_VERSION ?= 0.0.0
_PROJECT=dogeos
_GHPAGES_CUSTOM_DOMAIN ?= true
_DOMAIN_ROOT ?= humaninstrumentalityproject.org
_DOMAIN ?= $(_PROJECT).$(_DOMAIN_ROOT)
_DATA_DOMAIN ?= $(_PROJECT).data.$(_DOMAIN_ROOT)
_GITHUB_NS ?= themartiancompany
_GHPAGES_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)
_GHPAGES_DATA_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)-data
_HTTP_URL ?= https://$(_DOMAIN)
_DATA_HTTP_URL ?= https://$(_DATA_DOMAIN)
HTML_GENERATOR ?= pandoc
PREFIX ?= /usr/local
_PROJECT=ur
SOLIDITY_COMPILER_BACKEND ?= solc
DATA_DIR=$(DESTDIR)$(PREFIX)/share
ICONS_DIR=$(DATA_DIR)/icons
DOC_DIR=$(DATA_DIR)/doc/$(_PROJECT)
BIN_DIR=$(DESTDIR)$(PREFIX)/bin
LIB_DIR=$(DESTDIR)$(PREFIX)/lib/$(_PROJECT)
MAN_DIR?=$(DATA_DIR)/man
BUILD_DIR=build

MD_FILES=\
  $(wildcard \
      *.md)
RST_FILES=\
  $(wildcard \
      *.rst)
SCRIPT_FILES=\
  $(wildcard \
      $(_PROJECT)/*)

_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_DIR=\
  install \
    -vdm755
_INSTALL_EXE=\
  install \
    -vDm755
_MAKE_EXE=\
  chmod \
    755
_MAKE_LINK=\
  ln \
    -sv

_INSTALL_CONTRACTS_DEPLOYMENT_FUN:=\
  install-contracts-deployments-$(SOLIDITY_COMPILER_BACKEND)
_BUILD_TARGETS:=\
  npm \
  contracts \
  html
_BUILD_TARGETS_ALL:=\
  all \
  $(_BUILD_TARGETS)
_CHECK_TARGETS:=\
  shellcheck
_CHECK_TARGETS_ALL:=\
  check \
  $(_CHECK_TARGETS)
_CLEAN_TARGETS_ALL:=\
  clean
_INSTALL_CONTRACTS_TARGETS:=\
  $(_INSTALL_CONTRACTS_DEPLOYMENT_FUN) \
  install-contracts-deployments-config \
  install-contracts-sources
_INSTALL_CONTRACTS_TARGETS_ALL:=\
  install-contracts \
  install-contracts-deployments-hardhat \
  install-contracts-deployments-solc \
  install-contracts-deployments-config \
  install-contracts-sources
_INSTALL_DOC_TARGETS:=\
  install-doc \
  install-man
_INSTALL_TARGETS:=\
  $(_INSTALL_DOC_TARGETS) \
  $(_INSTALL_CONTRACTS_TARGETS) \
  install-npm \
  install-scripts \
  install-data
_INSTALL_TARGETS_ALL:=\
  publish \
  $(_PUBLISH_TARGETS)
_UNINSTALL_TARGETS:=\
  uninstall-man
_INSTALL_TARGETS_ALL:=\
  install \
  $(_INSTALL_DOC_TARGETS) \
  $(_INSTALL_CONTRACTS_TARGETS_ALL) \
  install-scripts \
  install-data
_PREPARE_TARGETS:=\
  prepare-all \
  prepare-data \
  prepare-man \
  prepare-scripts
_PREPARE_TARGETS_ALL:=\
  prepare \
  $(_PREPARE_TARGETS)
_PUBLISH_TARGETS:=\
  gh-pages \
  publish-gh-pages
_UNINSTALL_TARGETS:=\
  uninstall-man
_UNINSTALL_TARGET_ALL:=\
  $(_UNINSTALL_TARGETS) \
  uninstall
_PHONY_TARGETS:=\
  $(_BUILD_TARGETS_ALL) \
  $(_CHECK_TARGETS_ALL) \
  $(_CLEAN_TARGETS_ALL) \
  $(_INSTALL_TARGETS_ALL) \
  $(_PREPARE_TARGET_ALL) \
  $(_PUBLISH_TARGET_ALL) \
  $(_UNINSTALL_TARGETS_ALL)

all: $(_BUILD_TARGETS)

install: $(_INSTALL_TARGETS)

check: $(_CHECK_TARGETS)

install-contracts: $(_INSTALL_CONTRACTS_TARGETS)

clean:

	rm \
	  -rf \
	  "$(BUILD_DIR)"

shellcheck:

	shellcheck \
	  -s \
	    bash \
	  $(SCRIPT_FILES)

prepare: prepare-man prepare-scripts

prepare-all:

	git \
	  submodule \
	  --init \
	  --recursive || \
	true

prepare-data:

	git \
	  submodule \
	    update \
	    --init \
	      "data" || \
	true

prepare-man:

	git \
	  submodule \
	    update \
	    --init \
	      "man" || \
	true

prepare-scripts:

	git \
	  submodule \
	    update \
	    --init \
	      "$(_PROJECT)/nodejs" || \
	true

html:

	mkdir \
	  -p \
	  "build"
	sed \
	  "s/insert.version.here/$(_VERSION)/g" \
	  "variables.rst" > \
	  "build/variables.rst"; \
	_HTTP_URL="$(_HTTP_URL)"; \
	_DATA_HTTP_URL="$(_DATA_HTTP_URL)"; \
	if [[ "$(_GHPAGES_CUSTOM_DOMAIN)" == "true" ]]; then \
	  _HTTP_URL="$(_GHPAGES_HTTP_URL)"; \
	  _DATA_HTTP_URL="$(_GHPAGES_DATA_HTTP_URL)"; \
	fi; \
	sed \
	  "s|insert.domain.here|$${_HTTP_URL}|g" \
	  -i \
	  "build/variables.rst"; \
	sed \
	  "s|insert.data.domain.here|$${_DATA_HTTP_URL}|g" \
	  -i \
	  "build/variables.rst"; \
	cp \
	  -r \
	  "COPYING" \
	  $(MD_FILES) \
	  $(RST_FILES) \
	  *".html" \
	  *".tags" \
	  "data/favicon.ico" \
	  "data/dark-mode.html" \
	  "build"; \
	for _file in *"tags.html" *.rst *.md; do \
	  sed \
	    "s|insert.domain.here|$${_HTTP_URL}|g" \
	    -i \
	    "build/$${_file}"; \
	  sed \
	    "s|insert.data.domain.here|$${_DATA_HTTP_URL}|g" \
	    -i \
	    "build/$${_file}"; \
	done; \
	make \
	  build-html-md-$(HTML_GENERATOR); \
	make \
	  build-html-rst-$(HTML_GENERATOR); \
	cp \
	  "build/README.html" \
	  "build/index.html"; \
	rm \
	  -vf \
	  "$${PWD}/build/"*".tags.html" \
	  "$${PWD}/build/dark-mode.html" \
	  "$${PWD}/build/"*.md \
	  "$${PWD}/build/"*.rst;

build-html-md-pandoc:

	cd \
	  "build"; \
	for _file in $(MD_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  sed \
	    "s/.md)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  sed \
	    "s/.rst)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  cat \
	    "$${PWD}/$${_file%.md}.tags" \
	    "$${PWD}/$${_file}" > \
	    "$${PWD}/$${_file%.md}.web.md"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file%.md}.web.md" \
	    -H \
	      "$${PWD}/$${_file%.md}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -V \
	      title:"" \
	    -o \
	      "$${PWD}/$${_file%.md}.html"; \
	done

build-html-rst-pandoc:

	cd \
	  "build"; \
	for _file in $(DOCS_RST_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  rst2html \
	    "$${PWD}/$${_file}" \
	    "$${PWD}/$${_file%.rst}.html"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file}" \
	    -H \
	      "$${PWD}/$${_file%.rst}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -o \
	      "$${PWD}/$${_file%.rst}.html"; \
	done

contracts:

	git \
	  submodule \
	    update \
	    --init \
	      "contracts" || \
	true
	cd \
	  "contracts"; \
	make \
	  contracts

gh-pages:

	git \
	  clone \
	    "https://github.com/$(_GITHUB_NS)/$(_PROJECT)" \
	    --branch \
	      "gh-pages" \
	    "build" || \
	true; \
	git \
	  init \
	    "build" \
	    --initial-branch \
	      "gh-pages" || \
	true; \
	git \
	  -C \
	    "build" \
	  remote \
	    add \
	      "origin-$(_GITHUB_NS)" \
	      "github:$(_GITHUB_NS)/$(_PROJECT)" || \
	true; \
	git \
	  -C \
	    "build" \
	  pull \
	    "origin-$(_GITHUB_NS)" \
	      "gh-pages" || \
	true; \
	make \
	  html; \
	cd \
	  build; \
	git \
	  add \
	    "COPYING" \
            "favicon.ico" \
	    *".html"; \
	git \
 	  commit \
	    -a \
	    -S \
	    -m \
	    "Build HTML pages."

npm:

	git \
	  submodule \
	    update \
	    --init \
	      "$(_PROJECT)/nodejs" || \
	true
	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  build-npm
	mv \
	  "build" \
	  "../.."

install-contracts-sources:

	git \
	  submodule \
	    update \
	    --init \
	      "contracts" || \
	true
	cd \
	  "contracts"; \
	make \
	  install-contracts-sources

install-contracts-deployments-config:

	git \
	  submodule \
	    update \
	    --init \
	      "contracts" || \
	true
	cd \
	  "contracts"; \
	make \
	  install-contracts-deployments-config

install-contracts-deployments-solc:

	git \
	  submodule \
	    update \
	    --init \
	      "contracts" || \
	true
	cd \
	  "contracts"; \
	make \
	  install-contracts-deployments-solc

install-contracts-deployments-hardhat:

	git \
	  submodule \
	    update \
	    --init \
	      "contracts" || \
	true
	cd \
	  "contracts"; \
	make \
	  install-contracts-deployments-hardhat

install-doc:

	$(_INSTALL_FILE) \
	  $(DOC_FILES) \
	  -t $(DOC_DIR)

install-man:

	$(_INSTALL_DIR) \
	  "$(MAN_DIR)/man1"
	rst2man \
	  "man/$(_PROJECT).1.rst" \
	  "$(MAN_DIR)/man1/$(_PROJECT).1"
	rst2man \
	  "man/$(_PROJECT)-package-info.1.rst" \
	  "$(MAN_DIR)/man1/$(_PROJECT)-package-info.1"
	rst2man \
	  "man/$(_PROJECT)-packages.1.rst" \
	  "$(MAN_DIR)/man1/$(_PROJECT)-packages.1"
	rst2man \
	  "man/$(_PROJECT)-publishers.1.rst" \
	  "$(MAN_DIR)/man1/$(_PROJECT)-publishers.1"
	rst2man \
	  "man/$(_PROJECT)-purchase.1.rst" \
	  "$(MAN_DIR)/man1/$(_PROJECT)-purchase.1"

install-npm:

	git \
	  submodule \
	    update \
	    --init \
	      "$(_PROJECT)/nodejs" || \
	true
	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  install-npm
	mv \
	  "build" \
	  "../.."


install-scripts:

	cd \
	  "$(_PROJECT)/bash"; \
	$(_INSTALL_EXE) \
	  "$(_PROJECT)" \
	  "$(BIN_DIR)/$(_PROJECT)"; \
	$(_INSTALL_EXE) \
	  "$(_PROJECT)-package-info" \
	  "$(BIN_DIR)/$(_PROJECT)-package-info"; \
	$(_INSTALL_EXE) \
	  "$(_PROJECT)-packages" \
	  "$(BIN_DIR)/$(_PROJECT)-packages"; \
	$(_INSTALL_EXE) \
	  "$(_PROJECT)-publishers" \
	  "$(BIN_DIR)/$(_PROJECT)-publishers"; \
	$(_INSTALL_EXE) \
	  "$(_PROJECT)-purchase" \
	  "$(BIN_DIR)/$(_PROJECT)-purchase"; \
	$(_MAKE_LINK) \
	  "$(PREFIX)/bin/$(_PROJECT)" \
	  "$(BIN_DIR)/sei"; \
	$(_MAKE_LINK) \
	  "$(PREFIX)/bin/$(_PROJECT)" \
	  "$(BIN_DIR)/6"; \
	cd \
	  "../.."
	# the following files will have to be removed
	cd \
	  "$(_PROJECT)/bash"; \
	$(_INSTALL_EXE) \
	  "gen_key.sh" \
	  "$(LIB_DIR)/gen_key"; \
	$(_INSTALL_EXE) \
	  "build_repo.sh" \
	  "$(LIB_DIR)/mkrepo"; \
	$(_INSTALL_EXE) \
	  "install_pkg.sh" \
	  "$(LIB_DIR)/install"; \
	$(_INSTALL_EXE) \
	  "gen_pacman_conf.sh" \
	  "$(LIB_DIR)/gen_pacman_conf"

install-data:

	$(_INSTALL_FILE) \
	  "data/$(_PROJECT).png" \
	  "$(ICONS_DIR)/$(_PROJECT).png"
	$(_INSTALL_FILE) \
	  "data/$(_PROJECT)-logo.png" \
	  "$(ICONS_DIR)/$(_PROJECT)-logo.png"


publish: publish-gh-pages

publish-gh-pages:

	make \
	  "gh-pages"; \
	cd \
	  "build"; \
	git \
	  push \
	    "origin-$(_GITHUB_NS)" \
	    "gh-pages" \
	    --force

uninstall-man:

	make \
	  prepare
	cd \
	  "man"; \
	make \
	  uninstall

.PHONY: $(_PHONY_TARGETS)
