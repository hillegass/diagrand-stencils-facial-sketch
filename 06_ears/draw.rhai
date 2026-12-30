fn pick_fill(raw, fallback) {
    if raw == "#EFF6FF" || raw == "#eff6ff" { fallback } else { raw }
}

fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let base = pick_fill(ctx.fill_color(), "#F1F5F9");
    let g2 = "#1E293B22";
    let g3 = "#1E293B36";
    let g_line = "#1E293BA8";
    let g_soft = "#33415566";

    let ew = if params.style == "Protruding" { 20.0 } else if params.style == "Large" { 18.0 } else if params.style == "Small" { 11.0 } else { 14.0 };
    let eh = if params.style == "Large" { h * 0.94 } else if params.style == "Small" { h * 0.66 } else { h * 0.82 };
    let y0 = (h - eh) * 0.5;

    for side in [-1.0, 1.0] {
        let base_x = if side < 0.0 { 30.0 } else { w - 30.0 };
        let out_x = base_x + side * ew;

        let p = path();
        p.move_to(base_x, y0 + eh * 0.14);
        p.cubic_to(out_x + side * 3.0, y0 - eh * 0.04, out_x + side * 2.0, y0 + eh * 0.45, out_x - side * 2.0, y0 + eh * 0.72);
        p.cubic_to(out_x - side * 4.0, y0 + eh * 1.02, base_x + side * 2.0, y0 + eh * 1.02, base_x, y0 + eh * 0.86);
        p.close();
        ctx.fill_and_stroke(p, base, g_line, 1.2);

        // Concha shadow hollow
        ctx.ellipse(base_x + side * ew * 0.36, y0 + eh * 0.52, ew * 0.28, eh * 0.26, if side > 0.0 { g3 } else { g2 }, "none", 0.0);

        // Inner antihelix curve
        let ah = path();
        ah.move_to(base_x + side * ew * 0.22, y0 + eh * 0.22);
        ah.quad_to(out_x - side * ew * 0.26, y0 + eh * 0.44, base_x + side * ew * 0.32, y0 + eh * 0.72);
        ctx.stroke(ah, g_soft, 0.95);

        if params.earrings == "Studs" {
            ctx.circle(base_x + side * ew * 0.32, y0 + eh * 0.86, 2.5, "#CBD5E1", "#334155", 0.9);
        } else if params.earrings == "Hoops" {
            ctx.circle(base_x + side * ew * 0.34, y0 + eh * 0.96, 6.5, "none", "#334155", 1.3);
        }
    }
}
