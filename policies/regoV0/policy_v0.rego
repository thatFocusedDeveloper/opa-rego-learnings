package policy

default allow = false

allow  {
    input.user.name == "alice"
}