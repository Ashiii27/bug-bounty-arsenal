# 📝 Writing Nuclei Templates

Nuclei runs YAML templates against targets. Writing your own lets you re-detect a bug across a whole scope and monitor for regressions.

## Anatomy
```yaml
id: example-exposed-config

info:
  name: Exposed Example Config File
  author: ashiii27
  severity: high
  description: Detects a publicly readable config that leaks secrets.
  tags: exposure,config

http:
  - method: GET
    path:
      - "{{BaseURL}}/config.json"
    matchers-condition: and
    matchers:
      - type: word
        part: body
        words:
          - "\"apiKey\""
          - "\"secret\""
        condition: and
      - type: status
        status:
          - 200
```

Run it:
```bash
nuclei -u https://target.com -t example-exposed-config.yaml
nuclei -l live.txt -t ./my-templates/ -rl 50
```

## Useful building blocks
- **Matchers**: `word`, `regex`, `status`, `dsl`, `binary`; combine with `matchers-condition: and/or`; `negative: true` to invert.
- **Extractors**: pull values (`regex`, `kval`, `json`) to confirm/show impact.
- **Multi-step**: list several requests; use `req-condition: true` and DSL across responses.
- **Fuzzing (`fuzzing:`)**: Nuclei supports parameter fuzzing for reflected/injection checks on known URLs.
- **OOB with interactsh**: use `{{interactsh-url}}` in the payload and an `interactsh_protocol` matcher for blind SSRF/RCE/XXE.
- **DSL**: `dsl` matchers for logic (`len(body) > 0 && status_code == 200`).
- **Variables / payloads**: `payloads:` + `attack: batteringram/clusterbomb` for wordlist-driven checks.

## Tips
- Test with `-debug` / `-v` to see requests and matcher results.
- Validate YAML: `nuclei -validate -t your-template.yaml`.
- Keep templates **generic** (no target-specific data) if you'll commit them here → `../templates/example-nuclei-template.yaml`.
- Lint/contribute to the official repo: [nuclei-templates](https://github.com/projectdiscovery/nuclei-templates).
- Reuse: when you find a bug class manually, template it, then sweep the rest of the scope (and re-run on monitoring).

## Docs
[Nuclei templating guide](https://docs.projectdiscovery.io/templates/introduction)
