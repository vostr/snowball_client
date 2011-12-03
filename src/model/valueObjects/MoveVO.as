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

    public class MoveVO extends ActionVO {
        public var path:Array;

        private var _transitionLengthTime:Number;

        public function MoveVO(data:Object)
        {
            validateValues(['path']);

            super('MoveVO', data);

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

/*
        public function getCurrentPos():Point
        {
            var res:Point;

            if (path.length > 0) {
                if (path.length == 1 || GameModel.fight.serverTime > endTime) {
                    res = path[path.length - 1] as Point;
                } else if (GameModel.fight.serverTime < startTime) {
                    trace('ERROR! точек 2 или больше, но движение ещё не началось!!!');
                } else {
                    var movesFullTime:Number = endTime - startTime;
                    var movesCurrentTime:Number = GameModel.fight.serverTime - startTime;
                    var movesLength:Number = path.length - 1;
                    var oneMoveFullTime:Number = movesFullTime / movesLength;

                    var pointFrom:Point = path[Math.floor(movesCurrentTime / oneMoveFullTime)] as Point;
                    var pointTo:Point = path[pointFrom + 1] as Point;
                    var curTimePosPerc:Number = (movesFullTime % oneMoveFullTime) / oneMoveFullTime;

                    var newX:Number = pointFrom.x + (pointTo.x - pointFrom.x) * curTimePosPerc;
                    var newY:Number = pointFrom.y + (pointTo.y - pointFrom.y) * curTimePosPerc;

                    res = new Point(newX, newY);
                }
            }

            return res;
        }
*/

    }
}
