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

# Print function
print("Looking for input.user:", input.user)  


# Evaluate OPA policy
# evaluates the policy, where policies/policy.rego is the directory structure and 
# 'data.policy.allow' is the value of the field we are looking into the policy.rego file
opa eval --data policies/policy.rego 'data.policy.allow' 


# Evaluate OPA and Print the only the value of the variable allow, instead of returning a JSON value
opa eval --format raw --data policies/policy.rego 'data.policy.allow'

# Evaluate using an input file
# --data policies/regoV0/policy_v0.rego         -> Policy Fild
# --format raw                                  -> Print only the policy value, instead of returning a JSON Response Body
# --v0-compatible                               -> Compile in v0 compatibility mode
# 'data.policy.allow'                           -> Policy value being checked
#  --input data/input.json                      -> Provide input from File
opa eval --data policies/regoV0/policy_v0.rego --format raw --v0-compatible 'data.policy.allow' --input data/input.json

opa test .          # test all the 

# Test all files from given test repo against the given policy repo
# tests/regoV0 -> Test Repo
# policies/regoV0 -> policy Repo
# -v -> verbose
opa test tests/regoV0 policies/regoV0 -v --v0-compatible

```


## OPA Server
```bash
    # Run OPA Server 
    # --addr localhost:8181        ->Address: Run on a Specifice port
    # --v0-compatible              -> Mode: v0 compatibility mode
    # policies/regoV0/             -> Policies: Specific Pilicy Package
    # opa-server.log               -> Log File
    opa run --server --addr localhost:8181 --v0-compatible policies/regoV0/ > opa-server.log 2>&1 &

    # Make query to a simple policy at 
```