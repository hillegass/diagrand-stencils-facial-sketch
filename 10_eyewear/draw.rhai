fn pick_fill(raw, fallback) {
    if raw == "#EFF6FF" || raw == "#eff6ff" { fallback } else { raw }
}

fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;
    let cy = h * 0.5;
    let frame = ctx.stroke_color();
    let st = params.style;
    let dark = params.tinted || st == "Sunglasses";
    let lens = if dark { "#1E293BC8" } else { "#FFFFFF26" };
    let fw = if st == "Rimless" { 0.8 } else if st == "Sunglasses" { 2.8 } else { 2.1 };

    let lw = w * 0.36;
    let lh = h * 0.72;
    let lx = cx - w * 0.25;
    let rx = cx + w * 0.25;

    // Nose bridge & temple arms
    ctx.line(lx + lw * 0.48, cy - lh * 0.12, rx - lw * 0.48, cy - lh * 0.12, frame, fw);
    if st == "Aviator" {
        ctx.line(lx + lw * 0.42, cy - lh * 0.36, rx - lw * 0.42, cy - lh * 0.36, frame, fw * 0.8);
    }
    ctx.line(2.0, cy - lh * 0.2, lx - lw * 0.48, cy - lh * 0.2, frame, fw);
    ctx.line(rx + lw * 0.48, cy - lh * 0.2, w - 2.0, cy - lh * 0.2, frame, fw);

    for side in [-1.0, 1.0] {
        let ex = if side < 0.0 { lx } else { rx };
        if st == "Round" {
            let r = min(lw, lh) * 0.48;
            ctx.circle(ex, cy, r, lens, frame, fw);
        } else if st == "Aviator" {
            let p = path();
            p.move_to(ex - side * lw * 0.46, cy - lh * 0.36);
            p.line_to(ex + side * lw * 0.46, cy - lh * 0.32);
            p.cubic_to(ex + side * lw * 0.54, cy + lh * 0.45, ex, cy + lh * 0.54, ex - side * lw * 0.32, cy + lh * 0.28);
            p.quad_to(ex - side * lw * 0.50, cy, ex - side * lw * 0.46, cy - lh * 0.36);
            p.close();
            ctx.fill_and_stroke(p, lens, frame, fw);
        } else if st == "Cat-Eye" {
            let p = path();
            p.move_to(ex - side * lw * 0.45, cy - lh * 0.25);
            p.line_to(ex + side * lw * 0.54, cy - lh * 0.46);
            p.cubic_to(ex + side * lw * 0.48, cy + lh * 0.38, ex - side * lw * 0.35, cy + lh * 0.42, ex - side * lw * 0.45, cy - lh * 0.25);
            p.close();
            ctx.fill_and_stroke(p, lens, frame, fw);
        } else {
            let rad = if st == "Sunglasses" { 8.0 } else { 5.0 };
            ctx.rect(ex - lw * 0.5, cy - lh * 0.5, lw, lh, rad, lens, frame, fw);
        }
        // Subtle diagonal glass reflection slash
        ctx.line(ex - lw * 0.22, cy - lh * 0.25, ex - lw * 0.04, cy + lh * 0.20, "#FFFFFF66", 1.8);
    }
}
