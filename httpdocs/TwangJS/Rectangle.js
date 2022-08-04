System.register([], function (exports_1, context_1) {
    "use strict";
    var __moduleName = context_1 && context_1.id;
    var Rectangle;
    return {
        setters: [],
        execute: function () {
            Rectangle = class Rectangle {
                constructor(Top, Left, Bottom, Right) {
                    this.Top = Top;
                    this.Left = Left;
                    this.Bottom = Bottom;
                    this.Right = Right;
                }
                get Width() { return (this.Right - this.Left) + 1; }
                get Height() { return (this.Bottom - this.Top) + 1; }
            };
            exports_1("Rectangle", Rectangle);
        }
    };
});
//# sourceMappingURL=Rectangle.js.map