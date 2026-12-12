import std;
import error_context from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var e = error_context::Error { code: 17, cause: "root", .. };
    for i in 20 { let ok = error_context::wrap(e, "step"); law(i, i < 16, ok, e.depth == min(16, i + 1) && error_context::code(e) == 17 && error_context::cause(e) == "root"); }
}
