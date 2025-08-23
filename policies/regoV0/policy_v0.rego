package policy_v0

default allow = false

allow  {
    # print("Looking for input.user:", input.user)  
    input.user.name == "alice"
    input.user.roles[_] == "admin"
}

allow {
    # input.request.path == "/public"
    startswith(input.request.path, "/public")
    input.request.method == "GET"
}