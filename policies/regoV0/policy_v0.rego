package policy_v0

default allow = false

allow  {
    print("Looking for input.user:", input.user)  
    input.user.name == "alice"
    input.user.roles[_] == "admin"
}