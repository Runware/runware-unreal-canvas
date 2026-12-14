# Security policy

## Report a vulnerability

Do not open a public issue for a security problem. Use the private vulnerability reporting of
GitHub:

1. Open the **Security** tab of this repository.
2. Click **Report a vulnerability**.
3. Write what the problem is and the steps that show it.

The report is private. Only the maintainers of this repository can read it.

## What to report

This repository holds the schemas that Unreal Canvas uses to call the Runware API. Each schema
tells Canvas where to send your Runware API key. If a release sends requests to a host other than
`api.runware.ai`, report it.

## If your API key is exposed

1. Delete the key in the [Runware dashboard](https://runware.ai/api-keys).
2. Create a new key.
3. In Unreal Canvas, open **Settings ▸ Providers** and save the new key on the **Runware API key**
   row.
