package policy_v0

test_allow_allice {
    allow with input as {
        "user": {
            "name": "alice",
            "age": 20,
            "email": "alice@example.com",
            "roles": ["admin", "user"]
        }
    }
}