/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 29.11.11
 * Time: 23:35
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {
    public class BulletQuantityVO extends VO {
        public var id:String;
        public var quantity:Number;

        public function BulletQuantityVO(data:Object)
        {
            super('BulletQuantityVO', data);
        }
    }
}
