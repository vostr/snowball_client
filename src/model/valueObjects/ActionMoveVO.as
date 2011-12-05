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

    public class ActionMoveVO extends ActionVO {
        public var path:Array;

        private var _transitionLengthTime:Number;

        public function ActionMoveVO(data:Object)
        {
            validateValues(['path']);

            super('ActionMoveVO', data);

            for (var i:Number = 0; i < path.length; i++) {
                path[i] = new Point(path[i].x, path[i].y);
            }

            _transitionLengthTime = lengthTime / (path.length - 1);
        }

        public function get transitionLengthTime():Number
        {
            return _transitionLengthTime;
        }

        public function getPointByIndex(index:Number):Point
        {
            if (index == -1) {
                return path[path.length - 1];
            }
            return path[index];
        }

        public function getCurTimePosPerc():Number
        {
            return (timePastFromStart % transitionLengthTime) / transitionLengthTime;
        }

        public function getPosFrom():Point
        {
            return getPointByIndex(Math.floor(timePastFromStart / transitionLengthTime));
        }

        public function getPosTo():Point
        {
            var pointToIndex:Number = Math.min(Math.floor(timePastFromStart / transitionLengthTime) + 1, path.length - 1);
            return getPointByIndex(pointToIndex);
        }

    }
}
