/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:23
 * To change this template use File | Settings | File Templates.
 */
package view {
    import command.Controller;
    import command.netSend.PlayerShotCommand;

    import flash.events.MouseEvent;
    import flash.geom.Point;
    import flash.text.TextField;

    import model.GameModel;
    import model.valueObjects.ActionBulletCreateVO;
    import model.valueObjects.ActionShotVO;

    import model.valueObjects.MoveVO;

    import model.valueObjects.PlayerVO;

    import net.opengames.client.gui.base.BaseSprite;

    import view.grid.Field;

    public class Player extends BaseSprite {
        private var _vo:PlayerVO;
//    private var _moveVO:MoveVO;
        private var _tf:TextField;

        protected var _animState:String;
        static protected const ANIM_STAY:String = 'stay';
        static protected const ANIM_WALK:String = 'walk';
        static protected const ANIM_CREATE_BULLET:String = 'createBullet';
        static protected const ANIM_SHOT:String = 'shot';

        public function Player(vo:PlayerVO)
        {
            _vo = vo;
            _tf = new TextField();
            _tf.width = 30;
            _tf.height = 20;
            bulletQuantity = _vo.bulletQuantity;
            addChild(_tf);
            pos = vo.lastPathPos;

            addEventListener(MouseEvent.CLICK, clickEventHandler);

            animState = ANIM_STAY;
        }

        public function clickEventHandler(e:MouseEvent):void
        {
//            Controller.execute(PlayerShotCommand, {x:_x, y:_y});
        }

//        public function drawColor():void
//        {
//            graphics.clear();
//            graphics.lineStyle(1, 0x00FF00);
//            graphics.beginFill(0xFF0000, 0.5);
//            graphics.drawCircle(0, 0, 30);
//            graphics.endFill();
//        }
//
//        public function drawColorShoting():void
//        {
//            graphics.clear();
//            graphics.lineStyle(1, 0x0);
//            graphics.beginFill(0xFFFFFF, 0.5);
//            graphics.drawCircle(0, 0, 30);
//            graphics.endFill();
//        }
//
//        public function drawBulletCreating():void
//        {
//            graphics.clear();
//            graphics.lineStyle(1, 0x0);
//            graphics.beginFill(0xFFFF00, 0.5);
//            graphics.drawCircle(0, 0, 30);
//            graphics.endFill();
//        }

        override public function draw():void
        {
            var newAnim:String = ANIM_STAY;

            if (vo.move.path.length == 1) {
                pos = vo.move.getPointByIndex(-1);
            } else if (vo.move.path.length > 1) {
                if (GameModel.fight.serverTime > vo.move.endTime) {
                    pos = vo.move.getPointByIndex(-1);
                } else if (GameModel.fight.serverTime < vo.move.startTime) {
                    //TODO: ещё не начали движение - переделать на события
                } else {
                    //TODO: оптимизировать чтобы каждый раз не считалось
                    var timePastFromStart:Number = vo.move.timePastFromStart;

                    var pointFrom:Point = vo.move.getPointByIndex(Math.floor(timePastFromStart / vo.move.transitionLengthTime));
                    var pointToIndex:Number = Math.min(Math.floor(timePastFromStart / vo.move.transitionLengthTime) + 1, vo.move.path.length - 1);
                    var pointTo:Point = vo.move.getPointByIndex(pointToIndex);
                    var curTimePosPerc:Number = (timePastFromStart % vo.move.transitionLengthTime) / vo.move.transitionLengthTime;

                    pointFrom = Field.convertPosToCoo(pointFrom);
                    pointTo = Field.convertPosToCoo(pointTo);

                    var newX:Number = pointFrom.x + (pointTo.x - pointFrom.x) * curTimePosPerc;
                    var newY:Number = pointFrom.y + (pointTo.y - pointFrom.y) * curTimePosPerc;

                    coo = new Point(newX, newY);

                    newAnim = ANIM_WALK;
                }
            }

            if (newAnim == ANIM_STAY) {
                if (vo.shot) {
                    if (vo.shot.startTime < GameModel.fight.serverTime && GameModel.fight.serverTime < vo.shot.endTime) {
                        newAnim = ANIM_SHOT;
                    }
                }
            }

            if (newAnim == ANIM_STAY) {
                if (vo.bulletCreate) {
                    if (vo.bulletCreate.startTime < GameModel.fight.serverTime && GameModel.fight.serverTime < vo.bulletCreate.endTime) {
                        newAnim = ANIM_CREATE_BULLET;
                    }
                }
            }

            animState = newAnim;
        }

        public function set move(moveVO:MoveVO):void
        {
            _vo.move = moveVO;
        }

        public function set shot(shotVO:ActionShotVO):void
        {
            _vo.shot = shotVO;
        }

        public function set bulletCreate(bulletCreateVO:ActionBulletCreateVO):void
        {
            _vo.bulletCreate = bulletCreateVO;
        }

        public function set bulletQuantity(q:Number):void
        {
            _tf.text = q.toString()
        }

        public function get vo():PlayerVO
        {
            return _vo;
        }

        public function set coo(p:Point):void
        {
            x = p.x;
            y = p.y;
        }

        public function get coo():Point
        {
            return new Point(x, y);
        }

        public function set pos(p:Point):void
        {
            coo = Field.convertPosToCoo(p);
        }

        public function destroy():void
        {
            _vo = null;
        }

        protected function set animState(s:String):void
        {
            _animState = s;

            graphics.clear();
            graphics.lineStyle(3, 0xFF0000);


            switch (s) {
                case ANIM_STAY:
                    graphics.beginFill(0x000000, 0.5);
                    break;
                case ANIM_WALK:
                    graphics.beginFill(0x00FF00, 0.5);
                    break;
                case ANIM_CREATE_BULLET:
                    graphics.beginFill(0xFFFF00, 0.5);
                    break;
                case ANIM_SHOT:
                    graphics.beginFill(0xFF0000, 0.5);
                    break;
            }

            graphics.drawCircle(0, 0, 30);
            graphics.endFill();
        }
    }
}
