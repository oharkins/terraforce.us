#!/usr/bin/env bash
# One-time setup. Run on a computer that already has AWS credentials.
#   ./infra/setup.sh
#
# Uses the existing Route 53 hosted zone Z04890321BUH6CIRW2GPV.
# This script does not create a hosted zone.
set -euo pipefail

cd "$(dirname "$0")/.."
STACK=terraforce-us
REGION=us-east-1
HOSTED_ZONE_ID=Z04890321BUH6CIRW2GPV

deploy() {
  aws cloudformation deploy \
    --region "$REGION" \
    --stack-name "$STACK" \
    --template-file infra/site.yaml \
    --capabilities CAPABILITY_NAMED_IAM \
    --parameter-overrides "HostedZoneId=${HOSTED_ZONE_ID}" \
    --no-fail-on-empty-changeset
}

output() {
  aws cloudformation describe-stacks \
    --region "$REGION" \
    --stack-name "$STACK" \
    --query "Stacks[0].Outputs[?OutputKey=='$1'].OutputValue" \
    --output text
}

if ! aws route53 get-hosted-zone --id "$HOSTED_ZONE_ID" >/dev/null; then
  echo "Hosted zone ${HOSTED_ZONE_ID} was not found. Confirm the zone exists and that these credentials can read it."
  exit 1
fi

echo "Using existing hosted zone ${HOSTED_ZONE_ID} for terraforce.us."
deploy

echo "Distribution: $(output DistributionId)"
echo "Deploy role: $(output DeploymentRoleArn)"
echo "Put the distribution ID in hugo.toml and the account ID in the deploy workflow."
