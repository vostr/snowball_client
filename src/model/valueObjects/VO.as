/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 24.11.11
 * Time: 23:31
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {
    import com.adobe.serialization.json.JSON;

    import flash.geom.Point;

    import model.GameModel;

    public class VO {
        private var _voClassName:String;
        private var _data:Object;

        public function VO(voClassName:String, data:Object)
        {
            _voClassName = voClassName;
            _data = data;
//            trace(voClassName);
            if (data) {
                deserialize(data);
            }
        }

        private function deserialize(data:Object):void
        {
            for (var s:String in data) {
                if (this.hasOwnProperty(s)) {
//                    trace('   ', s, '=', JSON.encode(data[s]));
//                    TODO: пройтись по VO-шкам и улучшить сериализацию всех объектов
//                    TODO: сделать автоматическую или тут всё прописывать?
//                    trace(this[s]);
//                    trace(this[s] is Point);
                    if (s == 'startPoint' || s == 'endPoint') {
                        this[s] = new Point(data[s].x, data[s].y);
                    } else {
                        this[s] = data[s];
                    }
                } else {
                    trace(_voClassName + ': unknown value', s, ' = ', JSON.encode(data[s]));
                }
            }
        }

        public function toString():String
        {
            return _voClassName + ' ' + JSON.encode(_data);
        }

        public function destroy():void
        {

        }

        protected function validateValues(a:Array):void
        {
            if (!GameModel.debug) {
                return;
            }
            for (var i:Number = 0; i < a.length; i++) {
                if (a[i] == null) {
                    trace(_voClassName, ':', a[i], 'is null');
                }
            }
        }
    }
}
