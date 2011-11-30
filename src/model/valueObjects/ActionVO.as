/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 29.11.11
 * Time: 23:35
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {
    public class ActionVO extends VO {
        public var id:String;
        public var startTime:Number;
        public var endTime:Number;

        public function ActionVO(voClassName:String, data:Object)
        {
            super(voClassName, data);
        }

        override protected function validateValues(a:Array):void
        {
            a.push('id');
            a.push('startTime');
            a.push('endTime');
            super.validateValues(a);
        }
    }
}
