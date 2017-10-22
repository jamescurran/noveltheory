/// <reference path="../scripts/typings/jquery/jquery.d.ts" />

export class Rope {
        Points: number[];
        DispPoints: number[];
        velocity: number[];
        center: number;
        width: number;
        height: number;


        twangsize: number = 50;
        scale: number = 32.0;

        constructor(public canvas: HTMLCanvasElement) {
            this.width = canvas.width;
            this.height = canvas.height;
            this.center = canvas.width / 2;
            this.Reset();
        }

        public Reset() {
            this.Points = new Array<number>(this.height);
            this.velocity = new Array<number>(this.height);
            for (var i = 0; i < this.height; ++i) {
                this.Points[i] = this.center * this.scale;
                this.velocity[i] = 0;
            }
        }

        public Preset(h1: number, h2: number, h3: number) {
            this.Points = new Array<number>(this.height);
            this.velocity = new Array<number>(this.height);

            var pi: number = Math.PI / this.height;
            var amp: number = this.twangsize;
            for (var i = 0; i < this.height; i++) {
                var iPi: number = i * pi;
                var x: number = this.center;
                x += amp * Math.sin(iPi * h1);
                x += amp * Math.sin(iPi * h2);
                x += amp * Math.sin(iPi * h3);
                this.Points[i] = x * this.scale;
                this.velocity[i] = 0.0;
            }
        }

        public Step() {
            var pts = new Array<number>();
            var prev: number = this.Points[0];
            var x1 = prev / this.scale;
            pts.push(x1);
            for (var i = 1; i < this.height - 1; i++) {
                var ac: number = (prev + this.Points[i + 1]) - 2 * this.Points[i];
                this.velocity[i] = this.velocity[i] + ac / 2;
                prev = this.Points[i];
                this.Points[i] = this.Points[i] + this.velocity[i];

                var x2: number = this.Points[i] / this.scale;
                pts.push(x2);
            }
            this.DispPoints = pts;
        }
    
        public Draw() {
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

        public PluckTopCenter() {
            this.Points[0] = this.center * this.scale;
        }

        public PluckTopRight() {
            this.Points[0] = (this.center + this.twangsize) * this.scale;
        }

        public PluckTopLeft() {
            this.Points[0] = (this.center - this.twangsize) * this.scale;
        }

        public PluckBottomRight() {
            this.Points[this.height - 1] = (this.center + this.twangsize) * this.scale;
        }

        public PluckBottomLeft() {
            this.Points[this.height - 1] = (this.center - this.twangsize) * this.scale;
        }

        public Release() {
            this.Points[0] = this.center * this.scale;
            this.Points[this.height - 1] = this.center * this.scale;
        }

        public PluckSpecific(pos: number, intensity: number) {
            this.Points[pos] = intensity * this.scale;
        }

    }