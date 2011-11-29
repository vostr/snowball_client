/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 24.11.11
 * Time: 23:36
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {
import avmplus.parameterXml;

import flash.geom.Point;

public class PlayerVO extends VO {
    public var id:String;
//    public var x:Number;
//    public var y:Number;
    public var name:String;
    public var move:MoveVO;

    public function PlayerVO(data:Object)
    {
        super('PlayerVO', null);
        id = data.id;
        name = data.name;
        if (data.move) {
            move = new MoveVO(data.move);
        } else {
            trace('HUI PIZDA пустой ход!');
        }
    }

    public function get pos():Point
    {
        //TODO: исходя из таймингов
//        return new Point(x, y);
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
