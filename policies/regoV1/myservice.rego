package example

default allow := false

# Very simple allow rule for demo
allow = true if {
  input.user == "alice"
  input.action == "read"
}

allow = true if {
  1==1
}