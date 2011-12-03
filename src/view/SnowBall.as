/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 02.12.11
 * Time: 22:45
 * To change this template use File | Settings | File Templates.
 */
package view {
    import flash.geom.Point;

    import model.GameModel;

    import model.valueObjects.FightShotVO;

    import net.opengames.client.gui.base.BaseSprite;

    import view.grid.Field;

    public class SnowBall extends BaseSprite {
        private var _shotVO:FightShotVO;
        private var _startCoo:Point;
        private var _endCoo:Point;

        private var _moveFullTime:Number;
        private var _xDiff:Number;
        private var _yDiff:Number;

        public function SnowBall(shotVO:FightShotVO)
        {
            _shotVO = shotVO;

            _startCoo = Field.convertPosToCoo(shotVO.startPoint);
            _endCoo = Field.convertPosToCoo(shotVO.endPoint);

            graphics.lineStyle(1, 0x0);
            graphics.beginFill(0xFF0000, 1);
            graphics.drawCircle(0, 0, 10);
            graphics.endFill();

            visible = false;

            _moveFullTime = _shotVO.endTime - _shotVO.startTime;
            _xDiff = _endCoo.x - _startCoo.x;
            _yDiff = _endCoo.y - _startCoo.y;
        }

        public function isFinished():Boolean
        {
            return (GameModel.fight.serverTime > _shotVO.endTime)
        }

        public function isStarted():Boolean
        {
            return (GameModel.fight.serverTime > _shotVO.startTime)
        }

        override public function draw():void
        {
            var curTimePosPerc:Number = (_shotVO.timePastFromStart % _moveFullTime) / _moveFullTime;

            x = _startCoo.x + _xDiff * curTimePosPerc;
            y = _startCoo.y + _yDiff * curTimePosPerc;
        }

        public function destroy():void
        {
            _shotVO = null;
            _startCoo = null;
            _endCoo = null;
        }
    }
}
