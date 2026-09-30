Unreleased Changes
------------------

* Fix - Include the SES envelope recipient (`receipt.recipients`) as `X-Original-To` when the message body is stored in S3.

0.2.2 (2026-12-29)
------------------

* Issue - Avoid duplicate `aws-actionmailbox-ses` entries in client User-Agent framework lists.

0.2.1 (2026-12-21)
------------------

* Issue - Return 400 Bad Request instead of 401 Unauthorized or 500 Internal Server Error for request bodies that are not a JSON object. (#14)

* Issue - Pass S3-stored emails to Action Mailbox as binary so emails with non-UTF-8 bytes no longer fail with 500 Internal Server Error. (#13)

0.2.0 (2026-04-28)
------------------

* Feature - Support client-side-encrypted inbound objects via configurable `s3_client`, with optional `decrypt_fallback_to_plain` for mixed buckets (#5)

0.1.1 (2026-03-31)
------------------

* Fix - Prevent duplicate response errors when handling invalid or malformed SES inbound email requests. (#7)

0.1.0 (2024-11-16)
------------------

* Feature - Initial version of this gem.
