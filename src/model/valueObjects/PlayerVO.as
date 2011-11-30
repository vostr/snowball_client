/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 24.11.11
 * Time: 23:36
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {
    import flash.geom.Point;

    public class PlayerVO extends VO {
        public var id:String;
        public var name:String;
        public var move:MoveVO;

        public function PlayerVO(data:Object)
        {
            validateValues(['id', 'name', 'move']);

            super('PlayerVO', null);
            id = data.id;
            name = data.name;
            if (data.move) {
                move = new MoveVO(data.move);
            } else {
                trace('пустой ход');
            }
        }

        public function get lastPathPos():Point
        {
            var p:Object = move.path[move.path.length - 1];
            return new Point(p.x, p.y);
        }

//    public function set pos(p:Point):void
//    {
//        x = p.x;
//        y = p.y;
//    }

    }
}
