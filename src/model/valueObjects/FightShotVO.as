/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:13
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {
    import flash.geom.Point;

    import model.GameModel;

    public class FightShotVO extends ActionVO {
        public var startPoint:Point;
        public var endPoint:Point;
        public var playerId:String;

        public function FightShotVO(data:Object)
        {
            super('FightShotVO', data);
        }

    }
}
