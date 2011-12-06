/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 20:04
 * To change this template use File | Settings | File Templates.
 */
package view {

    import flash.display.Sprite;
    import flash.events.Event;

    import model.valueObjects.ActionBulletCreateVO;
    import model.valueObjects.ActionDamageVO;

    import model.valueObjects.ActionShotVO;
    import model.valueObjects.BulletQuantityVO;

    import model.valueObjects.ActionMoveVO;
    import model.valueObjects.FightShotVO;

    import net.opengames.client.gui.base.BaseSprite;

    import view.grid.Field;

    import model.valueObjects.FieldVO;

    import model.valueObjects.PlayerVO;

    public class Fight extends BaseSprite{
        static private var _root:Sprite;
        static private var _instance:Fight;

        private var _players:Object;//Player
        private var _field:Field;
        private var _shots:Array;
        private var _shotsToRemove:Array;
        private var _me:PlayerMe;

        private var fieldContainer:Sprite;
        private var fieldMask:BaseSprite;

        static public function init(sprite:Sprite):void
        {
            _root = sprite;
        }

        static public function get instance():Fight
        {
            return _instance;
        }

        public function Fight():void
        {
            if (_instance) {
                trace('Instance is created already');
            }
            _instance = this;
            _root.addChild(this);
            _root.addEventListener(Event.ENTER_FRAME, enterFrame);
            _players = {};
            _shots = [];
            _shotsToRemove = [];

            addChild(fieldContainer = new Sprite());
            addChild(fieldMask = new BaseSprite());
            fieldMask.drawOutLine();
            fieldContainer.mask = fieldMask;
        }

        public function destroy():void
        {
            _instance = null;
            _root.removeChild(this);
            _root.removeEventListener(Event.ENTER_FRAME, enterFrame);

            //TODO: destroy bullets
            //TODO: destroy players
            //TODO: destroy field
        }

        private function enterFrame(e:Event):void
        {
            for each (var player:Player in _players) {
                if (player) {
                    player.draw();
                } else {
                    trace('player is null');
                }
            }

            for (var i:Number = 0; i < _shots.length; i++) {
                var shot:SnowBall = _shots[i];
                if (shot) {
                    if (shot.isStarted()) {
                        if (!shot.visible) {
                            shot.visible = true;
                        }

                        if (shot.isFinished()) {
                            _shotsToRemove.push(i)
                        } else {
                            shot.draw();
                        }
                    }
                } else {
                    trace('shot is null');
                }
            }

             for (var i:Number = _shotsToRemove.length-1; i >= 0; i--) {
                var shot:SnowBall = _shots[_shotsToRemove[i]];
                fieldContainer.removeChild(shot);
                shot.destroy();
                _shots.splice(_shotsToRemove[i], 1);
            }
            _shotsToRemove = [];

            // screen slide
            var side:uint = 5;
            fieldMask.x = fieldMask.y = side;
            fieldMask.width = stage.stageWidth - side*2;
            fieldMask.height = stage.stageHeight - side*2;
            fieldMask.draw();

            if (fieldContainer.width < fieldMask.width) {
                fieldContainer.x = fieldMask.x + (fieldMask.width - fieldContainer.width) / 2;
            } else {
                fieldContainer.x = fieldMask.x + fieldMask.width/2 - _me.x;
                if (fieldContainer.x > fieldMask.x) {
                    fieldContainer.x = fieldMask.x;
                } else if (fieldContainer.x + fieldContainer.width < fieldMask.x + fieldMask.width) {
                    fieldContainer.x = fieldMask.x + fieldMask.width - fieldContainer.width;
                }
            }
            if (fieldContainer.height < fieldMask.height) {
                fieldContainer.y = fieldMask.y + (fieldMask.height - fieldContainer.height) / 2;
            } else {
                fieldContainer.y = fieldMask.y + fieldMask.height/2 - _me.y;
                if (fieldContainer.y > fieldMask.y) {
                    fieldContainer.y = fieldMask.y;
                } else if (fieldContainer.y + fieldContainer.height < fieldMask.y + fieldMask.height) {
                    fieldContainer.y = fieldMask.y + fieldMask.height - fieldContainer.height;
                }
            }
        }

        public function fieldBuild(vo:FieldVO):void
        {
            _field = new Field(vo);
            fieldContainer.addChild(_field);
        }

        public function playerMeCreate(vo:PlayerVO):void
        {
            _me = new PlayerMe(vo);
            _players[vo.id] = _me;
            fieldContainer.addChild(_me);
        }

        public function playerCreate(vo:PlayerVO):void
        {
            var player:Player = new Player(vo);
            _players[vo.id] = player;
            fieldContainer.addChild(player);
        }

        public function playerGet(id:String):Player
        {
            return _players[id] as Player;
        }

        public function playerDelete(id:String):void
        {
            fieldContainer.removeChild(playerGet(id));
            playerGet(id).destroy();
            _players[id] = null;
            delete _players[id];
        }

        public function playerMove(moveVO:ActionMoveVO):void
        {
            if (moveVO.path.length > 0) {
                playerGet(moveVO.id).move = moveVO;
            } else {
                trace('path length is null!');
            }
        }

        public function playerShot(shotVO:ActionShotVO):void
        {
            playerGet(shotVO.id).shot = shotVO;
        }

        public function fightShot(shotVO:FightShotVO):void
        {
            //переделать создание на событе по времени, если создание происходит в будущем
            //если создавать надо уже сейчас - сразу создаём
            //при этом снежок сразу же создаётся видимым
            //нене... создание сразу же, но активируется и делается visible по событию само внутри снежка
            //и в draw если enabled, то вся хуйня, а enabled включается по таймеру или сразу же
            var shot:SnowBall = new SnowBall(shotVO);
            _shots.push(shot);
            fieldContainer.addChild(shot);
        }

        public function playerBulletCreate(actionBulletCreateVO:ActionBulletCreateVO):void
        {
            playerGet(actionBulletCreateVO.id).bulletCreate = actionBulletCreateVO;
        }

        public function playerBulletQuantity(bulletQuantityVO:BulletQuantityVO):void
        {
            playerGet(bulletQuantityVO.id).bulletQuantity = bulletQuantityVO.quantity;
        }

        public function playerDamage(dmg:ActionDamageVO):void
        {
            playerGet(dmg.id).damage = dmg;
        }

        public function playerDeath(id:String):void
        {
            playerGet(id).death();
        }

    }
}
