NAME           := osv-scalibr
VERSION        := 0.5.4
SPEC_FILE      := osv-scalibr.spec
VENDOR_ARCHIVE := $(NAME)-$(VERSION)-vendor.tar.bz2

RPMBUILD       ?= rpmbuild
RPMTOPDIR      ?= $(HOME)/rpmbuild
SPECDIR        := $(RPMTOPDIR)/SPECS
SOURCEDIR      := $(RPMTOPDIR)/SOURCES
SRPMDIR        := $(RPMTOPDIR)/SRPMS

.PHONY: help vendor prep srpm rpm fedora-review clean

help:
	@echo "  vendor         - Rebuild vendor archive (network once)"
	@echo "  prep           - Stage Spec + Sources into rpmbuild tree"
	@echo "  srpm           - Build SRPM for Fedora review"
	@echo "  rpm            - Local rpmbuild binary package"
	@echo "  fedora-review  - Run fedora-review against the SRPM"
	@echo "  clean          - Remove local tarball copies from cwd"

vendor: $(SPEC_FILE) go-vendor-tools.toml
	spectool -g --source 0 $(SPEC_FILE)
	go_vendor_archive create --config go-vendor-tools.toml $(SPEC_FILE)
	mkdir -p SOURCES
	cp -f $(VENDOR_ARCHIVE) go-vendor-tools.toml SOURCES/
	cp -f SOURCES/0001-Include-Rocky-Linux-major-version-in-OSV-ecosystem-m.patch SOURCES/ 2>/dev/null || true

prep:
	@test -f SOURCES/$(VENDOR_ARCHIVE) || $(MAKE) vendor
	mkdir -p "$(SPECDIR)" "$(SOURCEDIR)"
	cp $(SPEC_FILE) "$(SPECDIR)/"
	cp SOURCES/* "$(SOURCEDIR)/"
	cd "$(SOURCEDIR)" && spectool -g --source 0 "$(SPECDIR)/$(SPEC_FILE)"

srpm: prep
	$(RPMBUILD) -bs $(SPECDIR)/$(SPEC_FILE)
	@ls -1 $(SRPMDIR)/$(NAME)-$(VERSION)-*.src.rpm | tail -1

rpm: prep
	$(RPMBUILD) -ba $(SPECDIR)/$(SPEC_FILE)

fedora-review: srpm
	@srpm=$$(ls -1 $(SRPMDIR)/$(NAME)-$(VERSION)-*.src.rpm | tail -1); \
	  rm -rf fedora-review-out; \
	  fedora-review -n $(NAME) -r "$$srpm" -o fedora-review-out; \
	  echo "Review output: fedora-review-out/"

clean:
	rm -f $(NAME)-$(VERSION).tar.gz $(VENDOR_ARCHIVE)
