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

Submitting a change
-------------------

1. Create a branch from ``master``, change the port and commit it. Use a
   subject such as ``category/portname: Update to 1.2.3``.
2. Test the change, in the port directory::

       portlint -AC
       make test
       make clean

   ``make test`` is useful only if the port defines tests. ``testport`` does
   not run them.
3. Run ``poudriere testport`` as described above. Add ``-b latest`` to fetch
   official packages for the dependencies. Dependencies that were updated
   recently are still built locally, which can take a long time for ports with
   many dependencies.
4. Create the patch. It applies to the official tree, because the paths are
   the same::

       git format-patch -1 -o ~ branch-name

5. Submit it to https://bugs.freebsd.org and push the branch.
6. Once it is committed, sync ``master`` and delete the branch.

Bump ``PORTREVISION`` if the change alters the package but not the version.
Otherwise users of the installed package do not get the update.

Bugzilla fields
~~~~~~~~~~~~~~~

- Product: Ports & Packages
- Component: Individual Port(s)
- Summary: the subject of the commit
- Description: say that you are the maintainer, what changes and why, and how
  it was tested
- Attachment description (required): the subject of the commit
- Attachment type: patch
- ``maintainer-approval`` flag of the attachment: ``+``

Approving a change from someone else
------------------------------------

1. Apply the attachment to a branch and test it, including the ports that
   depend on it.
2. Set ``maintainer-approval`` of the attachment to ``+``.
3. Set ``maintainer-feedback`` of the report to ``+`` if it was requested, and
   comment on what was tested.

Deprecating a port
------------------

Set ``DEPRECATED`` to the reason and ``EXPIRATION_DATE`` to the planned removal
date, and bump ``PORTREVISION``. The message is part of the package, so users see
it only when they install or upgrade the port. Then submit the change as usual.

There is no fixed notice period. The
Porter's Handbook mentions one month for security issues and two months for
build issues. The port is removed by a committer after that date.
