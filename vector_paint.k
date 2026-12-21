namespace vector_paint;

import std;
import .internal.vector_paint_core;

struct DisplayList {
    count:      i64 = 0,
    capacity:   i64 = 16,
    clip_depth: i64 = 0,
    draw_calls: i64 = 0,
}

struct PaintResult {
    ok:         bool = false,
    rc:         i64  = 0,
    count:      i64  = 0,
    clip_depth: i64  = 0,
}

inline fn paint_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_draw_opcode"; }
    if rc == 2 { return "display_list_full"; }
    if rc == 3 { return "clip_stack_underflow"; }
    return "unknown_error";
}

inline fn record_draw(list: DisplayList&, cmd: i64) -> PaintResult {
    if !vector_paint_core::valid_cmd(cmd) {
        return PaintResult { ok: false, rc: 1, .. };
    }
    if list.count >= list.capacity {
        return PaintResult { ok: false, rc: 2, .. };
    }
    if cmd == 2 && list.clip_depth <= 0 {
        return PaintResult { ok: false, rc: 3, .. };
    }
    if cmd == 0 {
        list.draw_calls += 1;
    } else if cmd == 1 {
        list.clip_depth += 1;
    } else {
        list.clip_depth -= 1;
    }
    list.count += 1;
    return PaintResult { ok: true, rc: 0, count: list.count, clip_depth: list.clip_depth };
}
