fn pick_fill(raw, fallback) {
    if raw == "#EFF6FF" || raw == "#eff6ff" { fallback } else { raw }
}

fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;
    let base = pick_fill(ctx.fill_color(), "#F8FAFC");
    let g1 = "#1E293B0E";
    let g2 = "#1E293B1A";
    let g3 = "#1E293B2C";
    let g_line = "#1E293BA8";
    let g_soft = "#33415555";

    let sh = params.shape;
    let jw = params.jaw_width;

    // Neck base (drawn behind jaw, narrower so it never pokes past narrow Heart/Diamond chins)
    let nw = w * 0.165;
    let neck = path();
    neck.move_to(cx - nw, h * 0.78);
    neck.cubic_to(cx - nw, h * 0.88, cx - nw * 1.15, h * 0.94, cx - nw * 1.25, h * 0.99);
    neck.quad_to(cx, h * 1.01, cx + nw * 1.25, h * 0.99);
    neck.cubic_to(cx + nw * 1.15, h * 0.94, cx + nw, h * 0.88, cx + nw, h * 0.78);
    neck.close();
    ctx.fill_and_stroke(neck, base, g_line, 1.1);
    // Cast shadow from chin onto neck
    ctx.ellipse(cx + 2.0, h * 0.86, nw * 0.92, h * 0.055, g3, "none", 0.0);
    // Right neck lateral shadow
    let ns = path();
    ns.move_to(cx + nw * 0.25, h * 0.82);
    ns.line_to(cx + nw * 1.2, h * 0.99);
    ns.line_to(cx + nw, h * 0.78);
    ns.close();
    ctx.fill(ns, g2);

    // Head geometry parameters by shape
    let top_y = h * 0.05;
    let chin_y = if sh == "Long" { h * 0.90 } else if sh == "Round" { h * 0.84 } else { h * 0.86 };
    let cheek_y = h * 0.46;
    let jaw_y = h * 0.69;

    let top_w = w * (if sh == "Heart" { 0.44 } else if sh == "Diamond" { 0.36 } else if sh == "Long" { 0.38 } else { 0.42 });
    let cheek_w = w * (if sh == "Round" { 0.46 } else if sh == "Diamond" { 0.46 } else if sh == "Long" { 0.40 } else { 0.43 });
    let jaw_x = w * (if sh == "Square" { 0.37 } else if sh == "Heart" { 0.25 } else if sh == "Diamond" { 0.27 } else if sh == "Round" { 0.36 } else { 0.31 }) * jw;
    let chin_w = w * (if sh == "Square" { 0.16 } else if sh == "Heart" || sh == "Diamond" { 0.06 } else { 0.11 }) * jw;

    let head = path();
    head.move_to(cx, top_y);
    head.cubic_to(cx + top_w * 0.75, top_y, cx + cheek_w, top_y + h * 0.16, cx + cheek_w, cheek_y);
    head.cubic_to(cx + cheek_w, jaw_y - h * 0.08, cx + jaw_x * 1.05, jaw_y, cx + jaw_x * 0.88, jaw_y + h * 0.05);
    head.cubic_to(cx + jaw_x * 0.65, chin_y - h * 0.02, cx + chin_w, chin_y, cx, chin_y);
    head.cubic_to(cx - chin_w, chin_y, cx - jaw_x * 0.65, chin_y - h * 0.02, cx - jaw_x * 0.88, jaw_y + h * 0.05);
    head.cubic_to(cx - jaw_x * 1.05, jaw_y, cx - cheek_w, jaw_y - h * 0.08, cx - cheek_w, cheek_y);
    head.cubic_to(cx - cheek_w, top_y + h * 0.16, cx - top_w * 0.75, top_y, cx, top_y);
    head.close();
    ctx.fill_and_stroke(head, base, g_line, 1.35);

    // Directional studio graphite shading on right temple, cheek hollow, and lower jaw
    let rsh = path();
    rsh.move_to(cx + top_w * 0.45, top_y + h * 0.05);
    rsh.cubic_to(cx + cheek_w * 0.98, top_y + h * 0.18, cx + cheek_w * 0.98, cheek_y, cx + cheek_w * 0.95, jaw_y - h * 0.05);
    rsh.cubic_to(cx + jaw_x * 0.88, jaw_y + h * 0.06, cx + chin_w * 0.9, chin_y - 2.0, cx, chin_y - 1.0);
    rsh.cubic_to(cx + chin_w * 0.6, chin_y - h * 0.06, cx + jaw_x * 0.55, jaw_y, cx + cheek_w * 0.66, cheek_y + h * 0.04);
    rsh.cubic_to(cx + cheek_w * 0.74, top_y + h * 0.24, cx + top_w * 0.65, top_y + h * 0.1, cx + top_w * 0.45, top_y + h * 0.05);
    rsh.close();
    ctx.fill(rsh, g2);

    // Subtle cheek hollow shading (kept strictly inside jawline)
    ctx.ellipse(cx - jaw_x * 0.72, cheek_y + h * 0.12, w * 0.065, h * 0.085, g1, "none", 0.0);
    ctx.ellipse(cx + jaw_x * 0.72, cheek_y + h * 0.12, w * 0.075, h * 0.095, g2, "none", 0.0);
    // Subtle chin-pad highlight
    ctx.ellipse(cx - 2.0, chin_y - h * 0.05, w * 0.08, h * 0.03, "#FFFFFFAA", "none", 0.0);

    // Age lines (forehead creases + nasolabial folds)
    if params.age_lines != "None" {
        let al_col = if params.age_lines == "Deep" { g_soft } else { g3 };
        let al_w = if params.age_lines == "Deep" { 1.05 } else { 0.75 };
        // Forehead horizontal lines
        let f1 = path();
        f1.move_to(cx - w * 0.22, h * 0.24);
        f1.quad_to(cx, h * 0.225, cx + w * 0.22, h * 0.24);
        ctx.stroke(f1, al_col, al_w);
        if params.age_lines == "Deep" {
            let f2 = path();
            f2.move_to(cx - w * 0.18, h * 0.28);
            f2.quad_to(cx, h * 0.268, cx + w * 0.18, h * 0.28);
            ctx.stroke(f2, al_col, al_w * 0.9);
        }
        // Nasolabial smile/laugh folds
        let nl = path();
        nl.move_to(cx - w * 0.14, h * 0.56);
        nl.quad_to(cx - w * 0.22, h * 0.64, cx - w * 0.20, h * 0.72);
        ctx.stroke(nl, al_col, al_w);
        let nr = path();
        nr.move_to(cx + w * 0.14, h * 0.56);
        nr.quad_to(cx + w * 0.22, h * 0.64, cx + w * 0.20, h * 0.72);
        ctx.stroke(nr, al_col, al_w);
    }
}
