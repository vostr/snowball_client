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

    public class ActionDamageVO extends ActionVO {
        public var damage:Number;

        public function ActionDamageVO(data:Object)
        {
            super('ActionDamageVO', data);
        }

    }
}
