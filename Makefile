.PHONY: install all

# Places to install to
libdir=usr/lib/quicktill-config
sharedir=usr/share/quicktill-config
bindir=usr/bin

all:

install:
	install -d $(DESTDIR)/$(libdir)
	install -d $(DESTDIR)/$(sharedir)
	install -d $(DESTDIR)/$(bindir)
	install -m 755 scripts/update-postgres-config $(DESTDIR)/$(libdir)/
	install -m 755 scripts/ipaddress $(DESTDIR)/$(libdir)/
	install -m 755 scripts/dehydrated-hook.sh $(DESTDIR)/$(libdir)/
	install -m 755 scripts/weekly-maintenance $(DESTDIR)/$(libdir)/
	install -m 755 scripts/tillweb-service-prestart.sh $(DESTDIR)/$(libdir)/
	install -m 644 scripts/tillweb.service $(DESTDIR)/$(libdir)/
	install -m 644 scripts/tillweb-uwsgi.conf $(DESTDIR)/$(libdir)/
	install -m 644 data/quicktill-repo.asc $(DESTDIR)/$(sharedir)/
	install -m 755 scripts/update-quicktill $(DESTDIR)/$(bindir)/
