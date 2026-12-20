import std;
import os_load from "..";

fn main() {
    let ok = os_load::load_average(true, 4, 400, 300, 200);
    assert(ok.ok && ok.per_core_x100 == 100 && !ok.overloaded);
    let hi = os_load::load_average(true, 4, 404, 300, 200);
    assert(hi.ok && hi.per_core_x100 == 101 && hi.overloaded);

    let unsup = os_load::load_average(false, 4, 100, 100, 100);
    assert(!unsup.ok && unsup.rc == 1);
    assert(os_load::load_diagnostic(unsup.rc) == "load average unavailable on this platform");
    assert(os_load::load_diagnostic(99) == "invalid cpu core count or negative load sample");
    let e2 = os_load::load_average(true, 0, 100, 100, 100);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
