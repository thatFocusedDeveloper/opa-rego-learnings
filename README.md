# OPA Rego Starter

## Layout
- `policies/` – Rego policies
- `tests/` – Rego unit tests (\*_test.rego)
- `data/` – JSON/YAML data loaded at eval time
- `bundle/manifest.json` – bundle metadata for `opa build -b .`

## Common commands
```bash
make fmt           # reformat rego
make lint          # static check
make test          # run tests (Rego v1)
REGO_V0=1 make test  # run tests in Rego v0 compatibility mode
make eval          # evaluate data.example.allow with input.json
make build         # produce OPA bundle (bundle.tar.gz)
```

## Rego v0 compatibility
Set `REGO_V0=1` (env) to pass `--rego-v1-compatible=false` to the OPA CLI.


## Frequent Rego Commands 
```bash
opa version         # displany OPA and Rego version

# Evaluate OPA policy
opa eval --data policies/policy.rego 'data.policy.allow' 
# evaluates the policy, where policies/policy.rego is the directory structure and 
# 'data.policy.allow' is the value of the field we are looking into the policy.rego file

# Evaluate OPA and Print the only the value of the variable allow, instead of returning a JSON value
opa eval --format raw --data policies/policy.rego 'data.policy.allow'

opa test .          # test all the 
opa test

```