fn pick_fill(raw, fallback) {
    if raw == "#EFF6FF" || raw == "#eff6ff" { fallback } else { raw }
}

fn draw_one_eye(ctx, ex, cy, ew, eh, side, params, iris_col) {
    let sh = params.shape;
    let g1 = "#1E293B14";
    let g2 = "#1E293B28";
    let g_line = "#1E293BD0";
    let g_soft = "#33415566";

    // Outer corner tilt based on shape (side = -1 for left eye, +1 for right eye)
    let tilt = if sh == "Upturned" { -2.8 } else if sh == "Downturned" { 2.8 } else { 0.0 };
    let inner_x = ex - side * ew * 0.5;
    let outer_x = ex + side * ew * 0.5;
    let inner_y = cy + 0.8;
    let outer_y = cy + tilt;

    let open = eh * (if sh == "Round" { 1.18 } else if sh == "Narrow" { 0.72 } else { 1.0 });

    // Soft eye-socket shading above lid
    ctx.ellipse(ex, cy - open * 0.65, ew * 0.58, open * 0.65, g1, "none", 0.0);

    // Sclera (white of eye)
    let scl = path();
    scl.move_to(inner_x, inner_y);
    scl.cubic_to(inner_x + side * ew * 0.25, cy - open, outer_x - side * ew * 0.25, cy - open * 0.95 + tilt * 0.5, outer_x, outer_y);
    scl.cubic_to(outer_x - side * ew * 0.28, cy + open * 0.82 + tilt * 0.4, inner_x + side * ew * 0.28, cy + open * 0.85, inner_x, inner_y);
    scl.close();
    ctx.fill(scl, "#FFFFFF");

    // Upper eyelid cast shadow across top of sclera
    let top_sh = path();
    top_sh.move_to(inner_x, inner_y);
    top_sh.cubic_to(inner_x + side * ew * 0.25, cy - open, outer_x - side * ew * 0.25, cy - open * 0.95 + tilt * 0.5, outer_x, outer_y);
    top_sh.quad_to(ex, cy - open * 0.35, inner_x, inner_y);
    top_sh.close();
    ctx.fill(top_sh, g2);

    // Iris & pupil
    let gaze_dx = if params.gaze == "Left" { -ew * 0.12 } else if params.gaze == "Right" { ew * 0.12 } else { 0.0 };
    let ir = min(open * 0.82, ew * 0.24);
    let ix = ex + gaze_dx;
    let iy = cy - open * 0.05;
    ctx.circle(ix, iy, ir, iris_col, "#1E293BC0", 1.1);
    ctx.circle(ix, iy, ir * 0.72, "#1E293B28", "none", 0.0);
    ctx.circle(ix, iy, ir * 0.44, "#0F172A", "none", 0.0);
    // Crisp specular catchlight (upper-left)
    ctx.circle(ix - ir * 0.32, iy - ir * 0.32, max(1.3, ir * 0.22), "#FFFFFFEE", "none", 0.0);

    // Upper lash line (heavier, realistic charcoal stroke)
    let ul = path();
    ul.move_to(inner_x, inner_y);
    ul.cubic_to(inner_x + side * ew * 0.25, cy - open, outer_x - side * ew * 0.25, cy - open * 0.95 + tilt * 0.5, outer_x, outer_y);
    ctx.stroke(ul, g_line, 1.9);

    // Lower lid rim (much lighter & delicate)
    let ll = path();
    ll.move_to(inner_x + side * 2.0, inner_y + 0.5);
    ll.cubic_to(inner_x + side * ew * 0.3, cy + open * 0.82, outer_x - side * ew * 0.28, cy + open * 0.78 + tilt * 0.4, outer_x - side * 1.0, outer_y + 0.5);
    ctx.stroke(ll, g_soft, 0.95);

    // Upper eyelid crease
    let cr_off = if sh == "Hooded" { open * 1.12 } else { open * 1.38 };
    let cr = path();
    cr.move_to(inner_x + side * ew * 0.06, cy - open * 0.35);
    cr.quad_to(ex, cy - cr_off, outer_x + side * 2.0, outer_y - open * 0.25);
    ctx.stroke(cr, g_soft, if sh == "Hooded" { 1.15 } else { 0.85 });

    // Optional soft under-eye crease & shadow
    if params.under_eye {
        let ue = path();
        ue.move_to(inner_x + side * ew * 0.12, cy + open * 1.12);
        ue.quad_to(ex, cy + open * 1.48, outer_x - side * ew * 0.05, outer_y + open * 1.05);
        ctx.stroke(ue, "#1E293B28", 1.1);
    }
}

fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;
    let cy = h * 0.54;
    let iris_col = pick_fill(ctx.fill_color(), "#64748B");

    let half_sep = w * 0.27 * params.spacing;
    let ew = w * 0.28;
    let eh = h * 0.26 * params.openness;

    draw_one_eye(ctx, cx - half_sep, cy, ew, eh, -1.0, params, iris_col);
    draw_one_eye(ctx, cx + half_sep, cy, ew, eh, 1.0, params, iris_col);
}
