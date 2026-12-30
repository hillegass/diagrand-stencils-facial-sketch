fn pick_fill(raw, fallback) {
    if raw == "#EFF6FF" || raw == "#eff6ff" { fallback } else { raw }
}

fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;
    let cy = h * 0.48;
    let hw = w * 0.36 * params.width;

    let upper_tone = pick_fill(ctx.fill_color(), "#1E293B36");
    let lower_tone = "#1E293B1E";
    let g_dark = "#1E293BD0";
    let g_soft = "#33415555";

    let full = if params.fullness == "Full" { 1.38 } else if params.fullness == "Thin" { 0.62 } else { 1.0 };
    let up_h = 5.5 * full;
    let lo_h = 7.2 * full;

    let corner_dy = if params.expression == "Slight Smile" { -3.5 }
                    else if params.expression == "Frown" { 4.2 }
                    else if params.expression == "Grimace" { 1.2 }
                    else { 0.0 };
    let ly = cy + corner_dy;

    // Upper lip (Cupid's bow — turned away from overhead light, so darker tone)
    let up = path();
    up.move_to(cx - hw, ly);
    up.cubic_to(cx - hw * 0.5, cy - up_h * 1.15, cx - hw * 0.22, cy - up_h * 1.25, cx, cy - up_h * 0.72);
    up.cubic_to(cx + hw * 0.22, cy - up_h * 1.25, cx + hw * 0.5, cy - up_h * 1.15, cx + hw, ly);
    up.quad_to(cx, cy + 1.5, cx - hw, ly);
    up.close();
    ctx.fill(up, upper_tone);

    // Lower lip (catches light, softer tone + bright highlight)
    let gap = if params.expression == "Open" { 5.0 } else if params.expression == "Grimace" { 2.5 } else { 0.0 };
    let lo = path();
    lo.move_to(cx - hw * 0.92, ly);
    lo.quad_to(cx, cy + gap + 1.0, cx + hw * 0.92, ly);
    lo.cubic_to(cx + hw * 0.55, cy + gap + lo_h * 1.2, cx - hw * 0.55, cy + gap + lo_h * 1.2, cx - hw * 0.92, ly);
    lo.close();
    ctx.fill(lo, lower_tone);

    // Open mouth / teeth interior
    if gap > 0.5 {
        let mouth_in = path();
        mouth_in.move_to(cx - hw * 0.78, ly);
        mouth_in.quad_to(cx, cy + 0.5, cx + hw * 0.78, ly);
        mouth_in.quad_to(cx, cy + gap + 2.2, cx - hw * 0.78, ly);
        mouth_in.close();
        ctx.fill(mouth_in, "#1E293BC0");
        // Subtle upper teeth glint
        ctx.rect(cx - hw * 0.48, cy + 0.5, hw * 0.96, min(gap * 0.65, 3.0), 1.0, "#FFFFFFD8", "none", 0.0);
    }

    // Specular highlight on lower lip
    ctx.ellipse(cx - hw * 0.14, cy + gap + lo_h * 0.48, hw * 0.28, lo_h * 0.26, "#FFFFFFBB", "none", 0.0);

    // Soft cast shadow directly beneath lower lip (mentolabial sulcus)
    ctx.ellipse(cx, cy + gap + lo_h * 1.25, hw * 0.48, 2.4, "#1E293B2C", "none", 0.0);

    // Center lip parting line (darkest at corners and center tubercle)
    let mid = path();
    mid.move_to(cx - hw, ly);
    mid.quad_to(cx - hw * 0.35, cy + 1.6, cx, cy + 0.8);
    mid.quad_to(cx + hw * 0.35, cy + 1.6, cx + hw, ly);
    ctx.stroke(mid, g_dark, 1.35);

    // Subtle corner crease dots
    ctx.circle(cx - hw, ly, 1.4, "#1E293B50", "none", 0.0);
    ctx.circle(cx + hw, ly, 1.4, "#1E293B50", "none", 0.0);

    // Delicate Cupid's bow outline
    let bow = path();
    bow.move_to(cx - hw * 0.42, cy - up_h * 0.9);
    bow.quad_to(cx - hw * 0.18, cy - up_h * 1.15, cx, cy - up_h * 0.72);
    bow.quad_to(cx + hw * 0.18, cy - up_h * 1.15, cx + hw * 0.42, cy - up_h * 0.9);
    ctx.stroke(bow, g_soft, 0.75);
}
