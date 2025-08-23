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
