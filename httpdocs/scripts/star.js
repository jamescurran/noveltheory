    var rotation = 3;

    setInterval(DrawAndRotate, 400);


    function DrawAndRotate() {
        var c = document.getElementById("star");
        var ctx = c.getContext("2d");

        ctx.clearRect(-50, -50, 600, 600);
//        ctx.scale(.9, .9);
        ctx.translate(250, 250);
        ctx.rotate(rotation * Math.PI/180);
        ctx.translate(-250, -250);
        Draw(ctx);
    }



    function Draw(ctx) {
        ctx.beginPath();
        ctx.moveTo(160, 269);
        ctx.lineTo(80, 259);
        ctx.lineTo(0, 249);
        ctx.lineTo(80, 239);
        ctx.lineTo(160, 229);
        ctx.lineTo(104, 198);
        ctx.lineTo(48, 166);
        ctx.lineTo(110, 183);
        ctx.lineTo(172, 200);
        ctx.lineTo(123, 137);
        ctx.lineTo(73, 73);
        ctx.lineTo(137, 123);
        ctx.lineTo(200, 172);
        ctx.lineTo(183, 110);
        ctx.lineTo(166, 48);
        ctx.lineTo(198, 104);
        ctx.lineTo(230, 160);
        ctx.lineTo(230, 160);
        ctx.lineTo(240, 80);
        ctx.lineTo(250, 0);
        ctx.lineTo(260, 80);
        ctx.lineTo(270, 160);
        ctx.lineTo(301, 104);
        ctx.lineTo(333, 48);
        ctx.lineTo(316, 110);
        ctx.lineTo(299, 172);
        ctx.lineTo(362, 122);
        ctx.lineTo(426, 73);
        ctx.lineTo(376, 136);
        ctx.lineTo(327, 200);
        ctx.lineTo(389, 183);
        ctx.lineTo(451, 166);
        ctx.lineTo(395, 198);
        ctx.lineTo(339, 229);
        ctx.lineTo(419, 239);
        ctx.lineTo(499, 249);
        ctx.lineTo(419, 259);
        ctx.lineTo(339, 269);
        ctx.lineTo(395, 301);
        ctx.lineTo(451, 333);
        ctx.lineTo(389, 316);
        ctx.lineTo(327, 299);
        ctx.lineTo(376, 362);
        ctx.lineTo(426, 426);
        ctx.lineTo(362, 376);
        ctx.lineTo(299, 327);
        ctx.lineTo(316, 389);
        ctx.lineTo(333, 451);
        ctx.lineTo(301, 395);
        ctx.lineTo(270, 339);
        ctx.lineTo(269, 339);
        ctx.lineTo(259, 419);
        ctx.lineTo(250, 500);
        ctx.lineTo(240, 419);
        ctx.lineTo(230, 339);
        ctx.lineTo(198, 395);
        ctx.lineTo(166, 451);
        ctx.lineTo(184, 389);
        ctx.lineTo(201, 327);
        ctx.lineTo(137, 377);
        ctx.lineTo(74, 426);
        ctx.lineTo(123, 363);
        ctx.lineTo(173, 299);
        ctx.lineTo(110, 316);
        ctx.lineTo(48, 333);
        ctx.lineTo(104, 301);
//    ctx.lineTo(160, 269);
        ctx.closePath();
        ctx.lineWidth = 6;
        ctx.strokeStyle = "brown";

        var grd = ctx.createRadialGradient(0, 0, 250, 500, 500, 250);
        grd.addColorStop(0, "Yellow");
        grd.addColorStop(0.7, "Gold");
        grd.addColorStop(0.9, "DarkGoldenrod");
        ctx.fillStyle = grd;
        ctx.stroke();
        ctx.fill();

        ctx.lineWidth = 1;
        ctx.strokeStyle = "BlueViolet";

        grd = ctx.createLinearGradient(0, 0, 500, 500);
        grd.addColorStop(0, "Blue");
        grd.addColorStop(0.5, "Red");
        grd.addColorStop(1, "Blue");
        ctx.fillStyle = grd;

        drawEllipseByCenter(ctx, 250, 250, 500, 9);
        ctx.fill();
        drawEllipseByCenter(ctx, 250, 250, 9, 500);
        ctx.fill();
    }

    function drawEllipseByCenter(ctx, cx, cy, w, h) {
        drawEllipse(ctx, cx - w / 2.0, cy - h / 2.0, w, h);
    }

    function drawEllipse(ctx, x, y, w, h) {
        var kappa = .5522848,
            ox = (w / 2) * kappa, // control point offset horizontal
            oy = (h / 2) * kappa, // control point offset vertical
            xe = x + w,           // x-end
            ye = y + h,           // y-end
            xm = x + w / 2,       // x-middle
            ym = y + h / 2;       // y-middle

        ctx.beginPath();
        ctx.moveTo(x, ym);
        ctx.bezierCurveTo(x, ym - oy, xm - ox, y, xm, y);
        ctx.bezierCurveTo(xm + ox, y, xe, ym - oy, xe, ym);
        ctx.bezierCurveTo(xe, ym + oy, xm + ox, ye, xm, ye);
        ctx.bezierCurveTo(xm - ox, ye, x, ym + oy, x, ym);
        //ctx.closePath(); // not used correctly, see comments (use to close off open path)
        ctx.stroke();
    }
