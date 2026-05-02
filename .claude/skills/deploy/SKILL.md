---
name: deploy
description: Deploy the application to a target environment (staging or production). Triggers a production deploy when invoked with "production".
disable-model-invocation: true
argument-hint: [staging|production]
---

# Deploy

Deploy the current branch to `$ARGUMENTS`.

## Pre-flight checks

Before triggering the deploy, verify ALL of the following. Stop and ask
the user if any check fails — do NOT proceed automatically.

1. We are on a clean working tree (`git status` shows nothing).
2. The current branch is pushed and up to date with origin.
3. CI is green for the current commit (`gh pr checks` or `gh run list`).
4. If deploying to **production**:
   - The current branch is `main`, OR the user has explicitly authorized
     a non-main deploy in this turn.
   - The user has confirmed the version being deployed.

## Run the deploy

Run `./scripts/deploy.sh $ARGUMENTS` and stream output back.

## Post-deploy verification

After the script exits successfully:

1. Wait 30 seconds for the new version to roll out.
2. Curl the health endpoint: `curl -fsS https://$ARGUMENTS.example.com/health`.
3. Tail the last 50 log lines: `./scripts/logs.sh $ARGUMENTS --tail 50`.
4. Report any 5xx errors or unusual log lines.

If the health check fails, run `./scripts/deploy.sh $ARGUMENTS --rollback`
and tell the user immediately.

## Why disable-model-invocation

This skill is `disable-model-invocation: true` because deploys are
high-blast-radius and irreversible-ish. Claude should not decide on its
own to ship code, even if the code "looks ready." The human types
`/deploy staging` when they're ready.
