/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:13
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {
    import flash.geom.Point;

    public class ShotVO extends ActionVO {
        public var startPoint:Point;
        public var startEnd:Point;

        public function ShotVO(data:Object)
        {
            validateValues(['startPoint', 'endPoint']);

            super('MoveVO', data);
        }

        public function getCurrentPos():Point
        {
            var res:Point;
            return res;
        }

    }
}
