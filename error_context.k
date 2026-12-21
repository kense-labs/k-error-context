namespace error_context;

import std;

struct Error { code: i64, cause: u8[..255], ops: u8[..127][16] = [default<u8[..127]>(); 16], depth: i64 = 0 }
inline fn new_error(code: i64, cause: const u8[:]) -> Error {
    return Error { code: code, cause: cause, .. };
}
inline fn wrap(e: Error&, op: const u8[:]) -> bool {
    if e.depth < 0 || e.depth >= 16 || op.len == 0 || op.len > 127 { return false; }
    e.ops[e.depth & 15] = op; e.depth += 1; return true;
}
inline fn pop(e: Error&) -> bool {
    if e.depth <= 0 { return false; }
    e.depth -= 1; return true;
}
inline fn clear_context(e: Error&) { e.depth = 0; }
inline fn depth(e: Error&) -> i64 { return e.depth; }
inline fn has_context(e: Error&) -> bool { return e.depth > 0; }
inline fn operation(e: Error&, i: i64) -> const u8[:] { if i < 0 || i >= e.depth { return ""; } return e.ops[(e.depth - 1 - i) & 15][..]; }
inline fn root_operation(e: Error&) -> const u8[:] { if e.depth <= 0 { return ""; } return e.ops[0][..]; }
inline fn code(e: Error&) -> i64 { return e.code; }
inline fn cause(e: Error&) -> const u8[:] { return e.cause[..]; }
