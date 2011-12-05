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
    import model.valueObjects.ActionDamageVO;
    import model.valueObjects.ActionShotVO;

    import model.valueObjects.ActionMoveVO;

    import model.valueObjects.PlayerVO;

    import net.opengames.client.gui.base.BaseSprite;

    import view.grid.Field;

    public class Player extends BaseSprite {
        private var _vo:PlayerVO;
//    private var _moveVO:MoveVO;
        private var _tf:TextField;
        private var _tfHealth:TextField;

        protected var _animState:String;
        static protected const ANIM_STAY:String = 'stay';
        static protected const ANIM_WALK:String = 'walk';
        static protected const ANIM_CREATE_BULLET:String = 'createBullet';
        static protected const ANIM_SHOT:String = 'shot';
        static protected const ANIM_DAMAGE:String = 'damage';

        public function Player(vo:PlayerVO)
        {
            _vo = vo;

            _tf = new TextField();
            _tf.x = -30;
            _tf.y = -20;
            _tf.width = 60;
            _tf.height = 20;
            addChild(_tf);

            _tfHealth = new TextField();
            _tfHealth.x = -30;
            _tfHealth.y = 0;
            _tfHealth.width = 60;
            _tfHealth.height = 20;
            addChild(_tfHealth);

            bulletQuantity = _vo.bulletQuantity;
            pos = vo.lastPathPos;

            addEventListener(MouseEvent.CLICK, clickEventHandler);

            animState = ANIM_STAY;

            health = _vo.health;
        }

        public function clickEventHandler(e:MouseEvent):void
        {
//            Controller.execute(PlayerShotCommand, {x:_x, y:_y});
        }

        override public function draw():void
        {
            var newAnim:String = ANIM_STAY;

            if (vo.move.path.length == 1) {
                //движение уже закончино
                pos = vo.move.getPointByIndex(-1);
            } else if (vo.move.path.length > 1) {
                if (vo.move.isEnded()) {
                    pos = vo.move.getPointByIndex(-1);
                } else if (vo.move.isStarted()) {
                    var curTimePosPerc:Number = vo.move.getCurTimePosPerc();
                    var cooFrom:Point = Field.convertPosToCoo(vo.move.getPosFrom());
                    var cooTo:Point = Field.convertPosToCoo(vo.move.getPosTo());

                    var newX:Number = cooFrom.x + (cooTo.x - cooFrom.x) * curTimePosPerc;
                    var newY:Number = cooFrom.y + (cooTo.y - cooFrom.y) * curTimePosPerc;

                    coo = new Point(newX, newY);

                    newAnim = ANIM_WALK;
                } else {
                    //ещё не начали движение
                }
            }

            if (newAnim == ANIM_STAY) {
                if (vo.shot) {
                    if (vo.shot.isNow()) {
                        newAnim = ANIM_SHOT;
                    }
                }
            }

            if (newAnim == ANIM_STAY) {
                if (vo.bulletCreate) {
                    if (vo.bulletCreate.isNow()) {
                        newAnim = ANIM_CREATE_BULLET;
                    }
                }
            }

            if (newAnim == ANIM_STAY) {
                if (vo.damage) {
                    if (vo.damage.isNow()) {
                        newAnim = ANIM_DAMAGE;
                    }
                }
            }

            animState = newAnim;
        }

        private function set animState(s:String):void
        {
            _animState = s;

            graphics.clear();

            if (this is PlayerMe) {
                graphics.lineStyle(3, 0x00FF00);
            } else {
                graphics.lineStyle(3, 0xFF0000);
            }

            if (_vo.dead) {
                graphics.beginFill(0x000000, 0.5);
            } else {
                switch (s) {
                    case ANIM_STAY:
                        graphics.beginFill(0xFFFFFF, 0.5);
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
                    case ANIM_DAMAGE:
                        graphics.beginFill(0xFF00FF, 0.5);
                        break;
                }
            }

            graphics.drawCircle(0, 0, 30);
            graphics.endFill();
        }

        ////////////////////////////////////////////////////////////////////////////////////////////////////////////////

        public function set move(moveVO:ActionMoveVO):void//TODO:rename func to Action*
        {
            _vo.move = moveVO;
        }

        public function set shot(shotVO:ActionShotVO):void//TODO:rename func to Action*
        {
            _vo.shot = shotVO;
        }

        public function set bulletCreate(bulletCreateVO:ActionBulletCreateVO):void//TODO:rename func to Action*
        {
            _vo.bulletCreate = bulletCreateVO;
        }

        public function set bulletQuantity(q:Number):void
        {
            _tf.text = 'bullets: '+q.toString()
        }

        public function set damage(dmg:ActionDamageVO):void//TODO:rename func to Action*
        {
            _vo.damage = dmg;
            health = _vo.health - dmg.damage;
        }

        public function set health(n:Number):void
        {
            _vo.health = n;
            _tfHealth.text = 'health: ' + n.toString();
            //TODO: health animation decreasing if needed
        }

        public function death():void
        {
            _vo.dead = true;
        }
        ////////////////////////////////////////////////////////////////////////////////////////////////////////////////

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

    }
}
