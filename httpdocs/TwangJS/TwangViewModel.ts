/// <reference path="../scripts/typings/jquery/jquery.d.ts" />


import { Rope} from "./Rope.js";
import { Timer } from "./Timer.js";



export class TwangViewModel {
    rope: Rope;
    timer: Timer;

    vertCenter: number;
    horizCenter: number;


    constructor(canvas: HTMLCanvasElement ) {
        this.rope = new Rope(canvas);

        this.vertCenter = canvas.height/2;
        this.horizCenter = canvas.width / 2;

        this.timer = new Timer(15, () => { this.Draw(); });
        this.timer.Start();
    }

    public Draw() {
        this.rope.Step();
        this.rope.Draw();
    }

    public OnClick(jqeo: JQueryEventObject) {
        
        var evnt = <PointerEvent>jqeo.originalEvent;
        var posX: number = evnt.layerX;
        //I have no idea why the Y value is 120 too high
        var posY: number = evnt.layerY - 120;

        if (posY < this.vertCenter) {
            if (posX > this.horizCenter)
                this.rope.PluckTopRight();
            else
                this.rope.PluckTopLeft();
        } else {
            if (posX > this.horizCenter)
                this.rope.PluckBottomRight();
            else
                this.rope.PluckBottomLeft();
        }
    }

    public Release()
    {
        this.rope.Release();
    }
    public SetHarms(h1:number, h2:number, h3:number) {
        this.rope.Preset(h1,h2,h3);
    }

    public Start() {
        this.timer.Start();
    }

    public Stop() {
        this.timer.Stop();
    }

    public Reset() {
        this.rope.Reset();
        this.rope.Draw();
    }

    public get Running():boolean { return this.timer.IsEnabled; }

}