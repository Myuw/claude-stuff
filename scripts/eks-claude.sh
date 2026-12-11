#!/bin/bash
# Headless EKS login helper for Claude shells.
#
# Unlike ~/.eks.sh (which opens a browser to do the SSO dance), this assumes the
# SSO token is ALREADY cached — i.e. the human logged in from another tab/terminal
# with `aws sso login --profile eks` (or ran `. ~/.eks.sh <acct> <region> <cluster> -c`).
# It just assumes the `eks-auth` role and refreshes the kubeconfig.
#
# Because each Claude Bash tool call is a FRESH shell (env does NOT persist), SOURCE
# this in the SAME command as your kubectl call, e.g.:
#
#     . ~/.claude/scripts/eks-claude.sh 123456789012 eu-west-3 my-cluster && kubectl get pods -A
#
# IMPORTANT: never pipe the sourcing command (e.g. `. ~/.claude/scripts/eks-claude.sh ... | sed`).
# A pipe runs it in a SUBSHELL, so the exported AWS creds never reach your kubectl
# and you get "Unauthorized". Source it bare, then chain with && / newlines.
#
# Usage: . ~/.claude/scripts/eks-claude.sh <account-alias|account-id> <region> <cluster-name>
#   account aliases: add your own to the case block below.
#
# On success it exports AWS_ACCESS_KEY_ID/SECRET/SESSION_TOKEN and points
# KUBECONFIG at a per-cluster file under /tmp. Returns non-zero on failure.

_eks_claude_login() {
    local acct_in="$1" region="$2" cluster="$3"
    local profile="eks" role="eks-auth" account_id=""

    if [[ -z "$acct_in" || -z "$region" || -z "$cluster" ]]; then
        echo "usage: . ~/.claude/scripts/eks-claude.sh <account-alias|id> <region> <cluster>" >&2
        return 2
    fi

    case "$acct_in" in
        # dev|d) account_id="123456789012" ;;
        *)
            if [[ "$acct_in" =~ ^[0-9]{12}$ ]]; then account_id="$acct_in"
            else echo "[ERROR] invalid account alias/id: $acct_in" >&2; return 2; fi
            ;;
    esac

    # The `eks` profile lives in the DEFAULT aws config. A Claude shell often has
    # AWS_CONFIG_FILE pointed at a bedrock-only config, which hides that profile.
    export AWS_CONFIG_FILE="$HOME/.aws/config"
    # Drop any inherited creds so the assume-role uses the SSO profile cleanly.
    unset AWS_PROFILE AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY AWS_SESSION_TOKEN

    local creds
    creds=$(aws sts assume-role \
        --profile "$profile" \
        --role-arn "arn:aws:iam::${account_id}:role/${role}" \
        --role-session-name kube-claude 2>&1)
    if [[ $? -ne 0 ]]; then
        echo "[ERROR] assume-role failed. The SSO token is probably expired." >&2
        echo "        Ask the human to run this in another tab, then retry:" >&2
        echo "        aws sso login --profile eks" >&2
        echo "----- aws said -----" >&2
        echo "$creds" >&2
        return 1
    fi

    export AWS_ACCESS_KEY_ID=$(echo "$creds"  | jq -r '.Credentials.AccessKeyId')
    export AWS_SECRET_ACCESS_KEY=$(echo "$creds" | jq -r '.Credentials.SecretAccessKey')
    export AWS_SESSION_TOKEN=$(echo "$creds" | jq -r '.Credentials.SessionToken')
    export AWS_REGION="$region"
    export AWS_DEFAULT_REGION="$region"

    # Per-cluster kubeconfig so we never clobber the human's ~/.kube/config.
    # The exec block written here calls `aws eks get-token`, which picks up the
    # env creds we just exported (valid ~1h) — fine within a single Claude call.
    export KUBECONFIG="/tmp/${cluster}.kubeconfig"
    if ! aws eks update-kubeconfig --region "$region" --name "$cluster" >/dev/null 2>&1; then
        echo "[ERROR] update-kubeconfig failed for $cluster in $region" >&2
        return 1
    fi

    echo "[OK] logged in to $cluster ($region, acct ${account_id}); KUBECONFIG=$KUBECONFIG" >&2
    return 0
}

_eks_claude_login "$@"
