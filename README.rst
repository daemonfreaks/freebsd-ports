FreeBSD ports overlay
=====================

This repository holds new ports and updates that I am working on, before they
are submitted to the official FreeBSD ports tree.

Issues, commit messages and pull requests are written in English.

Maintained ports
----------------

I maintain these ports in the official tree:

- deskutils/py-vobject
- devel/py-icalendar
- net-im/pidgin-twitter (to be removed, see issue #5)
- www/py-pyramid

Policy
------

Only ports with work in progress are kept here. A port in an overlay takes
precedence over the same port in the official tree, so an outdated copy would
hide newer official versions.

1. Copy the port from the official tree, or create a new one.
2. Make the changes, test them and submit them to Bugzilla.
3. Remove the port from this repository once it is committed to the official
   tree.

Using the overlay
-----------------

Add the path of this repository to ``/etc/make.conf``::

    OVERLAYS+=/path/to/freebsd-ports

Register it with Poudriere as root::

    poudriere ports -c -p overlay -m null -M /path/to/freebsd-ports

Test a port on top of the official tree, here registered as ``default``::

    poudriere testport -j 152amd64 -p default -O overlay -o category/portname
