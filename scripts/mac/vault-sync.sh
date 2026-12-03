#!/bin/bash
# Vault Sync for macOS: commit, pull --rebase, push. Runs every 15 minutes via launchd
# (install-vault-sync.sh). Same logic as the Windows script: a failure leaves a file on the
# Desktop that can't be missed, and a clean run removes it.

REPO="$(cd "$(dirname "$0")" && git rev-parse --show-toplevel)"
mkdir -p "$REPO/agent"
LOG="$REPO/agent/vault-sync.log"
ALERT="$HOME/Desktop/VAULT SYNC FAILED.txt"
STAMP="$(date '+%Y-%m-%d %H:%M:%S')"

log()  { echo "$(date '+%Y-%m-%d %H:%M:%S')  $1" >> "$LOG"; }
fail() {
  log "$1"
  printf 'Vault Sync failed at %s\n\n%s\n\nOpen a Claude Code session in the vault and say: the vault sync failed, here is the log.\nLog: %s\n\nThis file deletes itself the next time a sync succeeds.\n' \
    "$STAMP" "$1" "$LOG" > "$ALERT"
  exit 1
}

cd "$REPO" || fail "FAILED - repo not found at $REPO"
[ -f "$LOG" ] && [ "$(stat -f%z "$LOG")" -gt 204800 ] && mv "$LOG" "$LOG.old"

DIRTY="$(git status --porcelain)"
if [ -n "$DIRTY" ]; then
  git add -A && git commit -q -m "vault: $STAMP (auto)" || fail "FAILED - could not commit local changes."
  log "committed local changes"
fi

BEFORE="$(git rev-parse HEAD)"
if ! OUT="$(git pull --rebase origin main 2>&1)"; then
  log "git said: $(echo "$OUT" | tr '\n' ' ' | cut -c1-400)"
  CONFLICTS="$(git diff --name-only --diff-filter=U | tr '\n' ' ')"
  git rebase --abort >/dev/null 2>&1
  fail "UNSYNCED - the pull failed and was aborted. Conflicted: ${CONFLICTS:-none reported}"
fi
AFTER="$(git rev-parse HEAD)"
[ "$BEFORE" != "$AFTER" ] && log "PULLED $BEFORE -> $AFTER"

AHEAD="$(git rev-list --count origin/main..HEAD)"
if [ "$AHEAD" -gt 0 ]; then
  if ! OUT="$(git push origin main 2>&1)"; then
    log "git said: $(echo "$OUT" | tr '\n' ' ')"
    fail "FAILED - push rejected. $AHEAD commit(s) are on this computer only."
  fi
  log "PUSHED $AHEAD commit(s)"
fi

rm -f "$ALERT"
[ -z "$DIRTY" ] && [ "$BEFORE" = "$AFTER" ] && [ "$AHEAD" -eq 0 ] && log "no change"
exit 0
