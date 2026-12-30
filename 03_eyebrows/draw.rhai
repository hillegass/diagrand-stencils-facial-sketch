fn pick_fill(raw, fallback) {
    if raw == "#EFF6FF" || raw == "#eff6ff" { fallback } else { raw }
}

fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;
    let cy = h * 0.56;
    let col = pick_fill(ctx.fill_color(), "#334155");
    let soft = "#1E293B2C";

    let st = params.style;
    let thick = 4.2 * params.thickness * (if st == "Bushy" { 1.45 } else if st == "Thin" { 0.52 } else { 1.0 });
    let arch = if st == "Arched" { -7.5 } else if st == "Straight" { -1.2 } else { -4.2 };
    let tilt_dy = params.tilt * 5.0;

    for side in [-1.0, 1.0] {
        let ix = cx + side * w * (if st == "Unibrow" { 0.0 } else { 0.11 });
        let mx = cx + side * w * 0.30;
        let ox = cx + side * w * 0.47;

        let iy = cy + tilt_dy;
        let my = cy + arch;
        let oy = cy - tilt_dy * 0.5 + 2.5;

        // Soft shaded brow body (feathered graphite base)
        let p = path();
        p.move_to(ix, iy - thick * 0.55);
        p.quad_to(mx, my - thick * 0.62, ox, oy);
        p.quad_to(mx, my + thick * 0.35, ix, iy + thick * 0.45);
        p.close();
        ctx.fill(p, "#33415590");

        // Layered natural angled hair strokes following brow flow (no comb ticks)
        let n = if st == "Bushy" { 18 } else { 12 };
        for i in 0..n {
            let t = i / (n - 1.0);
            let bx = (1.0 - t) * (1.0 - t) * ix + 2.0 * (1.0 - t) * t * mx + t * t * ox;
            let by = (1.0 - t) * (1.0 - t) * iy + 2.0 * (1.0 - t) * t * my + t * t * oy;
            let th = thick * (1.0 - t * 0.62);
            ctx.line(bx - side * 4.0, by + th * 0.28, bx + side * 4.5, by - th * 0.32, col, if st == "Thin" { 0.8 } else { 1.0 });
        }
    }
}
