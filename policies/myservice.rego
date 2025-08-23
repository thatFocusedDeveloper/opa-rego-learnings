package example

default allow := false

# Very simple allow rule for demo
allow {
  input.user == "alice"
  input.action == "read"
}
