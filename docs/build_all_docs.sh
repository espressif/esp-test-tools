#!/usr/bin/env bash
#
# Build docs for every language × chip target (same matrix as conf_common.py / CI).
#
# Usage (from repo root or docs/):
#   ./docs/build_all_docs.sh
#   ./docs/build_all_docs.sh --pdf
#   ./docs/build_all_docs.sh --html --pdf -j 4
#   ./docs/build_all_docs.sh -l en -t esp32s31,esp32h4
#   ./docs/build_all_docs.sh --list
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOCS_DIR="${SCRIPT_DIR}"
CONF_COMMON="${DOCS_DIR}/conf_common.py"

BUILD_HTML=1
BUILD_PDF=0
JOBS=1
CONTINUE_ON_ERROR=0
SKIP_REQS_CHECK=1
LIST_ONLY=0
LANG_FILTER=""
TARGET_FILTER=""

usage() {
  cat <<'EOF'
Build Espressif test-tools docs for all (or selected) languages and chip targets.

Options:
  --html              Build HTML (default: on)
  --pdf               Build LaTeX/PDF as well
  --html-only         Alias for HTML only (default)
  --pdf-only          Build PDF only (disables HTML)
  -j, --jobs N        Parallel builds (default: 1)
  -l, --lang LIST     Comma-separated languages (default: all from conf_common.py)
  -t, --target LIST   Comma-separated chip targets (default: all from conf_common.py)
  --continue-on-error Keep going after a failed combination; exit non-zero at end
  --no-skip-reqs      Do not pass --skip-reqs-check to build-docs
  --list              Print the language × target matrix and exit
  -h, --help          Show this help

Examples:
  ./docs/build_all_docs.sh
  ./docs/build_all_docs.sh --pdf -j 4
  ./docs/build_all_docs.sh -l zh_CN -t esp32s31,esp32h21,esp32h4
  ./docs/build_all_docs.sh --pdf-only --continue-on-error
EOF
}

die() {
  echo "ERROR: $*" >&2
  exit 1
}

# Read a Python list assigned to NAME = [...] from conf_common.py (no esp_docs import).
read_py_list() {
  local name="$1"
  python3 - "$CONF_COMMON" "$name" <<'PY'
import ast, re, sys
path, name = sys.argv[1], sys.argv[2]
text = open(path, encoding="utf-8").read()
m = re.search(r"^" + re.escape(name) + r"\s*=\s*(\[[^\]]*\])", text, flags=re.M | re.S)
if not m:
    sys.exit("cannot find %s list in %s" % (name, path))
values = ast.literal_eval(m.group(1))
if not isinstance(values, list) or not all(isinstance(x, str) for x in values):
    sys.exit("%s is not a list of strings" % name)
print("\n".join(values))
PY
}

# Fill a bash array from newline-separated stdin (bash 3.2 compatible).
read_lines_into() {
  local __varname="$1"
  local __line
  eval "${__varname}=()"
  while IFS= read -r __line || [[ -n "${__line}" ]]; do
    [[ -z "${__line}" ]] && continue
    eval "${__varname}+=(\"\${__line}\")"
  done
}

# Fill a bash array from a comma-separated string.
split_csv_into() {
  local __csv="$1"
  local __varname="$2"
  local __item
  eval "${__varname}=()"
  # shellcheck disable=SC2086
  OLDIFS="${IFS}"
  IFS=','
  # shellcheck disable=SC2206
  set -- ${__csv}
  IFS="${OLDIFS}"
  for __item in "$@"; do
    __item="$(printf '%s' "${__item}" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
    [[ -z "${__item}" ]] && continue
    eval "${__varname}+=(\"\${__item}\")"
  done
}

in_list() {
  local needle="$1"
  shift
  local x
  for x in "$@"; do
    [[ "${x}" == "${needle}" ]] && return 0
  done
  return 1
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --html) BUILD_HTML=1 ;;
    --pdf) BUILD_PDF=1 ;;
    --html-only) BUILD_HTML=1; BUILD_PDF=0 ;;
    --pdf-only) BUILD_HTML=0; BUILD_PDF=1 ;;
    -j|--jobs)
      JOBS="${2:-}"
      case "${JOBS}" in
        ''|*[!0-9]*) die "-j requires a positive integer" ;;
      esac
      [[ "${JOBS}" -ge 1 ]] || die "-j requires a positive integer"
      shift
      ;;
    -l|--lang)
      LANG_FILTER="${2:-}"
      [[ -n "${LANG_FILTER}" ]] || die "-l requires a comma-separated language list"
      shift
      ;;
    -t|--target)
      TARGET_FILTER="${2:-}"
      [[ -n "${TARGET_FILTER}" ]] || die "-t requires a comma-separated target list"
      shift
      ;;
    --continue-on-error) CONTINUE_ON_ERROR=1 ;;
    --no-skip-reqs) SKIP_REQS_CHECK=0 ;;
    --list) LIST_ONLY=1 ;;
    -h|--help) usage; exit 0 ;;
    *)
      die "unknown option: $1 (try --help)"
      ;;
  esac
  shift
done

[[ -f "${CONF_COMMON}" ]] || die "missing ${CONF_COMMON}"
command -v build-docs >/dev/null 2>&1 || die "build-docs not found in PATH (activate esp-docs / docs env first)"
command -v python3 >/dev/null 2>&1 || die "python3 not found in PATH"

read_lines_into ALL_LANGS < <(read_py_list languages)
read_lines_into ALL_TARGETS < <(read_py_list idf_targets)

if [[ -n "${LANG_FILTER}" ]]; then
  split_csv_into "${LANG_FILTER}" LANGS
