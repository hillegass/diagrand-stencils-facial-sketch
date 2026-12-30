fn pick_fill(raw, fallback) {
    if raw == "#EFF6FF" || raw == "#eff6ff" { fallback } else { raw }
}

fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;
    let cy = h * 0.44;
    let hair = pick_fill(ctx.fill_color(), "#334155");
    let st = params.style;

    if st == "Stubble" {
        for i in 0..22 {
            let x = cx - w * 0.34 + (i / 21.0) * w * 0.68;
            let y = cy + ((i * 7) % 5) * 1.6 - 2.0;
            ctx.line(x, y, x + 0.5, y + 2.2, "#33415580", 0.9);
        }
        return;
    }

    if st == "Pencil" {
        let p = path();
        p.move_to(cx - w * 0.36, cy + 4.0);
        p.quad_to(cx - w * 0.16, cy - 3.5, cx - 2.0, cy - 1.5);
        p.move_to(cx + 2.0, cy - 1.5);
        p.quad_to(cx + w * 0.16, cy - 3.5, cx + w * 0.36, cy + 4.0);
        ctx.stroke(p, hair, 2.2);
        return;
    }

    let thick = if st == "Walrus" { 11.0 } else { 7.5 };
    let droop = if st == "Horseshoe" { h * 0.48 } else if st == "Walrus" { 7.0 } else { 4.5 };

    let p = path();
    p.move_to(cx, cy - 3.5);
    p.cubic_to(cx + w * 0.18, cy - 6.0, cx + w * 0.34, cy - 1.0, cx + w * 0.38, cy + droop);
    if st == "Handlebar" {
        p.quad_to(cx + w * 0.46, cy + droop + 2.0, cx + w * 0.45, cy - 2.0);
        p.quad_to(cx + w * 0.40, cy + 4.0, cx + w * 0.30, cy + thick * 0.5);
    } else {
        p.line_to(cx + w * 0.30, cy + droop + 2.0);
        p.quad_to(cx + w * 0.16, cy + thick * 0.45, cx, cy + thick * 0.35);
    }
    p.quad_to(cx - w * 0.16, cy + thick * 0.45, cx - w * 0.30, cy + droop + 2.0);
    if st == "Handlebar" {
        p.quad_to(cx - w * 0.40, cy + 4.0, cx - w * 0.45, cy - 2.0);
        p.quad_to(cx - w * 0.46, cy + droop + 2.0, cx - w * 0.38, cy + droop);
    } else {
        p.line_to(cx - w * 0.38, cy + droop);
    }
    p.cubic_to(cx - w * 0.34, cy - 1.0, cx - w * 0.18, cy - 6.0, cx, cy - 3.5);
    p.close();
    ctx.fill(p, hair);

    // Subtle directional bristle lines
    for i in 0..13 {
        let t = (i / 12.0) * 2.0 - 1.0;
        let x = cx + t * w * 0.32;
        ctx.line(x, cy - 2.0, x + t * 3.0, cy + thick * 0.65, "#0F172A66", 0.85);
    }
}
