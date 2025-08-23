package policy_v0

default allow = false

allow  {
    input.user.name == "alice"
    input.user.roles[_] == "admin"
}