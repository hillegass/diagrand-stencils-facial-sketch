fn pick_fill(raw, fallback) {
    if raw == "#EFF6FF" || raw == "#eff6ff" { fallback } else { raw }
}

fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;
    let fill = pick_fill(ctx.fill_color(), "#CBD5E1");
    let shade = "#1E293B28";
    let s = ctx.stroke_color();
    let st = params.style;

    if st == "Beanie" {
        let p = path();
        p.move_to(cx - w * 0.42, h * 0.88);
        p.cubic_to(cx - w * 0.44, h * 0.16, cx - w * 0.22, h * 0.08, cx, h * 0.08);
        p.cubic_to(cx + w * 0.22, h * 0.08, cx + w * 0.44, h * 0.16, cx + w * 0.42, h * 0.88);
        p.quad_to(cx, h * 0.78, cx - w * 0.42, h * 0.88);
        p.close();
        ctx.fill_and_stroke(p, fill, s, 1.4);
        // Folded ribbed cuff
        ctx.rect(cx - w * 0.43, h * 0.66, w * 0.86, h * 0.22, 6.0, fill, s, 1.3);
        for i in 1..12 {
            let rx = cx - w * 0.42 + (i / 12.0) * w * 0.84;
            ctx.line(rx, h * 0.67, rx, h * 0.87, shade, 1.0);
        }
        return;
    }

    if st == "Fedora" {
        // Crown
        let cr = path();
        cr.move_to(cx - w * 0.34, h * 0.70);
        cr.line_to(cx - w * 0.28, h * 0.18);
        cr.quad_to(cx, h * 0.28, cx + w * 0.28, h * 0.18);
        cr.line_to(cx + w * 0.34, h * 0.70);
        cr.close();
        ctx.fill_and_stroke(cr, fill, s, 1.4);
        // Ribbon band
        ctx.rect(cx - w * 0.33, h * 0.56, w * 0.66, h * 0.13, 1.0, "#334155", s, 1.0);
        // Wide brim
        ctx.ellipse(cx, h * 0.74, w * 0.48, h * 0.16, fill, s, 1.5);
        ctx.ellipse(cx, h * 0.78, w * 0.42, h * 0.09, shade, "none", 0.0);
        return;
    }

    if st == "Bandana" {
        let p = path();
        p.move_to(cx - w * 0.42, h * 0.82);
        p.cubic_to(cx - w * 0.40, h * 0.22, cx - w * 0.20, h * 0.12, cx, h * 0.12);
        p.cubic_to(cx + w * 0.20, h * 0.12, cx + w * 0.40, h * 0.22, cx + w * 0.42, h * 0.82);
        p.quad_to(cx, h * 0.68, cx - w * 0.42, h * 0.82);
        p.close();
        ctx.fill_and_stroke(p, fill, s, 1.4);
        ctx.line(cx - w * 0.40, h * 0.66, cx + w * 0.40, h * 0.66, shade, 1.2);
        return;
    }

    if st == "Hood" {
        let p = path();
        p.move_to(cx - w * 0.46, h * 0.96);
        p.cubic_to(cx - w * 0.50, h * 0.22, cx - w * 0.24, h * 0.04, cx, h * 0.04);
        p.cubic_to(cx + w * 0.24, h * 0.04, cx + w * 0.50, h * 0.22, cx + w * 0.46, h * 0.96);
        p.line_to(cx + w * 0.36, h * 0.96);
        p.cubic_to(cx + w * 0.38, h * 0.32, cx + w * 0.18, h * 0.20, cx, h * 0.20);
        p.cubic_to(cx - w * 0.18, h * 0.20, cx - w * 0.38, h * 0.32, cx - w * 0.36, h * 0.96);
        p.close();
        ctx.fill_and_stroke(p, fill, s, 1.5);
        return;
    }

    // Baseball Cap
    let cr = path();
    cr.move_to(cx - w * 0.40, h * 0.72);
    cr.cubic_to(cx - w * 0.42, h * 0.16, cx - w * 0.20, h * 0.08, cx, h * 0.08);
    cr.cubic_to(cx + w * 0.20, h * 0.08, cx + w * 0.42, h * 0.16, cx + w * 0.40, h * 0.72);
    cr.close();
    ctx.fill_and_stroke(cr, fill, s, 1.4);
    ctx.circle(cx, h * 0.08, 4.0, fill, s, 1.1);
    // Panel seam lines
    ctx.line(cx - w * 0.18, h * 0.12, cx - w * 0.22, h * 0.70, shade, 1.0);
    ctx.line(cx + w * 0.18, h * 0.12, cx + w * 0.22, h * 0.70, shade, 1.0);
    // Curved front visor bill
    let bill = path();
    bill.move_to(cx - w * 0.42, h * 0.72);
    bill.quad_to(cx, h * 0.56, cx + w * 0.42, h * 0.72);
    bill.quad_to(cx, h * 0.96, cx - w * 0.42, h * 0.72);
    bill.close();
    ctx.fill_and_stroke(bill, "#94A3B8", s, 1.4);
}
