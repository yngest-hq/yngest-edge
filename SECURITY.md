# Security

## Reporting a vulnerability

Please do not open a public issue for a security problem.

Write to **hello@yngest.com** with "Security" in the subject. Tell us what you found, which version of the image, which device type, and how to reproduce it. A proof of concept helps but is not required.

What happens next:

- We confirm that we received your report.
- We tell you what we found and what we plan to do. Fixes go into a new release of the image and the block, with a note in the [changelog](CHANGELOG.md).
- We credit you in the release notes, unless you prefer not to be named.

## Supported versions

The image is in alpha. Only the latest release gets security fixes.

| Version | Security fixes |
|---|---|
| 0.1.x | yes |

## What counts

Anything that lets someone read or change the box's key, certificate, twin or buffered readings without permission, make the box trust a server it should not trust, reach the local API from outside the box, or enrol a box without a valid claim code. Problems in balenaOS go to balena.
