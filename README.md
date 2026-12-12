# obex-demo

Three scripted pull requests for [Obex](https://github.com/Shadab7621/Rack-It-Up), a pull-request gatekeeper for Terraform.

Each PR replaces `main.tf` with a different kind of risky infrastructure. The Obex workflow runs `terraform plan` with dummy credentials (nothing is ever deployed), sends the plan to the Obex API, and posts one comment on the PR: the verdict, the attack path or cost trap, a drafted fix, and proof that the fix works. The check fails while the PR is blocked.

| PR | What is wrong |
|---|---|
| Attack path | Public load balancer, a server with an admin IAM role, an unencrypted database |
| Cost trap | NAT gateway, an oversized instance, a legacy volume, an unattached IP |
| AI-written Terraform | Looks fine in review, hides a hard-coded password, open SSH and a public bucket |

To run it on your own fork, set the repository variables `PREFLIGHT_API_URL` and `PREFLIGHT_DASHBOARD_URL` (Settings, Secrets and variables, Actions, Variables).
