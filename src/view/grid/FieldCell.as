package view.grid {

    import command.Controller;
    import command.netSend.PlayerCreateBulletCommand;
    import command.netSend.PlayerMoveCommand;
    import command.netSend.PlayerShotCommand;

    import flash.events.*;
    import flash.geom.Point;

    import net.opengames.client.gui.base.BaseSprite;

    public class FieldCell extends BaseSprite {
        public static var hxWidth:Number = 90;
        public static var hxHeight:Number = 100;
        public var index:Number;
        private var _x:Number;
        private var _y:Number;
        private var _state:Number;
        private var _mouseIsOver:Boolean;

        private static var _scale:Number = 1;

        public function FieldCell(index_:Number, x:Number, y:Number, state:Number)
        {
            index = index_;
            _x = x;
            _y = y;
            _state = state;
            draw();
            addEventListener(MouseEvent.MOUSE_OVER, mouseOver);
            addEventListener(MouseEvent.MOUSE_OUT, mouseOut);
            addEventListener(MouseEvent.CLICK, mouseClick);
        }

        public function set coo(p:Point):void
        {
            x = p.x;
            y = p.y;
        }

        override public function draw():void
        {
            graphics.clear();
            graphics.beginFill(getColor(), 0.5);
            graphics.lineStyle(6, 0xFFFFFF, 0.05);
            graphics.moveTo(-50, 0);
            graphics.lineTo(-25, 45);
            graphics.lineTo(25, 45);
            graphics.lineTo(50, 0);
            graphics.lineTo(25, -45);
            graphics.lineTo(-25, -45);
            graphics.lineTo(-50, 0);
//            graphics.moveTo(0, -50);
//            graphics.lineTo(45, -25);
//            graphics.lineTo(45, 25);
//            graphics.lineTo(0, 50);
//            graphics.lineTo(-45, 25);
//            graphics.lineTo(-45, -25);
//            graphics.lineTo(0, -50);
            graphics.endFill();
            this.scaleX = this.scaleY = _scale;
        }

        private function getColor():Number
        {
            if (_mouseIsOver) {
                return 0xFFBBBB;
            } else {
                if (_state == 0) {
                     return 0x4444AA;
                 } else if (_state == 1) {
                     return 0xAA4444;
                 } else {
                     return 0x0;
                 }
             }
        }

        public function mouseClick(e:MouseEvent):void
        {
//      Main.getNet().sendRequest(index.toString());
            //TODO:типизировать исходящие события
            if (e.shiftKey) {
                Controller.execute(PlayerCreateBulletCommand, {});
            } else if (e.ctrlKey) {
                Controller.execute(PlayerShotCommand, {x:_x, y:_y});
            } else {
                Controller.execute(PlayerMoveCommand, {x:_x, y:_y});
            }
        }

        public function mouseOver(e:MouseEvent):void
        {
            _mouseIsOver = true;
            draw();
        }

        public function mouseOut(e:MouseEvent):void
        {
            _mouseIsOver = false;
            draw();
        }

        public static function set scale(value:Number):void
        {
            _scale = value;
            hxWidth = value * 90;
            hxHeight = value * 100;
        }

        public static function get scale():Number
        {
            return _scale;
        }
    }
}