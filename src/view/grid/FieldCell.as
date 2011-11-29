package view.grid {

import command.Controller;
import command.netSend.MovePlayerCommand;

import flash.display.*;
import flash.events.*;
import flash.geom.Point;

public class FieldCell extends Sprite {
    public static var hxWidth:Number = 90;
    public static var hxHeight:Number = 100;
    public var index:Number;
    private var _x:Number;
    private var _y:Number;
    private var _state:Number;

    private static var _scale:Number = 1;

    public function FieldCell(index_:Number, x:Number, y:Number, state:Number) {
        index = index_;
        _x = x;
        _y = y;
        _state = state;
        draw(getColor(), 0.5);
        addEventListener(MouseEvent.MOUSE_OVER, mouseOver);
        addEventListener(MouseEvent.MOUSE_OUT, mouseOut);
        addEventListener(MouseEvent.CLICK, mouseClick);
    }

    public function set coo(p:Point):void {
        x = p.x;
        y = p.y;
    }

    public function draw(color:Number, alpha:Number = 0.01):void {

        graphics.beginFill(color, alpha);
        graphics.lineStyle(6, 0xFFFFFF, 0.05);
        graphics.moveTo(0, -50);
        graphics.lineTo(45, -25);
        graphics.lineTo(45, 25);
        graphics.lineTo(0, 50);
        graphics.lineTo(-45, 25);
        graphics.lineTo(-45, -25);
        graphics.lineTo(0, -50);
        graphics.endFill();
        this.scaleX = this.scaleY = _scale;
    }

    private function getColor():Number {
        if (_state == 0) {
            return 0x4444AA;
        } else if (_state == 1) {
            return 0xAA4444;
        } else {
            return 0x0;
        }
    }

    public function mouseClick(e:MouseEvent):void {
//      Main.getNet().sendRequest(index.toString());
        trace('click');
        Controller.execute(MovePlayerCommand, {x:_x, y:_y});
    }

    public function mouseOver(e:MouseEvent):void {
        graphics.clear();
        draw(0xFFBBBB, 0.5);
    }

    public function mouseOut(e:MouseEvent):void {
        graphics.clear();
        draw(getColor(), 0.5);
    }

    public static function set scale(value:Number):void {
        _scale = value;
        hxWidth = value * 90;
        hxHeight = value * 100;
    }

    public static function get scale():Number {
        return _scale;
    }
}
}