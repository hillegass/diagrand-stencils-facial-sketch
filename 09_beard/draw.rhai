fn pick_fill(raw, fallback) {
    if raw == "#EFF6FF" || raw == "#eff6ff" { fallback } else { raw }
}

fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;
    let hair = pick_fill(ctx.fill_color(), "#334155");
    let st = params.style;

    if st == "Stubble" {
        let p = path();
        p.move_to(cx - w * 0.42, h * 0.12);
        p.cubic_to(cx - w * 0.44, h * 0.62, cx - w * 0.25, h * 0.86, cx, h * 0.88);
        p.cubic_to(cx + w * 0.25, h * 0.86, cx + w * 0.44, h * 0.62, cx + w * 0.42, h * 0.12);
        p.cubic_to(cx + w * 0.34, h * 0.45, cx + w * 0.20, h * 0.52, cx, h * 0.52);
        p.cubic_to(cx - w * 0.20, h * 0.52, cx - w * 0.34, h * 0.45, cx - w * 0.42, h * 0.12);
        p.close();
        ctx.fill(p, "#33415544");
        return;
    }

    if st == "Goatee" || st == "Van Dyke" {
        let p = path();
        p.move_to(cx - w * 0.18, h * 0.42);
        p.cubic_to(cx - w * 0.22, h * 0.72, cx - w * 0.14, h * 0.90, cx, h * (if st == "Van Dyke" { 0.96 } else { 0.88 }));
        p.cubic_to(cx + w * 0.14, h * 0.90, cx + w * 0.22, h * 0.72, cx + w * 0.18, h * 0.42);
        p.quad_to(cx, h * 0.52, cx - w * 0.18, h * 0.42);
        p.close();
        ctx.fill(p, hair);
        // Mouth cutout
        ctx.ellipse(cx, h * 0.56, w * 0.13, h * 0.09, "#F8FAFC", "none", 0.0);
        return;
    }

    if st == "Mutton Chops" {
        for side in [-1.0, 1.0] {
            let p = path();
            p.move_to(cx + side * w * 0.43, h * 0.08);
            p.cubic_to(cx + side * w * 0.46, h * 0.48, cx + side * w * 0.38, h * 0.76, cx + side * w * 0.20, h * 0.80);
            p.line_to(cx + side * w * 0.18, h * 0.56);
            p.quad_to(cx + side * w * 0.34, h * 0.45, cx + side * w * 0.37, h * 0.08);
            p.close();
            ctx.fill(p, hair);
        }
        return;
    }

    let bot_y = if st == "Full" { h * 0.98 } else { h * 0.88 };
    let inner_y = if st == "Chinstrap" { h * 0.76 } else { h * 0.50 };

    let p = path();
    p.move_to(cx - w * 0.44, h * 0.10);
    p.cubic_to(cx - w * 0.47, h * 0.58, cx - w * 0.28, bot_y, cx, bot_y);
    p.cubic_to(cx + w * 0.28, bot_y, cx + w * 0.47, h * 0.58, cx + w * 0.44, h * 0.10);
    p.line_to(cx + w * 0.38, h * 0.10);
    p.cubic_to(cx + w * 0.36, h * 0.45, cx + w * 0.22, inner_y, cx, inner_y);
    p.cubic_to(cx - w * 0.22, inner_y, cx - w * 0.36, h * 0.45, cx - w * 0.38, h * 0.10);
    p.close();
    ctx.fill(p, hair);

    if st != "Chinstrap" {
        // Mouth opening cutout
        ctx.ellipse(cx, h * 0.54, w * 0.16, h * 0.085, "#F8FAFC", "none", 0.0);
    }

    // Graphite texture strokes strictly inside elliptical chin contour
    for i in 1..10 {
        let t = (i / 10.0) * 2.0 - 1.0;
        let x = cx + t * w * 0.32;
        let local_bot = bot_y - t * t * h * 0.20 - 4.0;
        if local_bot > h * 0.64 {
            ctx.line(x, h * 0.63, x + t * 1.5, local_bot, "#0F172A55", 0.9);
        }
    }
}
