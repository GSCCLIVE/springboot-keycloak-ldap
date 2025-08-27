#!/bin/bash
# Wait for OpenLDAP to start
sleep 5

# Import the LDIF
ldapadd -x -D "cn=admin,dc=local,dc=devtest" -w admin -f /container/init.ldif || true

# Keep container running
tail -f /dev/null
