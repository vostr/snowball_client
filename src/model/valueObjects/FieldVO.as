/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 24.11.11
 * Time: 23:33
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {
    public class FieldVO extends VO {
        public var width:Number;
        public var height:Number;
        public var cells:Array;

        public function FieldVO(data:Object)
        {
            validateValues(['width', 'height', 'cells']);

            super('FieldVO', data);
        }

    }
}
