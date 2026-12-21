import std;
import error_context from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var e = error_context::new_error(17, "root");
    for i in 20 { let ok = error_context::wrap(e, "step"); law(i, i < 16, ok, error_context::depth(e) == min(16, i + 1) && error_context::has_context(e) && error_context::root_operation(e) == "step" && error_context::code(e) == 17 && error_context::cause(e) == "root"); }
    let popped = error_context::pop(e);
    law(20, true, popped, error_context::depth(e) == 15 && error_context::operation(e, 0) == "step");
    error_context::clear_context(e);
    law(21, true, !error_context::has_context(e), error_context::depth(e) == 0 && !error_context::pop(e));
}
