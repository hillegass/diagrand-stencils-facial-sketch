fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;

    let g1 = "#1E293B0C";
    let g2 = "#1E293B16";
    let g3 = "#1E293B24";
    let g4 = "#1E293B38";
    let g5 = "#1E293B5C";
    let g_dark = "#1E293BC8";
    let g_line = "#1E293B88";
    let g_soft = "#33415548";
    let hi = "#FFFFFFB8";

    let style = params.style;
    let wf = params.width;
    let flared = params.nostrils == "Flared";

    let bridge_top = if style == "Button" { h * 0.16 } else if style == "Long" { h * 0.04 } else { h * 0.08 };
    let tip_y = if style == "Button" { h * 0.68 } else if style == "Long" { h * 0.82 } else if style == "Aquiline" { h * 0.78 } else { h * 0.74 };
    let base_y = tip_y + h * 0.075;

    let bw = w * 0.105 * wf * (if style == "Broad" { 1.38 } else if style == "Aquiline" { 0.85 } else { 1.0 });
    let wing_w = w * 0.29 * wf * (if style == "Broad" { 1.34 } else if style == "Bulbous" { 1.18 } else if style == "Button" { 0.88 } else { 1.0 });
    let tip_w = w * 0.145 * wf * (if style == "Bulbous" { 1.42 } else if style == "Broad" { 1.2 } else if style == "Aquiline" { 0.85 } else { 1.0 });
    let flare = if flared { 1.16 } else { 1.0 };
    let span = tip_y - bridge_top;

    // 1. Soft glabella hollowing
    ctx.ellipse(cx, bridge_top + h * 0.04, bw * 1.6, h * 0.055, g1, "none", 0.0);
    ctx.ellipse(cx + bw * 0.5, bridge_top + h * 0.05, bw * 1.1, h * 0.045, g1, "none", 0.0);

    // 2. Subtle left lateral nose plane
    let lp = path();
    lp.move_to(cx - bw * 1.6, bridge_top + h * 0.02);
    lp.cubic_to(cx - bw * 1.1, bridge_top + span * 0.35, cx - wing_w * 0.92, tip_y - h * 0.14, cx - wing_w * 1.05 * flare, tip_y);
    lp.quad_to(cx - wing_w * 0.65, tip_y + h * 0.03, cx - tip_w * 0.85, tip_y - h * 0.03);
    lp.cubic_to(cx - bw * 0.72, bridge_top + span * 0.52, cx - bw * 0.85, bridge_top + span * 0.2, cx - bw * 1.6, bridge_top + h * 0.02);
    lp.close();
    ctx.fill(lp, g1);

    // 3. Layered right lateral nose plane (smooth charcoal gradient)
    let rp1 = path();
    rp1.move_to(cx + bw * 0.45, bridge_top + h * 0.03);
    rp1.cubic_to(cx + bw * 1.65, bridge_top + span * 0.22, cx + wing_w * 1.08, tip_y - h * 0.16, cx + wing_w * 1.14 * flare, tip_y + h * 0.01);
    rp1.quad_to(cx + wing_w * 0.65, base_y + h * 0.06, cx + tip_w * 0.2, base_y + h * 0.03);
    rp1.quad_to(cx + tip_w * 0.75, tip_y - h * 0.04, cx + bw * 0.45, bridge_top + h * 0.03);
    rp1.close();
    ctx.fill(rp1, g2);

    let rp2 = path();
    rp2.move_to(cx + bw * 0.65, bridge_top + h * 0.06);
    rp2.cubic_to(cx + bw * 1.25, bridge_top + span * 0.3, cx + bw * 1.55, tip_y - h * 0.16, cx + wing_w * 0.92 * flare, tip_y - h * 0.01);
    rp2.quad_to(cx + tip_w * 0.95, tip_y + h * 0.04, cx + tip_w * 0.35, tip_y - h * 0.02);
    rp2.cubic_to(cx + bw * 0.62, bridge_top + span * 0.55, cx + bw * 0.58, bridge_top + span * 0.22, cx + bw * 0.65, bridge_top + h * 0.06);
    rp2.close();
    ctx.fill(rp2, g2);

    let rp3 = path();
    rp3.move_to(cx + bw * 0.9, bridge_top + h * 0.10);
    rp3.cubic_to(cx + bw * 1.5, bridge_top + span * 0.4, cx + wing_w * 0.85, tip_y - h * 0.12, cx + wing_w * 0.72 * flare, tip_y + h * 0.02);
    rp3.quad_to(cx + tip_w * 0.65, tip_y + h * 0.02, cx + bw * 0.72, bridge_top + span * 0.55);
    rp3.quad_to(cx + bw * 0.75, bridge_top + span * 0.28, cx + bw * 0.9, bridge_top + h * 0.10);
    rp3.close();
    ctx.fill(rp3, g2);

    if style == "Aquiline" {
        let hump_y = bridge_top + span * 0.44;
        ctx.ellipse(cx + bw * 0.25, hump_y + 2.5, bw * 0.95, h * 0.032, g2, "none", 0.0);
        ctx.ellipse(cx - bw * 0.08, hump_y - 1.5, bw * 0.55, h * 0.022, hi, "none", 0.0);
    }

    // Cast & core underside shadows
    let cast = path();
    cast.move_to(cx - wing_w * 0.85 * flare, base_y - h * 0.01);
    cast.quad_to(cx, base_y + h * 0.095, cx + wing_w * 1.05 * flare, base_y + h * 0.01);
    cast.quad_to(cx + wing_w * 0.45, base_y + h * 0.12, cx + 2.0, base_y + h * 0.105);
    cast.quad_to(cx - wing_w * 0.45, base_y + h * 0.10, cx - wing_w * 0.85 * flare, base_y - h * 0.01);
    cast.close();
    ctx.fill(cast, g2);

    let tip_dip = if style == "Aquiline" { base_y + h * 0.05 } else if style == "Button" { base_y - h * 0.015 } else { base_y + h * 0.025 };
    let under = path();
    under.move_to(cx - wing_w * 0.92 * flare, tip_y + h * 0.005);
    under.quad_to(cx - tip_w * 0.9, tip_y - h * 0.03, cx, tip_y - h * 0.015);
    under.quad_to(cx + tip_w * 0.9, tip_y - h * 0.03, cx + wing_w * 0.92 * flare, tip_y + h * 0.005);
    under.quad_to(cx + wing_w * 0.55 * flare, base_y + h * 0.03, cx, tip_dip);
    under.quad_to(cx - wing_w * 0.55 * flare, base_y + h * 0.03, cx - wing_w * 0.92 * flare, tip_y + h * 0.005);
    under.close();
    ctx.fill(under, g3);

    ctx.ellipse(cx + tip_w * 0.12, tip_y + h * 0.025, tip_w * 0.85, h * 0.032, g3, "none", 0.0);

    // Bridge & tip specular highlights
    ctx.ellipse(cx - bw * 0.12, bridge_top + span * 0.42, bw * 0.32, span * 0.28, hi, "none", 0.0);
    let tr = if style == "Bulbous" { tip_w * 0.62 } else if style == "Button" { tip_w * 0.52 } else { tip_w * 0.44 };
    ctx.ellipse(cx - tip_w * 0.18, tip_y - h * 0.045, tr, tr * 0.72, hi, "none", 0.0);

    // Broken pencil contours
    let rba = path();
    rba.move_to(cx + bw * 0.85, bridge_top + span * 0.12);
    rba.cubic_to(cx + bw * 0.78, bridge_top + span * 0.42, cx + bw * 1.05, tip_y - h * 0.18, cx + tip_w * 0.82, tip_y - h * 0.07);
    ctx.stroke(rba, g_soft, 0.8);

    let wing_top = tip_y - h * 0.095;
    let lw_p = path();
    lw_p.move_to(cx - wing_w * 0.82 * flare, wing_top);
    lw_p.cubic_to(cx - wing_w * 1.15 * flare, wing_top + h * 0.035, cx - wing_w * 1.08 * flare, base_y + h * 0.015, cx - wing_w * 0.62 * flare, base_y + h * 0.01);
    ctx.stroke(lw_p, g_line, 1.05);

    let rw_p = path();
    rw_p.move_to(cx + wing_w * 0.82 * flare, wing_top);
    rw_p.cubic_to(cx + wing_w * 1.15 * flare, wing_top + h * 0.035, cx + wing_w * 1.08 * flare, base_y + h * 0.015, cx + wing_w * 0.62 * flare, base_y + h * 0.01);
    ctx.stroke(rw_p, g_dark, 1.15);

    let rwc = path();
    rwc.move_to(cx + wing_w * 0.92 * flare, wing_top - h * 0.02);
    rwc.cubic_to(cx + wing_w * 1.24 * flare, wing_top + h * 0.03, cx + wing_w * 1.18 * flare, base_y + h * 0.02, cx + wing_w * 0.78 * flare, base_y + h * 0.025);
    ctx.stroke(rwc, g4, 1.8);

    let gull = path();
    gull.move_to(cx - tip_w * 0.95, tip_y + h * 0.025);
    gull.quad_to(cx - tip_w * 0.4, tip_dip + 0.8, cx, tip_dip);
    gull.quad_to(cx + tip_w * 0.4, tip_dip + 0.8, cx + tip_w * 0.95, tip_y + h * 0.025);
    ctx.stroke(gull, g_dark, 1.1);

    // Nostrils
    let nos_rx = wing_w * 0.25 * flare;
    let nos_ry = h * (if flared { 0.034 } else if style == "Button" { 0.030 } else { 0.024 });
    let nos_x = wing_w * 0.50 * flare;
    let nos_y = tip_y + h * 0.048;

    for side in [-1.0, 1.0] {
        let nx = cx + side * nos_x;
        let nh = path();
        nh.move_to(nx + side * nos_rx * 1.15, nos_y + nos_ry * 0.35);
        nh.quad_to(nx + side * nos_rx * 0.1, nos_y - nos_ry * 1.35, nx - side * nos_rx * 1.15, nos_y + nos_ry * 0.15);
        nh.quad_to(nx, nos_y + nos_ry * 1.0, nx + side * nos_rx * 1.15, nos_y + nos_ry * 0.35);
        nh.close();
        ctx.fill(nh, g5);

        let n_in = path();
        n_in.move_to(nx + side * nos_rx * 0.85, nos_y + nos_ry * 0.25);
        n_in.quad_to(nx + side * nos_rx * 0.1, nos_y - nos_ry * 0.95, nx - side * nos_rx * 0.8, nos_y + nos_ry * 0.05);
        n_in.quad_to(nx, nos_y + nos_ry * 0.65, nx + side * nos_rx * 0.85, nos_y + nos_ry * 0.25);
        n_in.close();
        ctx.fill(n_in, g_dark);
    }

    // Philtrum dimple
    let ph_y = tip_dip + h * 0.04;
    let ph_h = min(h - ph_y - 1.0, h * 0.11);
    if ph_h > 3.0 {
        ctx.ellipse(cx, ph_y + ph_h * 0.5, 3.2, ph_h * 0.45, g2, "none", 0.0);
        ctx.line(cx + 3.2, ph_y, cx + 4.2, ph_y + ph_h, g3, 0.9);
    }
}
