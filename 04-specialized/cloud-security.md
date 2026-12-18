# ☁️ Cloud Security (AWS / GCP / Azure)

Only test cloud assets **owned by and in scope for** the program. Cloud IPs rotate — confirm ownership.

## Storage buckets
| Provider | Pattern | Quick check (read-only) |
|---|---|---|
| AWS S3 | `name.s3.amazonaws.com`, `s3.region.amazonaws.com/name` | `aws s3 ls s3://name --no-sign-request` |
| GCP GCS | `storage.googleapis.com/name` | `gsutil ls gs://name` |
| Azure Blob | `name.blob.core.windows.net` | list containers via REST |

Test for: public **list**, public **read**, public **write** (upload a harmless file — highest impact), and **ACL/policy** misconfig. Find bucket names in JS, HTML, DNS, `cloud_enum`, Grayhat Warfare.

## Metadata via SSRF
If you have SSRF, cloud metadata is the usual escalation ([ssrf.md](../03-vulnerabilities/ssrf.md)): AWS IMDS, GCP `metadata.google.internal`, Azure IMDS. Demonstrate reachability; avoid exfiltrating live credentials unless allowed.

## Leaked credentials
- Find keys in JS/GitHub/mobile apps. Validate identity only:
  ```bash
  aws sts get-caller-identity
  gcloud auth list    # if a token/key is provided
  ```
- Enumerate permissions carefully: [enumerate-iam](https://github.com/andresriancho/enumerate-iam), `ScoutSuite`, `pacu` (AWS) — **read-only**, within scope.
- **Never** create resources, read customer data, or pivot beyond proof.

## Serverless & misc
- **Lambda/Cloud Functions**: event injection, over-permissive roles, SSRF from functions.
- **Public snapshots/AMIs/EBS**, public RDS, open Elasticsearch/Mongo/Redis on cloud IPs.
- **Subdomain takeover** via dangling cloud resources ([subdomain-takeover.md](../03-vulnerabilities/subdomain-takeover.md)).
- **Cognito** misconfig (open sign-up, identity pool with broad IAM), **SNS/SQS** open policies.
- **IAM privilege escalation** paths (if you've gained limited creds legitimately in scope).
- **Container/k8s**: exposed kubelet/API server, dashboard without auth, metadata from pods.

## Tooling
`prowler`, `ScoutSuite`, `cloudsplaining`, `pacu`, `cloud_enum`, `s3scanner`, `trufflehog`, `nuclei` cloud templates.

## Impact
Data exposure, credential compromise → account takeover of cloud infra. Frequently Critical.

## Fix
Block public access by default, least-privilege IAM, IMDSv2, no creds in client code, scoped/rotated keys, bucket policies reviewed, remove dangling resources.
