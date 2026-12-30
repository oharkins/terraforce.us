# 2026-12-29

Directory URLs such as `/contact/` return 404 on this CloudFront setup. The origin is the S3 REST endpoint, not the S3 website endpoint, so CloudFront does not rewrite `/contact/` to `/contact/index.html`. Link inner pages to the `index.html` file.
