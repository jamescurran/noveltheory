System.register(["./Rope.js", "./Timer.js"], function (exports_1, context_1) {
    "use strict";
    var __moduleName = context_1 && context_1.id;
    var Rope_js_1, Timer_js_1, TwangViewModel;
    return {
        setters: [
            function (Rope_js_1_1) {
                Rope_js_1 = Rope_js_1_1;
            },
            function (Timer_js_1_1) {
                Timer_js_1 = Timer_js_1_1;
            }
        ],
        execute: function () {
            TwangViewModel = class TwangViewModel {
                constructor(canvas) {
                    this.rope = new Rope_js_1.Rope(canvas);
                    this.vertCenter = canvas.height / 2;
                    this.horizCenter = canvas.width / 2;
                    this.timer = new Timer_js_1.Timer(15, () => { this.Draw(); });
                    this.timer.Start();
                }
                Draw() {
                    this.rope.Step();
                    this.rope.Draw();
                }
                OnClick(jqeo) {
                    var evnt = jqeo.originalEvent;
                    var posX = evnt.layerX;
                    var posY = evnt.layerY - 120;
                    if (posY < this.vertCenter) {
                        if (posX > this.horizCenter)
                            this.rope.PluckTopRight();
                        else
                            this.rope.PluckTopLeft();
                    }
                    else {
                        if (posX > this.horizCenter)
                            this.rope.PluckBottomRight();
                        else
                            this.rope.PluckBottomLeft();
                    }
                }
                Release() {
                    this.rope.Release();
                }
                SetHarms(h1, h2, h3) {
                    this.rope.Preset(h1, h2, h3);
                }
                Start() {
                    this.timer.Start();
                }
                Stop() {
                    this.timer.Stop();
                }
                Reset() {
                    this.rope.Reset();
                    this.rope.Draw();
                }
                get Running() { return this.timer.IsEnabled; }
            };
            exports_1("TwangViewModel", TwangViewModel);
        }
    };
});
//# sourceMappingURL=TwangViewModel.js.map