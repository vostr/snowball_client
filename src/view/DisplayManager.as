/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 20:04
 * To change this template use File | Settings | File Templates.
 */
package view {

    import debug.Debug;

    import flash.display.Sprite;
    import flash.events.Event;

    import model.valueObjects.ActionBulletCreateVO;
    import model.valueObjects.ActionDamageVO;

    import model.valueObjects.ActionShotVO;
    import model.valueObjects.BulletQuantityVO;

    import model.valueObjects.ActionMoveVO;
    import model.valueObjects.FightShotVO;

    import view.grid.Field;

    import model.valueObjects.FieldVO;

    import model.valueObjects.PlayerVO;

    public class DisplayManager {
        static private var _root:Sprite;
        static private var _players:Object;
        static private var _field:Field;
        static private var _shots:Array;
        static private var _shotsToRemove:Array;

        //TODO: rename to Fight, make not static
        static public function init(sprite:Sprite):void
        {
            _root = sprite;
            _root.addEventListener(Event.ENTER_FRAME, enterFrame);
//            _root.addEventListener(KeyboardEvent.KEY_DOWN, enterFrame);

            _players = {};
            _shots = [];
            _shotsToRemove = [];
        }

        static private function enterFrame(e:Event):void
        {
//            Debug.traceTime('efStart');

            for each (var player:Player in _players) {
                if (player) {
                    player.draw();
                } else {
                    trace('player is null');
                }
            }

//            Debug.traceTime('1');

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

//            Debug.traceTime('2');

            //TODO: перенести удаление снежка на событие, коотрое будет диспатчится из снежка, на которое надо подписываться
            for (var i:Number = _shotsToRemove.length-1; i >= 0; i--) {
                var shot:SnowBall = _shots[_shotsToRemove[i]];
                _root.removeChild(shot);
                shot.destroy();
                _shots.splice(_shotsToRemove[i], 1);
            }
            _shotsToRemove = [];

//            Debug.traceTime('efEnd');
        }

        static public function fieldBuild(vo:FieldVO):void
        {
            _field = new Field(vo);
            _root.addChild(_field);
        }

        static public function playerMeCreate(vo:PlayerVO):void
        {
            var player:PlayerMe = new PlayerMe(vo);
            _players[vo.id] = player;
            _root.addChild(player);
        }

        static public function playerCreate(vo:PlayerVO):void
        {
            var player:Player = new Player(vo);
            _players[vo.id] = player;
            _root.addChild(player);
        }

        static public function playerGet(id:String):Player
        {
            return _players[id] as Player;
        }

        static public function playerDelete(id:String):void
        {
            _root.removeChild(playerGet(id));
            playerGet(id).destroy();
            _players[id] = null;
            delete _players[id];
        }

        static public function playerMove(moveVO:ActionMoveVO):void
        {
            if (moveVO.path.length > 0) {
                playerGet(moveVO.id).move = moveVO;
            } else {
                trace('path length is null!');
            }
        }

        static public function playerShot(shotVO:ActionShotVO):void
        {
            playerGet(shotVO.id).shot = shotVO;
        }

        static public function fightShot(shotVO:FightShotVO):void
        {
            //TODO:переделать создание на событе по времени, если создание происходит в будущем
            //если создавать надо уже сейчас - сраз создаём
            //при этом снежок сразу же создаётся видимым
            //нене... создание сразу же, но активируется и делается visible по событию само внутри снежка
            //и в draw если enabled, то вся хуйня, а enabled включается по таймеру или сразу же
            var shot:SnowBall = new SnowBall(shotVO);
            _shots.push(shot);
            _root.addChild(shot);
        }

        static public function playerBulletCreate(actionBulletCreateVO:ActionBulletCreateVO):void
        {
            playerGet(actionBulletCreateVO.id).bulletCreate = actionBulletCreateVO;
        }

        static public function playerBulletQuantity(bulletQuantityVO:BulletQuantityVO):void
        {
            playerGet(bulletQuantityVO.id).bulletQuantity = bulletQuantityVO.quantity;
        }

        static public function playerDamage(dmg:ActionDamageVO):void
        {
            playerGet(dmg.id).damage = dmg;
        }

        static public function playerDeath(id:String):void
        {
            playerGet(id).death();
        }

    }
}
