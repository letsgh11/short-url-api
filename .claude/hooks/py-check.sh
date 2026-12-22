#!/usr/bin/env bash
# PostToolUse (Edit|Write): po zmianie pliku .py robi `ruff format` i `ruff check`.
# Przy błędach lintu zwraca JSON z additionalContext, żeby agent sam poprawił kod.
# (W PostToolUse exit 2 nie jest honorowany, więc wynik idzie przez stdout.)
# Wymaga jq i uv. Gdy ich brakuje, ostrzega zamiast po cichu pominąć kontrolę.

# Instalator uv używa ~/.local/bin, którego sesja uruchomiona wcześniej może nie mieć w PATH.
export PATH="$PATH:$HOME/.local/bin"

warn_missing() {
  local msg="Hook py-check: brak $1 w PATH, ruff nie sprawdził edytowanego pliku .py."
  printf '{"systemMessage":"%s","hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"%s"}}\n' "$msg" "$msg"
  exit 0
}

input=$(cat)
if ! command -v jq >/dev/null 2>&1; then
  [[ "$input" =~ \"file_path\"[[:space:]]*:[[:space:]]*\"[^\"]*\.py\" ]] && warn_missing jq
  exit 0
fi

file=$(jq -r '.tool_input.file_path // empty' <<<"$input")
[[ "$file" == *.py && "$file" != */.venv/* ]] || exit 0
[[ -f "$file" ]] || exit 0
command -v uv >/dev/null 2>&1 || warn_missing uv

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

uv run --quiet ruff format "$file" >/dev/null 2>&1

if ! out=$(uv run --quiet ruff check "$file" 2>&1); then
  jq -n --arg msg "ruff check zgłasza błędy po edycji ${file##*/}. Popraw je:
${out}" \
    '{hookSpecificOutput: {hookEventName: "PostToolUse", additionalContext: $msg}}'
fi

exit 0
