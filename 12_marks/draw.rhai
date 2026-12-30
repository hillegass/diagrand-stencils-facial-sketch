fn draw(ctx, rect, params) {
    let w = rect.width;
    let h = rect.height;
    let cx = w * 0.5;
    let cy = h * 0.5;
    let t = params.type;

    if t == "Mole" {
        ctx.circle(cx, cy, 3.2, "#1E293BD0", "none", 0.0);
    } else if t == "Freckles" {
        let pts = [[0.2,0.4],[0.3,0.55],[0.36,0.35],[0.48,0.48],[0.55,0.32],[0.64,0.54],[0.75,0.42],[0.82,0.58],[0.42,0.62],[0.68,0.36]];
        for pt in pts {
            ctx.circle(w * pt[0], h * pt[1], 1.2, "#33415577", "none", 0.0);
        }
    } else if t == "Dimples" {
        let l = path();
        l.move_to(w * 0.22, h * 0.32);
        l.quad_to(w * 0.16, cy, w * 0.22, h * 0.68);
        ctx.stroke(l, "#33415566", 1.2);
        let r = path();
        r.move_to(w * 0.78, h * 0.32);
        r.quad_to(w * 0.84, cy, w * 0.78, h * 0.68);
        ctx.stroke(r, "#33415566", 1.2);
    } else if t == "Bandage" {
        ctx.rect(w * 0.14, h * 0.30, w * 0.72, h * 0.40, 6.0, "#FEF3C7", "#78350F", 1.1);
        ctx.rect(w * 0.36, h * 0.33, w * 0.28, h * 0.34, 2.0, "#FFFBEB", "#B4530966", 0.8);
    } else {
        // Realistic facial scar with subtle cross-stitch marks
        let p = path();
        p.move_to(w * 0.22, h * 0.18);
        p.quad_to(cx + 4.0, cy, w * 0.74, h * 0.82);
        ctx.stroke(p, "#33415599", 1.6);
        for i in 1..5 {
            let f = i / 5.0;
            let sx = w * (0.22 + f * 0.52);
            let sy = h * (0.18 + f * 0.64);
            ctx.line(sx - 4.0, sy + 3.0, sx + 4.0, sy - 3.0, "#33415566", 0.85);
        }
    }
}
