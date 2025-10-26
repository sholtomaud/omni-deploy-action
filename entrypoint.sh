#!/bin/sh -l

set -e

echo "🚀 Omni Deploy Action"
echo "Provider: $INPUT_PROVIDER"
echo "Path: $INPUT_PATH"
echo "Domain: $INPUT_DOMAIN"

if [ "$INPUT_PROVIDER" = "aws" ]; then
  echo "Deploying to AWS..."
  cd /github/workspace/stacks/aws
  npm install
  cdktf deploy --auto-approve

  URL=$(cdktf output url | tr -d '"')
  BUCKET_NAME=$(echo "$URL" | cut -d'/' -f3 | cut -d'.' -f1)

  echo "Uploading files to S3 bucket: $BUCKET_NAME"
  aws s3 sync "/github/workspace/$INPUT_PATH" "s3://$BUCKET_NAME" --delete

  echo "::set-output name=url::$URL"
  echo "::set-output name=deployment_id::$(date +%s)"
  echo "::set-output name=provider::aws"
else
  echo "Provider '$INPUT_PROVIDER' is not yet supported."
  exit 1
fi
