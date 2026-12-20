import std;
import vector_paint from "..";

fn main() {
    var dl = vector_paint::DisplayList { capacity: 8, .. };
    assert(vector_paint::record_draw(dl, 1).ok);
    assert(vector_paint::record_draw(dl, 0).ok);
    let r = vector_paint::record_draw(dl, 2);
    assert(r.ok && r.count == 3 && r.clip_depth == 0 && dl.draw_calls == 1);

    let e = vector_paint::record_draw(dl, 2);
    assert(!e.ok && e.rc == 3);
    assert(vector_paint::paint_diagnostic(e.rc) == "clip_stack_underflow");
    assert(vector_paint::paint_diagnostic(0) == "ok");
    assert(vector_paint::paint_diagnostic(1) == "invalid_draw_opcode");
    assert(vector_paint::paint_diagnostic(2) == "display_list_full");
    assert(vector_paint::paint_diagnostic(3) == "clip_stack_underflow");
    assert(vector_paint::paint_diagnostic(99) == "unknown_error");
    let cov_e1 = vector_paint::record_draw(dl, 9);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    var cov_full = vector_paint::DisplayList { count: 2, capacity: 2, .. };
    let cov_e2 = vector_paint::record_draw(cov_full, 0);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    print("E2E OK");
}
