# Example

## Setting up LDAP
Access LDAP at `ldap://localhost:389`

Access phpLDAPadmin at `http://localhost:8080` 
Login as `cn=admin,dc=example,dc=org` and password as `admin`

For windows, ensure following file saved in `UTF-8`, `LF`
- `data/init.ldif`
- `import-init.sh`

> Note:
> There is additional `import-init.sh` to deal with windows docker. Where openldap cannot chown `init.ldif`

Other useful troubleshooting commands
To check container `init.ldif`
- `docker exec -it openldap ls -l /container/`

To add user (Verified working)
- `docker exec -it openldap ldapadd -x -D "cn=admin,dc=example,dc=org" -w admin -f /container/init.ldif`