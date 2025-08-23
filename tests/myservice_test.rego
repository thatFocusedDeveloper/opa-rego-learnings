package example

test_allow_alice if {
  allow with input as {"user": "alice", "action": "read"}
}

test_deny_bob if {
  not allow with input as {"user": "bob", "action": "write"}
}
