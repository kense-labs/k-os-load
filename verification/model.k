import std;
import os_load from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let loads = [-10, 0, 100, 200, 202, 400];
    for sup in 0..2 {
        for cores in 0..3 {
            for li in 0..6 {
                let l1 = loads[li];
                let exp = sup == 1 && cores > 0 && l1 >= 0;
                let pc = if cores > 0 { l1 / cores } else { 0 };
                let r = os_load::load_average(sup == 1, cores, l1, 50, 50);
                let post = if exp { r.rc == 0 && r.per_core_x100 == pc && r.overloaded == (pc > 100) } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
