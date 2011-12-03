/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 03.12.11
 * Time: 21:30
 * To change this template use File | Settings | File Templates.
 */
package debug {
    import flash.utils.getTimer;

    public class Debug {
        static private var _prevTime:Number = getTimer();

        public function Debug()
        {
        }

        static public function traceString(s:String):void
        {
            trace(s);
        }

        static public function traceTime(s:String):void
        {
            var newTime:Number = getTimer();
            trace(Number(newTime - _prevTime), s);
            _prevTime = newTime;
        }
    }
}
