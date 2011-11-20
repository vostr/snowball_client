package grid {
  import flash.display.*;
  import flash.events.*;
  import flash.external.ExternalInterface;
  public class GridCell extends Sprite {
    public static var hxWidth:Number = 90;
    public static var hxHeight:Number = 100;
    public  var index:Number;
    
    private static var _scale:Number = 1;
    
    
    public function GridCell (index_:Number) {
      index = index_;
      draw(0x0, 0.5);
      addEventListener(MouseEvent.MOUSE_OVER, mouseOver);
      addEventListener(MouseEvent.MOUSE_OUT, mouseOut); 
      addEventListener(MouseEvent.CLICK, mouseClick);
    }
    public function draw(color:uint, alpha:Number = 0.01) : void {
      
      graphics.beginFill( color, alpha );
      graphics.lineStyle(6, 0xFFFFFF, 0.05 );
      graphics.moveTo(   0, -50 );
      graphics.lineTo(  45, -25 );
      graphics.lineTo(  45,  25 );
      graphics.lineTo(   0,  50 ),
      graphics.lineTo( -45,  25 );
      graphics.lineTo( -45, -25 );
      graphics.lineTo(   0, -50 );
      graphics.endFill();
      this.scaleX = this.scaleY = _scale;
    }
    public function mouseClick(e:MouseEvent): void {
//      Main.getNet().sendRequest(index.toString());
        trace('click');
    }
    public function mouseOver(e:MouseEvent): void {
      graphics.clear();
      draw(0x990000, 0.5);
            
    }
    public function mouseOut(e:MouseEvent): void {
      graphics.clear();
      draw(0x0, 0.5);
    }
    public static function set scale ( value:Number ):void {
      _scale = value;
      hxWidth = value * 90;
      hxHeight = value * 100;
    }
    
    public static function get scale ():Number {
      return _scale;
    }
  }
}