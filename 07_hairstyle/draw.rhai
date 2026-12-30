fn pick_fill(raw, fallback) {
    if raw == "#EFF6FF" || raw == "#eff6ff" { fallback } else { raw }
}

fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;
    let hair = pick_fill(ctx.fill_color(), "#334155");
    let shade = "#0F172A40";
    let sheen = "#FFFFFF28";
    let st = params.style;

    if st == "Bald" {
        // Subtle crown specular sheen + faint side fringe hints
        ctx.ellipse(cx - w * 0.08, h * 0.22, w * 0.14, h * 0.07, "#FFFFFFCC", "none", 0.0);
        return;
    }

    let part_x = if params.part == "Left" { cx - w * 0.18 } else if params.part == "Right" { cx + w * 0.18 } else { cx };

    if st == "Buzz" {
        let p = path();
        p.move_to(cx - w * 0.39, h * 0.54);
        p.cubic_to(cx - w * 0.43, h * 0.14, cx - w * 0.24, h * 0.06, cx, h * 0.06);
        p.cubic_to(cx + w * 0.24, h * 0.06, cx + w * 0.43, h * 0.14, cx + w * 0.39, h * 0.54);
        p.cubic_to(cx + w * 0.35, h * 0.32, cx + w * 0.2, h * 0.26, cx, h * 0.26);
        p.cubic_to(cx - w * 0.2, h * 0.26, cx - w * 0.35, h * 0.32, cx - w * 0.39, h * 0.54);
        p.close();
        ctx.fill(p, "#33415580");
        return;
    }

    if st == "Receding" {
        let p = path();
        p.move_to(cx - w * 0.41, h * 0.56);
        p.cubic_to(cx - w * 0.45, h * 0.18, cx - w * 0.22, h * 0.06, cx, h * 0.06);
        p.cubic_to(cx + w * 0.22, h * 0.06, cx + w * 0.45, h * 0.18, cx + w * 0.41, h * 0.56);
        p.cubic_to(cx + w * 0.37, h * 0.36, cx + w * 0.26, h * 0.20, cx + w * 0.16, h * 0.18);
        p.quad_to(cx, h * 0.32, cx - w * 0.16, h * 0.18);
        p.cubic_to(cx - w * 0.26, h * 0.20, cx - w * 0.37, h * 0.36, cx - w * 0.41, h * 0.56);
        p.close();
        ctx.fill_and_stroke(p, hair, "#0F172A", 1.1);
        return;
    }

    if st == "Curly" {
        for i in 0..15 {
            let a = -3.14159 + (i / 14.0) * 3.14159;
            let rx = cx + w * 0.42 * cos(a);
            let ry = h * 0.44 + h * 0.34 * sin(a);
            ctx.circle(rx, ry, 18.0 + (i % 3) * 4.0, hair, "#0F172A", 0.9);
        }
        for i in 0..9 {
            let a = -2.85 + (i / 8.0) * 2.55;
            let rx = cx + w * 0.34 * cos(a);
            let ry = h * 0.42 + h * 0.26 * sin(a);
            ctx.circle(rx, ry, 14.0, shade, "none", 0.0);
        }
        return;
    }

    if st == "Spiky" {
        let p = path();
        p.move_to(cx - w * 0.40, h * 0.52);
        p.line_to(cx - w * 0.46, h * 0.28);
        p.line_to(cx - w * 0.34, h * 0.24);
        p.line_to(cx - w * 0.36, h * 0.08);
        p.line_to(cx - w * 0.20, h * 0.16);
        p.line_to(cx - w * 0.12, h * 0.02);
        p.line_to(cx, h * 0.14);
        p.line_to(cx + w * 0.14, h * 0.02);
        p.line_to(cx + w * 0.22, h * 0.16);
        p.line_to(cx + w * 0.38, h * 0.09);
        p.line_to(cx + w * 0.35, h * 0.25);
        p.line_to(cx + w * 0.46, h * 0.29);
        p.line_to(cx + w * 0.40, h * 0.52);
        p.cubic_to(cx + w * 0.32, h * 0.32, cx + w * 0.16, h * 0.28, cx, h * 0.30);
        p.cubic_to(cx - w * 0.16, h * 0.28, cx - w * 0.32, h * 0.32, cx - w * 0.40, h * 0.52);
        p.close();
        ctx.fill_and_stroke(p, hair, "#0F172A", 1.1);
        return;
    }

    if st == "Bun / Topknot" {
        ctx.circle(cx, h * 0.14, w * 0.13, hair, "#0F172A", 1.1);
        ctx.ellipse(cx - 4.0, h * 0.11, w * 0.06, h * 0.03, sheen, "none", 0.0);
    }

    let is_long = st == "Long Straight" || st == "Long Wavy" || st == "Bob";
    if is_long {
        let bot = if st == "Bob" { h * 0.88 } else { h * 1.18 };
        let sw = if st == "Long Wavy" { w * 0.49 } else { w * 0.45 };
        // Full back drape behind head & shoulders
        let back = path();
        back.move_to(cx - sw * 0.82, bot);
        if st == "Long Wavy" {
            back.cubic_to(cx - sw * 1.08, bot * 0.72, cx - sw * 0.90, h * 0.42, cx - w * 0.42, h * 0.22);
        } else {
            back.cubic_to(cx - sw, bot * 0.65, cx - sw, h * 0.28, cx - w * 0.40, h * 0.16);
        }
        back.cubic_to(cx - w * 0.24, h * 0.02, cx + w * 0.24, h * 0.02, cx + w * 0.40, h * 0.16);
        if st == "Long Wavy" {
            back.cubic_to(cx + w * 0.42, h * 0.22, cx + sw * 0.90, h * 0.42, cx + sw * 1.08, bot * 0.72);
            back.line_to(cx + sw * 0.82, bot);
        } else {
            back.cubic_to(cx + sw, h * 0.28, cx + sw, bot * 0.65, cx + sw * 0.82, bot);
        }
        back.quad_to(cx, bot + 6.0, cx - sw * 0.82, bot);
        back.close();
        ctx.fill_and_stroke(back, hair, "#0F172A", 1.15);
        // Subtle crown sheen
        ctx.ellipse(cx - w * 0.08, h * 0.13, w * 0.16, h * 0.035, sheen, "none", 0.0);
        return;
    }

    // Short Parted / Bun crown silhouette hugging the head smoothly
    let p = path();
    p.move_to(cx - w * 0.39, h * 0.56);
    p.cubic_to(cx - w * 0.44, h * 0.36, cx - w * 0.43, h * 0.16, cx - w * 0.28, h * 0.08);
    p.cubic_to(cx - w * 0.14, h * 0.02, cx + w * 0.14, h * 0.02, cx + w * 0.28, h * 0.08);
    p.cubic_to(cx + w * 0.43, h * 0.16, cx + w * 0.44, h * 0.36, cx + w * 0.39, h * 0.56);
    p.line_to(cx + w * 0.36, h * 0.48);
    p.cubic_to(cx + w * 0.35, h * 0.30, cx + w * 0.22, h * 0.22, part_x, h * 0.25);
    p.cubic_to(cx - w * 0.22, h * 0.22, cx - w * 0.35, h * 0.30, cx - w * 0.36, h * 0.48);
    p.close();
    ctx.fill_and_stroke(p, hair, "#0F172A", 1.15);

    ctx.ellipse(cx - w * 0.08, h * 0.13, w * 0.16, h * 0.032, sheen, "none", 0.0);
    for i in 0..5 {
        let f = -0.24 + i * 0.12;
        let hp = path();
        hp.move_to(part_x, h * 0.09);
        hp.quad_to(cx + w * f * 1.05, h * 0.16, cx + w * f * 1.25, h * 0.27);
        ctx.stroke(hp, shade, 0.9);
    }
}
