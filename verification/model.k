import std;
import vector_paint from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cmd in 0..4 {
        for depth in 0..2 {
            for full in 0..2 {
                var dl = vector_paint::DisplayList { count: if full == 1 { 4 } else { 1 }, capacity: 4, clip_depth: depth, draw_calls: 0 };
                let res = vector_paint::record_draw(dl, cmd);
                let exp = (cmd <= 2) && (full == 0) && (cmd != 2 || depth > 0);
                let post = if exp {
                    res.rc == 0 && res.count == 2 && res.clip_depth >= 0
                } else {
                    res.rc > 0 && res.count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
