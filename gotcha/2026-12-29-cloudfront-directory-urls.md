# 2026-12-29

Directory URLs such as `/contact/` need a CloudFront viewer-request rewrite to `/contact/index.html`. The origin is the S3 REST endpoint with origin access control, and that origin does not rewrite directory requests on its own. Keep the bucket private. Do not switch the origin to the S3 website endpoint.
