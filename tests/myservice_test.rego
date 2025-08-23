package example

test_allow_alice {
  allow with input as {"user": "alice", "action": "read"}
}

test_deny_bob {
  not allow with input as {"user": "bob", "action": "write"}
}
