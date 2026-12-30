FreeBSD ports that I maintain
=============================

This repository holds the ports that I maintain in the official FreeBSD ports
tree, and new ports before they are submitted.

Issues, commit messages and pull requests are written in English.

Branches
--------

- ``master`` follows the official ports tree.
- Updates and new ports are developed in their own branches.

Following the official tree
---------------------------

Update ``/usr/ports``, then run this on ``master``::

    ./sync_from_ports.sh

It updates every port in this repository. Ports that are not in the official
tree are left unchanged, with a warning. Review the changes and commit them.

Testing with Poudriere
----------------------

Register this repository once, as root::

    poudriere ports -c -p overlay -m null -M /path/to/freebsd-ports

Check out the branch to test, then test the port on top of the official tree,
here registered as ``default``::

    poudriere testport -j 152amd64 -p default -O overlay -o category/portname

Do not add this repository to ``OVERLAYS`` in ``/etc/make.conf``. A port in an
overlay takes precedence over the official one, so an outdated copy would be
used for regular builds.
