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

test_not_allow_by_default {
    not allow 
}

test_allow_if_admin {
    allow with input as {
        "user": {
            "name": "alice",
            "roles": ["admin"]
        }
    }
}
