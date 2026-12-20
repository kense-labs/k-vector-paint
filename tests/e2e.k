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
    print("E2E OK");
}
