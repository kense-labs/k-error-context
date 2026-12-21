import std;
import error_context from "..";

fn main() {
    var e = error_context::new_error(2, "missing");
    assert(!error_context::has_context(e) && error_context::depth(e) == 0 && error_context::root_operation(e) == "");
    assert(!error_context::pop(e));
    assert(error_context::wrap(e, "read") && error_context::wrap(e, "load"));
    assert(error_context::has_context(e) && error_context::depth(e) == 2 && error_context::root_operation(e) == "read");
    assert(error_context::operation(e, 0) == "load" && error_context::operation(e, 1) == "read" && error_context::cause(e) == "missing" && error_context::code(e) == 2);
    assert(!error_context::wrap(e, ""));
    assert(error_context::pop(e) && error_context::depth(e) == 1 && error_context::operation(e, 0) == "read");
    error_context::clear_context(e);
    assert(!error_context::has_context(e) && error_context::depth(e) == 0 && error_context::code(e) == 2 && error_context::cause(e) == "missing");
    print("E2E OK");
}
