/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 29.11.11
 * Time: 23:35
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {
    import model.GameModel;

    public class ActionVO extends VO {
        public var id:String;
        public var startTime:Number;
        public var endTime:Number;

        private var _lengthTime:Number;

        public function ActionVO(voClassName:String, data:Object)
        {
            super(voClassName, data);

            _lengthTime = endTime - startTime;
        }

        override protected function validateValues(a:Array):void
        {
            a.push('id');
            a.push('startTime');
            a.push('endTime');
            super.validateValues(a);
        }

        public function get timePastFromStart():Number
        {
            return GameModel.fight.serverTime - startTime;
        }

        public function get lengthTime():Number
        {
            return _lengthTime;
        }

        public function isNow():Boolean
        {
            return (startTime < GameModel.fight.serverTime && GameModel.fight.serverTime < endTime);
        }

        public function isStarted():Boolean
        {
            return (startTime < GameModel.fight.serverTime);
        }

        public function isEnded():Boolean
        {
            return (endTime < GameModel.fight.serverTime);
        }
    }
}
