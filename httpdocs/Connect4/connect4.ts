/// <reference path="jquery.d.ts" />

$(()=>
{
    $("thead td").Click(Drop);

    theBoard.reset();

});

    var theBoard : Board;
    var player: Space; 
    enum Space {Empty, Red, White};

function Drop(e:UIEvent) : boolean
{
    var $this= $(this);
    var col = $this.data("col") -1;

    if (theBoard[col][0] == Space.Empty)    // at least one space in column
    {
        var r:number = 1;
        while( r<7)
        {
            if (theBoard[col][r] != Space.Empty)
                break;
            ++r;
        }
        var row = r-1;
        theBoard.setCell(row, col,player);
    }
    return true;
}


class Board
{
    private  grid : Space[][];
    public reset()
    {
        for(var c = 0; c<7; ++c)
        for(var r = 0; r< 6; ++r)
        {
            this.setCell(r,c, Space.Empty);
        }
        
    }

    public setCell(row:number, col:number, color:Space)
    {
         this.grid[col][row] = Space.Empty
        var id = "#Cell-" + (row + 1) + "" + (col + 1);
        $(id).removeClass("Red White Empty").addClass(color.toString());
    }
}
