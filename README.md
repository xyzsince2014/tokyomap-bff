# tokyomap-bff

<img alt="GitHub top language" src="https://img.shields.io/github/languages/top/xyzsince2014/tokyomap-bff">
<img alt="GitHub tag (latest by date)" src="https://img.shields.io/github/v/tag/xyzsince2014/tokyomap-bff">

Backend resources for https://tokyomap.live

## How to dev

### mTLS setup

```bash
# generate this RP's key + CSR (private key stays here)
./generate-rp-certificate.sh

# hand the CSR `tokyomap.csr` to tallyme-dev and get it signed back (cf. tallyme-dev README)
# the signed certificate `tokyomap.crt` + key must live in app/certs/
```

dev.env must have
```bash
RP_CLIENT_CERT_PATH=./certs/tokyomap.crt
RP_CLIENT_KEY_PATH=./certs/tokyomap.key
```

### Register tokyomap to Idp

1. Register as below in tallyme admin console (Clients > Register):
```
Client URI: http://localhost:3000
Redirect URIs: http://localhost:3000/api/auth/callback
Scope: openid profile email
Grant Types: authorization_code refresh_token
Response Types: code
Token Endpoint Auth Method: private_key_jwt
```

2. Put the generate `private_key.pem` in app/secrets/

3. Update `app/dev.env` (copied from `app/dev.env.example`) with the generated Client ID, Client Secret, etc.

### Run
```zsh
cd app
pnpm start
```

## Related repositories

- [tallyme-idp](https://github.com/xyzsince2014/tallyme-idp)
- [tallyme-resource](https://github.com/xyzsince2014/tallyme-resource)
- [tallyme-dev](https://github.com/xyzsince2014/tallyme-dev)
