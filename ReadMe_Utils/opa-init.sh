#!/usr/bin/env bash
set -euo pipefail

# -------- settings you can tweak --------
MOD_NAME="${1:-example}"                 # usage: ./opa-init.sh myservice
PKG_NAME="${MOD_NAME//-/_}"              # rego package token-safe
REGO_VERSION_FLAG="${REGO_VERSION_FLAG:-}"  # set to "--rego-v1-compatible=false" for Rego v0
BUNDLE_REV="${BUNDLE_REV:-v1}"
ROOTS="${ROOTS:-[\"$PKG_NAME\"]}"
# ---------------------------------------

mkdir -p policies tests data bundle .github/workflows

# sample policy
cat > "policies/${PKG_NAME}.rego" <<'REGO'
package example

default allow := false

# Very simple allow rule for demo
allow {
  input.user == "alice"
  input.action == "read"
}
REGO

# sample test
cat > "tests/${PKG_NAME}_test.rego" <<'REGO'
package example

test_allow_alice {
  allow with input as {"user": "alice", "action": "read"}
}

test_deny_bob {
  not allow with input as {"user": "bob", "action": "write"}
}
REGO

# sample data
cat > data/roles.json <<'JSON'
{
  "admins": ["alice"],
  "guests": ["bob", "charlie"]
}
JSON

# sample input for quick eval
cat > input.json <<'JSON'
{
  "user": "alice",
  "action": "read"
}
JSON

# bundle manifest (OPA looks for this when building with -b)
cat > bundle/manifest.json <<JSON
{
  "revision": "${BUNDLE_REV}",
  "roots": ${ROOTS}
}
JSON

# .opaignore to keep bundles and temp files out
cat > .opaignore <<'TXT'
*.tar.gz
node_modules/
.build/
.dist/
.git/
TXT

# Makefile with useful targets
cat > Makefile <<'MAKE'
OPA?=opa
REGO_DIRS:=policies tests
DATA_DIR:=data
INPUT:=input.json
QUERY:=data.example.allow

# If you need Rego v0 semantics with OPA >= 1.0, export:
#   export REGO_V0=1
REGO_FLAGS:=
ifdef REGO_V0
REGO_FLAGS += --rego-v1-compatible=false
endif

.PHONY: help fmt lint test eval build run clean

help:
	@echo "Targets: fmt | lint | test | eval | build | run | clean"
	@echo "  REGO_V0=1 make test   # run in Rego v0 compatibility mode"

fmt:
	$(OPA) fmt -w $(REGO_DIRS)

lint:
	$(OPA) check $(REGO_DIRS)

test:
	$(OPA) test $(REGO_FLAGS) policies tests

eval:
	$(OPA) eval $(REGO_FLAGS) -i $(INPUT) -d policies "$(QUERY)"

build:
	$(OPA) build -b .

run:
	$(OPA) run $(REGO_FLAGS) -s  # interactive shell server

clean:
	rm -f bundle.tar.gz policy.tar.gz
MAKE

# GitHub Actions to run fmt+lint+tests on push
cat > .github/workflows/opa-ci.yml <<'YML'
name: OPA CI
on:
  push:
  pull_request:
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Install OPA
        run: |
          curl -L -o opa https://openpolicyagent.org/downloads/latest/opa_linux_amd64_static
          chmod +x opa
          sudo mv opa /usr/local/bin/opa
      - name: Format check
        run: opa fmt -d .
      - name: Lint
        run: opa check policies tests
      - name: Unit tests (Rego v1)
        run: opa test policies tests
      - name: Unit tests (Rego v0 compat)
        run: REGO_V0=1 opa test --rego-v1-compatible=false policies tests
YML

# README
cat > README.md <<README
# OPA Rego Starter

## Layout
- \`policies/\` – Rego policies
- \`tests/\` – Rego unit tests (\*_test.rego)
- \`data/\` – JSON/YAML data loaded at eval time
- \`bundle/manifest.json\` – bundle metadata for \`opa build -b .\`

## Common commands
\`\`\`bash
make fmt           # reformat rego
make lint          # static check
make test          # run tests (Rego v1)
REGO_V0=1 make test  # run tests in Rego v0 compatibility mode
make eval          # evaluate data.example.allow with input.json
make build         # produce OPA bundle (bundle.tar.gz)
\`\`\`

## Rego v0 compatibility
Set \`REGO_V0=1\` (env) to pass \`--rego-v1-compatible=false\` to the OPA CLI.
README

echo "✅ OPA scaffold created. Try:"
echo "   make test"
echo "   REGO_V0=1 make test   # run in Rego v0 mode"
