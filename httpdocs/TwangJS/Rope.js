System.register([], function (exports_1, context_1) {
    "use strict";
    var __moduleName = context_1 && context_1.id;
    var Rope;
    return {
        setters: [],
        execute: function () {
            Rope = class Rope {
                constructor(canvas) {
                    this.canvas = canvas;
                    this.twangsize = 50;
                    this.scale = 32.0;
                    this.width = canvas.width;
                    this.height = canvas.height;
                    this.center = canvas.width / 2;
                    this.Reset();
                }
                Reset() {
                    this.Points = new Array(this.height);
                    this.velocity = new Array(this.height);
                    for (var i = 0; i < this.height; ++i) {
                        this.Points[i] = this.center * this.scale;
                        this.velocity[i] = 0;
                    }
                }
                Preset(h1, h2, h3) {
                    this.Points = new Array(this.height);
                    this.velocity = new Array(this.height);
                    var pi = Math.PI / this.height;
                    var amp = this.twangsize;
                    for (var i = 0; i < this.height; i++) {
                        var iPi = i * pi;
                        var x = this.center;
                        x += amp * Math.sin(iPi * h1);
                        x += amp * Math.sin(iPi * h2);
                        x += amp * Math.sin(iPi * h3);
                        this.Points[i] = x * this.scale;
                        this.velocity[i] = 0.0;
                    }
                }
                Step() {
                    var pts = new Array();
                    var prev = this.Points[0];
                    var x1 = prev / this.scale;
                    pts.push(x1);
                    for (var i = 1; i < this.height - 1; i++) {
                        var ac = (prev + this.Points[i + 1]) - 2 * this.Points[i];
                        this.velocity[i] = this.velocity[i] + ac / 2;
                        prev = this.Points[i];
                        this.Points[i] = this.Points[i] + this.velocity[i];
                        var x2 = this.Points[i] / this.scale;
                        pts.push(x2);
                    }
                    this.DispPoints = pts;
                }
                Draw() {
                    var ctx = this.canvas.getContext("2d");
                    ctx.fillRect(0, 0, this.width, this.height);
                    ctx.fillStyle = "White";
                    ctx.fill();
                    ctx.beginPath();
                    ctx.moveTo(this.DispPoints[0], 0);
                    ctx.lineWidth = 1;
                    ctx.strokeStyle = "Black";
                    for (var i = 1; i < this.DispPoints.length; ++i) {
                        ctx.lineTo(this.DispPoints[i], i);
                    }
                    ctx.stroke();
                }
                PluckTopCenter() {
                    this.Points[0] = this.center * this.scale;
                }
                PluckTopRight() {
                    this.Points[0] = (this.center + this.twangsize) * this.scale;
                }
                PluckTopLeft() {
                    this.Points[0] = (this.center - this.twangsize) * this.scale;
                }
                PluckBottomRight() {
                    this.Points[this.height - 1] = (this.center + this.twangsize) * this.scale;
                }
                PluckBottomLeft() {
                    this.Points[this.height - 1] = (this.center - this.twangsize) * this.scale;
                }
                Release() {
                    this.Points[0] = this.center * this.scale;
                    this.Points[this.height - 1] = this.center * this.scale;
                }
                PluckSpecific(pos, intensity) {
                    this.Points[pos] = intensity * this.scale;
                }
            };
            exports_1("Rope", Rope);
        }
    };
});
//# sourceMappingURL=Rope.js.map