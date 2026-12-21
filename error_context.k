namespace error_context;

import std;

struct Error { code: i64, cause: u8[..255], ops: u8[..127][16] = [default<u8[..127]>(); 16], depth: i64 = 0 }
inline fn wrap(e: Error&, op: const u8[:]) -> bool {
    if e.depth == 16 || op.len == 0 || op.len > 127 { return false; }
    e.ops[e.depth & 15] = op; e.depth += 1; return true;
}
inline fn operation(e: Error&, i: i64) -> const u8[:] { if i < 0 || i >= e.depth { return ""; } return e.ops[(e.depth - 1 - i) & 15][..]; }
inline fn code(e: Error&) -> i64 { return e.code; }
inline fn cause(e: Error&) -> const u8[:] { return e.cause[..]; }