else
  LANGS=("${ALL_LANGS[@]}")
fi
if [[ -n "${TARGET_FILTER}" ]]; then
  split_csv_into "${TARGET_FILTER}" TARGETS
else
  TARGETS=("${ALL_TARGETS[@]}")
fi

for lang in "${LANGS[@]}"; do
  in_list "${lang}" "${ALL_LANGS[@]}" || die "unknown language '${lang}' (valid: ${ALL_LANGS[*]})"
done
for tgt in "${TARGETS[@]}"; do
  in_list "${tgt}" "${ALL_TARGETS[@]}" || die "unknown target '${tgt}' (valid: ${ALL_TARGETS[*]})"
done

BUILDERS=()
[[ "${BUILD_HTML}" -eq 1 ]] && BUILDERS+=("html")
[[ "${BUILD_PDF}" -eq 1 ]] && BUILDERS+=("pdf")
[[ ${#BUILDERS[@]} -gt 0 ]] || die "nothing to build; pass --html and/or --pdf"

TOTAL=$(( ${#LANGS[@]} * ${#TARGETS[@]} * ${#BUILDERS[@]} ))

echo "Docs dir:  ${DOCS_DIR}"
echo "Languages: ${LANGS[*]}"
echo "Targets:   ${TARGETS[*]}"
echo "Builders:  ${BUILDERS[*]}"
echo "Jobs:      ${JOBS}"
echo "Combos:    ${TOTAL}"
echo

if [[ "${LIST_ONLY}" -eq 1 ]]; then
  for lang in "${LANGS[@]}"; do
    for tgt in "${TARGETS[@]}"; do
      for kind in "${BUILDERS[@]}"; do
        echo "${lang}  ${tgt}  ${kind}"
      done
    done
  done
  exit 0
fi

cd "${DOCS_DIR}"

LOG_DIR="${DOCS_DIR}/_build/build_all_logs"
mkdir -p "${LOG_DIR}"
SUMMARY_FILE="${LOG_DIR}/summary.txt"
: > "${SUMMARY_FILE}"

build_one() {
  local lang="$1"
  local tgt="$2"
  local kind="$3"
  local label="${lang}/${tgt}/${kind}"
  local logfile="${LOG_DIR}/${lang}_${tgt}_${kind}.log"
  local -a cmd
  local start_ts end_ts elapsed rc

  cmd=(build-docs)
  if [[ "${SKIP_REQS_CHECK}" -eq 1 ]]; then
    cmd+=(--skip-reqs-check)
  fi
  if [[ "${kind}" == "pdf" ]]; then
    cmd+=(-bs latex)
  fi
  cmd+=(-l "${lang}" -t "${tgt}")

  echo "[START] ${label}"
  start_ts="$(date +%s)"
  set +e
  "${cmd[@]}" >"${logfile}" 2>&1
  rc=$?
  set -e
  end_ts="$(date +%s)"
  elapsed=$((end_ts - start_ts))

  if [[ ${rc} -eq 0 ]]; then
    echo "[OK]    ${label} (${elapsed}s)"
    echo "OK   ${label} ${elapsed}s" >> "${SUMMARY_FILE}"
  else
    echo "[FAIL]  ${label} (${elapsed}s) — see ${logfile}"
    echo "FAIL ${label} ${elapsed}s ${logfile}" >> "${SUMMARY_FILE}"
  fi
  return "${rc}"
}

export -f build_one
export LOG_DIR SUMMARY_FILE SKIP_REQS_CHECK

FAIL_COUNT=0
PASS_COUNT=0

if [[ "${JOBS}" -eq 1 ]]; then
  for lang in "${LANGS[@]}"; do
    for tgt in "${TARGETS[@]}"; do
      for kind in "${BUILDERS[@]}"; do
        if build_one "${lang}" "${tgt}" "${kind}"; then
          PASS_COUNT=$((PASS_COUNT + 1))
        else
          FAIL_COUNT=$((FAIL_COUNT + 1))
          if [[ "${CONTINUE_ON_ERROR}" -eq 0 ]]; then
            echo
            echo "Stopped on first failure (use --continue-on-error to keep going)."
            exit 1
          fi
        fi
      done
    done
  done
else
  # Parallel via xargs. Continue-on-error is implied for parallel mode;
  # final exit status still reflects failures.
  WORKLIST="${LOG_DIR}/worklist.txt"
  : > "${WORKLIST}"
  for lang in "${LANGS[@]}"; do
    for tgt in "${TARGETS[@]}"; do
      for kind in "${BUILDERS[@]}"; do
        printf '%s %s %s\n' "${lang}" "${tgt}" "${kind}" >> "${WORKLIST}"
      done
    done
  done

  # macOS xargs lacks -d; use line-based input.
  # shellcheck disable=SC2016
  xargs -P "${JOBS}" -n 3 bash -c 'build_one "$@"' _ < "${WORKLIST}" || true

  PASS_COUNT="$(grep -c '^OK ' "${SUMMARY_FILE}" || true)"
  FAIL_COUNT="$(grep -c '^FAIL ' "${SUMMARY_FILE}" || true)"
fi

echo
echo "======== Summary ========"
if [[ -s "${SUMMARY_FILE}" ]]; then
  sort "${SUMMARY_FILE}"
fi
echo "Passed: ${PASS_COUNT} / ${TOTAL}"
echo "Failed: ${FAIL_COUNT} / ${TOTAL}"
echo "Logs:   ${LOG_DIR}/"

if [[ "${FAIL_COUNT}" -gt 0 ]]; then
  exit 1
fi
exit 0
