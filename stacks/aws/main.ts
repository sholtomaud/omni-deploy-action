import { Construct } from "constructs";
import { App, TerraformStack, TerraformOutput } from "cdktf";
import { AwsProvider } from "@cdktf/provider-aws/lib/provider";
import { S3Bucket } from "@cdktf/provider-aws/lib/s3-bucket";
import { S3BucketPolicy } from "@cdktf/provider-aws/lib/s3-bucket-policy";
import { DataAwsIamPolicyDocument } from "@cdktf/provider-aws/lib/data-aws-iam-policy-document";

class MyStack extends TerraformStack {
  constructor(scope: Construct, name: string) {
    super(scope, name);

    new AwsProvider(this, "aws", {
      region: "us-east-1",
    });

    const bucket = new S3Bucket(this, "website-bucket", {
      website: {
        indexDocument: "index.html",
      },
    });

    const policyDocument = new DataAwsIamPolicyDocument(this, "bucket-policy-document", {
      statement: [{
        actions: ["s3:GetObject"],
        principals: [{
          type: "AWS",
          identifiers: ["*"],
        }],
        resources: [`${bucket.arn}/*`],
      }],
    });

    new S3BucketPolicy(this, "bucket-policy", {
      bucket: bucket.id,
      policy: policyDocument.json,
    });

    new TerraformOutput(this, "url", {
      value: bucket.websiteEndpoint,
    });
  }
}

const app = new App();
new MyStack(app, "omni-deploy-aws");
app.synth();
