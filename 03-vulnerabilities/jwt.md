# 🪙 JSON Web Token (JWT) Attacks

## Where to look
`Authorization: Bearer`, cookies, any base64 `xxx.yyy.zzz` token.

## Tests
- **`alg: none`**: set header alg to `none`/`None`/`nOnE`, strip signature → forged token accepted?
- **Algorithm confusion (RS256→HS256)**: sign with the *public key* as the HMAC secret. Get the public key from `/jwks.json`, a cert, or derive it.
- **Weak HMAC secret**: crack with `hashcat -m 16500` / jwt_tool wordlist.
- **`kid` injection**: path traversal (`kid: ../../dev/null`), SQLi, command injection in key lookup.
- **`jku`/`x5u` header**: point to attacker-hosted JWKS → sign with your own key (if host not validated).
- **Claims tampering**: change `sub`, `role`, `isAdmin`, `user_id`, `scope` after breaking signature.
- **No expiry / no revocation**: replay old tokens; `exp` not checked.
- **Confused `aud`/`iss`**: token from one service accepted by another.

## Tooling
```bash
jwt_tool <token> -M at            # all tests
jwt_tool <token> -X a             # alg:none
jwt_tool <token> -C -d wordlist   # crack HS256 secret
hashcat -a 0 -m 16500 token.txt wordlist.txt
```
Also the Burp **JWT Editor** extension.

## Impact
Privilege escalation / auth bypass / ATO (High–Critical) when you can forge valid tokens.

## Fix
Pin the algorithm server-side, reject `none`, separate keys per alg, validate `iss`/`aud`/`exp`, don't trust `jku`/`kid` for key location, strong secrets, short TTL + refresh/revocation.

## References
- [PortSwigger JWT](https://portswigger.net/web-security/jwt) · [jwt_tool wiki](https://github.com/ticarpi/jwt_tool/wiki)
