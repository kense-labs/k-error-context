import std;
import error_context from "..";

fn main() {
    var e = error_context::Error { code: 2, cause: "missing", .. }; assert(error_context::wrap(e, "read") && error_context::wrap(e, "load")); assert(error_context::operation(e, 0) == "load" && error_context::operation(e, 1) == "read" && error_context::cause(e) == "missing" && error_context::code(e) == 2); assert(!error_context::wrap(e, ""));
    print("E2E OK");
}
