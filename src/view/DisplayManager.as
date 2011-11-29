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

    import model.valueObjects.MoveVO;

    import view.grid.Field;

    import model.valueObjects.FieldVO;

    import model.valueObjects.PlayerVO;

    public class DisplayManager {
        static private var _root:Sprite;
        static private var _players:Object;
        static private var _field:Field;

        static public function init(sprite:Sprite):void
        {
            _root = sprite;
            _root.addEventListener(Event.ENTER_FRAME, enterFrame);

            _players = {};
        }

        static private function enterFrame(e:Event):void
        {
            for each (var player:Player in _players) {
                player.drawPosition();
            }
        }

        static public function buildField(vo:FieldVO):void
        {
            _field = new Field(vo);
            _root.addChild(_field);
        }

        static public function createUserPlayer(vo:PlayerVO):void
        {
            var player:UserPlayer = new UserPlayer(vo);
            _players[vo.id] = player;
            _root.addChild(player);
            _field.setStartCooToPlayer(player);
        }

        static public function createPlayer(vo:PlayerVO):void
        {
            var player:Player = new Player(vo);
            _players[vo.id] = player;
            _root.addChild(player);
            _field.setStartCooToPlayer(player);
        }

//    static private function createPlayerByClass(vo:PlayerVO, playerClass:Class):void
//    {
//        var player:Player = new playerClass(vo);
//        _players[vo.id] = player;
//        _root.addChild(player);
//        _field.setStartCooToPlayer(player);
//    }

        static public function deletePlayer(id:String):void
        {
            _root.removeChild(getPlayer(id));
            getPlayer(id).destroy();
            _players[id] = null;
        }

        static public function movePlayer(moveVO:MoveVO):void
        {
            if (moveVO.path.length > 0) {
                getPlayer(moveVO.id).move = moveVO;
            } else {
                trace('path length is null!');
            }
        }

        static public function getPlayer(id:String):Player
        {
            return _players[id] as Player;
        }
    }
}
