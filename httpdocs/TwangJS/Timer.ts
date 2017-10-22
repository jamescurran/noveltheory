export class Timer 
{
    public constructor(public Interval: number, public Tick: (...args: any[]) => void) {}

    private id: any;
    public IsEnabled: boolean = false;


    public Start() 
    {
        if (!this.IsEnabled) 
        {
            this.id = setInterval(this.Tick, this.Interval);
            this.IsEnabled = true;
        }
    }

    public Stop() 
    {
        if (this.IsEnabled) 
        {
            clearInterval(this.id);
            this.IsEnabled = false;
        }
    }
}