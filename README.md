quicktill-config — till server setup metapackage
================================================

This is a native Debian package that depends on packages required by a
server installation of Quicktill.

It reads configuration settings using debconf and generates or updates
system-level configuration for running a Quicktill server.

Details
-------

### Settings

The configuration settings provided through debconf are placed in
`/etc/quicktill-config/settings`, which can be sourced by scripts that
need to use the settings without accessing debconf directly (for
example, scripts that run as the unprivileged till user).

### Till user

The account for the unprivileged till user will be created if it does
not exist, with a disabled password. Set a password using `passwd` if
required, or install a suitable key in
`/home/${tilluser}/.ssh/authorized_keys`.

### Postgresql

The postgresql configuration will be updated to ensure that the till
database can be accessed from the till client network.

The unprivileged till user account will be added as a postgresql role,
with the ability to create databases, if it does not already exist as
a role.

### Nginx

The package will create or update
`/etc/nginx/sites-available/tillweb`. When the file is created, it
will be symlinked from `/etc/nginx/sites-enabled/tillweb`

The configuration for tillweb will use
`/var/lib/quicktill-config/certs/privkey.pem` and
`/var/lib/quicktill-config/certs/fullchain.pem` for its SSL
configuration. If these do not exist, they will be created and
symlinked to `/etc/ssl/private/ssl-cert-snakeoil.key` and
`/etc/ssl/certs/ssl-cert-snakeoil.pem` respectively.

The package will create or update
`/etc/nginx/sites-available/till-boot`. When the file is created, it
will be symlinked from `/etc/nginx/sites-enabled/till-boot`.

The package will ensure `/etc/nginx/sites-enabled/default` does not
exist.

`/etc/nginx/ssl/dhparam.pem` will be created if it does not exist.

### Letsencrypt

If the user requests that letsencrypt support is enabled, the tillweb
domain will be added to `/etc/dehydrated/domains.txt`,
quicktill-specific configuration will be created in
`/etc/dehydrated/conf.d/10-quicktill.sh`, a certificate will be
created, and the symlinks in `/var/lib/quicktill-config/certs/` will
be updated to point at the new certificate.

A weekly background job will check for certificate expiration and
renew it if required.
