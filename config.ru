app = ->(env) {
  body = env["PATH_INFO"] == "/up" ? "ok\n" : "ruby-plain-rack up\n"
  [200, { "content-type" => "text/plain" }, [body]]
}
run app
