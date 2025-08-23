package policy_v0


test_allow_is_false_by_default {
    not allow 
}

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

test_allow_if_admin {
    allow with input as {
        "user": {
            "name": "alice",
            "roles": ["admin"]
        }
    }
}


test_deny_if_not_admin {
    not allow with input as {
        "user": {
            "name": "alice",
            "roles": ["user"]
        }
    }
    not allow with input as {
        "user": {
            "name": "bob",
            "roles": ["admin"]
        }
    }
}


test_allow_if_public {
    allow  with input as {
        "request": {
            "path": "/public",
            "method": "GET"
        }
    }
    allow with input as {
        "request": {
            "path": "/public/index.html",
            "method": "GET"
        }
    }    
    allow with input as {
        "request": {
            "path": "/public/api/v1/users",
            "method": "GET"
        }
    }
}


test_deny_if_not_public_or_not_get {
    not allow with input as {
        "request": {
            "path": "/not/public",
            "request": "GET"
        }
    }
    not allow with input as {
        "request": {
            "path": "/public/index.html",
            "method": "POST"
        }
    }
}