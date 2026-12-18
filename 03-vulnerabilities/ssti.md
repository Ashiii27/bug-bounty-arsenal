# 🧨 Server-Side Template Injection (SSTI)

## What it is
User input is embedded into a server-side template and evaluated, often leading to RCE.

## Where to look
Email/notification templates, "custom message" fields, invoice/PDF generators, CMS themes, report builders, anywhere the app renders user text with variables (`Hi {{name}}`), subject lines, usernames rendered in confirmation pages.

## How to test
1. Inject math and see if it evaluates:
   - `${7*7}`, `{{7*7}}`, `<%= 7*7 %>`, `#{7*7}`, `*{7*7}`
   - `49` in output = likely SSTI (not just reflected `{{7*7}}`).
2. Identify the engine with the [PortSwigger decision tree](https://portswigger.net/research/server-side-template-injection) / polyglots:
   - `${{<%[%'"}}%\` — breaks differently per engine
3. Confirm engine (Jinja2, Twig, Freemarker, Velocity, Thymeleaf, ERB, Handlebars, Pug, Mako, etc.), then use the **minimal** proof of code execution the program expects (e.g. read a non-sensitive value, run `id`). Stop there.

## Common contexts
- Python **Jinja2/Flask**: object traversal to reach OS functions
- Java **Freemarker/Velocity/Thymeleaf**: template directives that expose runtime
- Ruby **ERB**, JS **Handlebars/Pug**, PHP **Twig/Smarty**

For exact payloads per engine use [tplmap](https://github.com/epinna/tplmap) (automated detect/exploit) and [PayloadsAllTheThings SSTI](https://github.com/swisskyrepo/PayloadsAllTheThings/tree/master/Server%20Side%20Template%20Injection).

## Impact
Usually RCE (critical). Sometimes limited to sandbox read / info disclosure.

## Fix
Don't let users control template structure. Use logic-less templates, sandboxed engines, pass user data as *data* not as template, patch the engine.

## References
- [PortSwigger SSTI](https://portswigger.net/web-security/server-side-template-injection)
