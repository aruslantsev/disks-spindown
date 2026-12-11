.PHONY: all rpm deb clean

all: rpm deb

VERSION != cat Version

rpm:
	sed -e "s/{{ VERSION }}/${VERSION}/g" build/disks-spindown.spec.template > build/disks-spindown.spec
	rpmbuild -ba --build-in-place build/disks-spindown.spec
	cp ${HOME}/rpmbuild/RPMS/noarch/disks-spindown-${VERSION}-1.noarch.rpm build/

deb:
	sed -e "s/{{ VERSION }}/${VERSION}/g" build/control.template > build/control
	rm -rf disks-spindown_$(VERSION)-1_all
	mkdir -p disks-spindown_$(VERSION)-1_all/usr/bin
	cp src/disks-spindown disks-spindown_$(VERSION)-1_all/usr/bin
	mkdir -p disks-spindown_$(VERSION)-1_all/usr/lib/systemd/system
	cp src/systemd/disks-spindown.service disks-spindown_$(VERSION)-1_all/usr/lib/systemd/system
	mkdir -p disks-spindown_$(VERSION)-1_all/etc/init.d
	cp src/init.d/disks-spindown disks-spindown_$(VERSION)-1_all/etc/init.d/disks-spindown
	chmod 755 disks-spindown_$(VERSION)-1_all/etc/init.d/disks-spindown
	mkdir -p disks-spindown_$(VERSION)-1_all/etc
	cp src/conf.d/disks-spindown disks-spindown_$(VERSION)-1_all/etc/disks-spindown.conf
	mkdir disks-spindown_$(VERSION)-1_all/DEBIAN
	cp build/control disks-spindown_$(VERSION)-1_all/DEBIAN/control
	dpkg-deb --build --root-owner-group disks-spindown_$(VERSION)-1_all
	rm -rf disks-spindown_$(VERSION)-1_all
	mv disks-spindown_${VERSION}-1_all.deb build/

clean:
	rm -f build/disks-spindown.spec build/control
	rm -f build/disks-spindown-*.noarch.rpm build/disks-spindown_*.deb
	rm -rf disks-spindown_*-1_all
