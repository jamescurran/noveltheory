System.register([], function (exports_1, context_1) {
    "use strict";
    var __moduleName = context_1 && context_1.id;
    var Timer;
    return {
        setters: [],
        execute: function () {
            Timer = class Timer {
                constructor(Interval, Tick) {
                    this.Interval = Interval;
                    this.Tick = Tick;
                    this.IsEnabled = false;
                }
                Start() {
                    if (!this.IsEnabled) {
                        this.id = setInterval(this.Tick, this.Interval);
                        this.IsEnabled = true;
                    }
                }
                Stop() {
                    if (this.IsEnabled) {
                        clearInterval(this.id);
                        this.IsEnabled = false;
                    }
                }
            };
            exports_1("Timer", Timer);
        }
    };
});
//# sourceMappingURL=Timer.js.map