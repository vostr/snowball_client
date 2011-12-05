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
    public var move:ActionMoveVO;//TODO: rename Action*
    public var shot:ActionShotVO;//TODO: rename Action*
    public var bulletCreate:ActionBulletCreateVO;//TODO: rename Action*
    public var bulletQuantity:Number;
    public var damage:ActionDamageVO;//TODO: rename Action*
    public var dead:Boolean;
    public var health:Number;

    public function PlayerVO(data:Object)
    {
        super('PlayerVO', null);
        id = data.id;
        name = data.name;
        if (data.move) {
            move = new ActionMoveVO(data.move);
        } else {
            trace('пустой ход');
        }
        if (data.bulletCreate) {
            bulletCreate = new ActionBulletCreateVO(data.bulletCreate);
        }
        if (data.bulletQuantity) {
            bulletQuantity = data.bulletQuantity;
        } else {
            bulletQuantity = 0;
        }

        dead = data.dead;
        health = data.health;
        if (data.damage) {
            damage = new ActionDamageVO(data.damage);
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
