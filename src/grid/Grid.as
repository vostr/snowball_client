package grid {
  import flash.display.Sprite;
  import flash.events.*;
  import flash.external.ExternalInterface;

  public class Grid extends Sprite {
    public var cells:Array = new Array();
    public var gridWidth:int = 15;
    public var gridHeight:int = 12;
    public function Grid() {
      var cell:GridCell;
      var move:Boolean = false;
      
      for (var i:Number = 0; i < gridWidth; i++) {
        
        for (var j:Number = 0; j < gridHeight; j++) {
          cell = new GridCell((i + 1) * (j + 1) - 1);
          cell.x = j * 90 + (move ? 45 : 0);
          cell.y = i * 75;
          
          //cell.changeColor();
          cells.push(cell);
          addChild(cell);
          
          //ExternalInterface.call('console.log', cells[0]);// cells[int(indexes[i])]);
        }
        
        move = !move;
      }
    }
    public function getPath(indexes:Array) : Array {
      
      var path:Array = new Array();
      for (var i:int = 0; i < indexes.length; i++) {
        path[i] = new Array();
        path[i].x = cells[indexes[i]].x;
        path[i].y = cells[indexes[i]].y;
        path[i].index = cells[indexes[i]].index;
        ExternalInterface.call('console.log',path[i].x);// cells[int(indexes[i])]);
      }  
      //ExternalInterface.call('console.log', path[0]);
      return path;
    }
  }
}
/*package fkengine
{
  import flash.display.Sprite;
  
  public class Grid extends Sprite
  {
    public function Grid ()
    {
      Hexagon.scale = 0.5;
      this.x = stage.stageWidth / 2;
      this.y = stage.stageHeight / 2;
      
      // draw honeyGrid with 60 cells
      drawGrid( 60 );
    }
    
    private function drawGrid ( n:uint ):void
    {
      var colors:Array = new Array( 0x33CC33, 0x006699, 0xCC3300, 0x663399, 0xFF9900, 0x336666 );
      var sectors:Array = new Array(
        new Array( 2, 0 ),
        new Array( 1, 1 ),
        new Array( -1, 1 ),
        new Array( -2, 0 ),
        new Array( -1, -1 ),
        new Array( 1, -1 ) );
      
      var w:Number = 0.50 * Hexagon.hxWidth;
      var h:Number = 0.75 * Hexagon.hxHeight;
      var r:uint, p:uint, s:uint;
      var hx:Hexagon;
      
      for ( var i:uint = 0; i <= n; i++ )
      {
        r = getRadius( i );
        p = getPosition( i, r );
        s = getSector( i, r, p );
        
        // create hexagon
        if ( r == 0 )
          hx = new Hexagon( 0xCCCCCC );
        else
          hx = new Hexagon( colors[s] );
        
        hx.x = w * ( r * sectors[s][0] - ( p % r ) * ( sectors[s][0] - sectors[ ( s + 1 ) % 6 ][0] ) );
        hx.y = h * ( r * sectors[s][1] - ( p % r ) * ( sectors[s][1] - sectors[ ( s + 1 ) % 6 ][1] ) );
        addChild( hx );
      }
    }
    
    private function getRadius ( i:uint ):uint
    {
      var r:uint = 0;
      
      while ( i > r * 6 )
        i -= r++ * 6;
      
      return r;
    }
    
    private function getPosition ( i:uint, r:uint ):uint
    {
      if ( r == 0 )
        return i;
      
      while ( r-- > 0 )
        i -= r * 6;
      
      return i - 1;
    }
    
    private function getSector ( i:uint, r:uint, s:uint ):uint
    {
      return Math.floor( s / r );
    }
  }
}*/

