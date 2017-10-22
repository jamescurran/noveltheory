export class Rectangle {
    constructor(public Top: number, public Left: number, public Bottom: number, public Right: number) {}

    public get Width(): number { return (this.Right - this.Left) + 1; }

    public get Height(): number { return (this.Bottom - this.Top) + 1; }
}