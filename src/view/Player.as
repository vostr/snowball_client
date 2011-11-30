/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:23
 * To change this template use File | Settings | File Templates.
 */
package view {
    import flash.geom.Point;
    import flash.text.TextField;

    import model.GameModel;

    import model.valueObjects.MoveVO;

    import model.valueObjects.PlayerVO;

    import net.opengames.client.gui.base.BaseSprite;

    import view.grid.Field;

    public class Player extends BaseSprite {
        private var _vo:PlayerVO;
//    private var _moveVO:MoveVO;

        public function Player(vo:PlayerVO)
        {
            _vo = vo;
            var tf:TextField = new TextField();
            tf.width = 30;
            tf.height = 20;
            tf.text = vo.lastPathPos.x + ', ' + vo.lastPathPos.y;
            addChild(tf);
            drawColor();
            coo = Field.convertPosToCoo(vo.lastPathPos);
        }

        public function drawColor():void
        {
            graphics.lineStyle(1, 0x00FF00);
            graphics.beginFill(0xFF0000, 0.5);
            graphics.drawCircle(0, 0, 30);
            graphics.endFill();
        }

        public function drawPosition():void
        {
            if (vo.move.path.length == 1) {
                Field.setPosToPlayer(this, vo.move.path[vo.move.path.length - 1] as Point);
            } else if (vo.move.path.length > 1) {
                if (GameModel.fight.serverTime > vo.move.endTime) {
                    Field.setPosToPlayer(this, vo.move.path[vo.move.path.length - 1] as Point);
                } else if (GameModel.fight.serverTime < vo.move.startTime) {
                } else {
                    var movesFullTime:Number = vo.move.endTime - vo.move.startTime;
                    var movesCurrentTime:Number = GameModel.fight.serverTime - vo.move.startTime;
                    var movesLength:Number = vo.move.path.length - 1;
                    var oneMoveFullTime:Number = movesFullTime / movesLength;

                    var pointFrom:Point = vo.move.path[Math.floor(movesCurrentTime / oneMoveFullTime)] as Point;
                    var pointToIndex:Number = Math.min(Math.floor(movesCurrentTime / oneMoveFullTime) + 1, vo.move.path.length - 1);
                    var pointTo:Point = vo.move.path[pointToIndex] as Point;
                    var curTimePosPerc:Number = (movesCurrentTime % oneMoveFullTime) / oneMoveFullTime;

                    pointFrom = Field.convertPosToCoo(pointFrom);
                    pointTo = Field.convertPosToCoo(pointTo);

                    var newX:Number = pointFrom.x + (pointTo.x - pointFrom.x) * curTimePosPerc;
                    var newY:Number = pointFrom.y + (pointTo.y - pointFrom.y) * curTimePosPerc;

                    coo = new Point(newX, newY);
                }
            }

        }

        public function set move(moveVO:MoveVO):void
        {
            _vo.move = moveVO;
        }

        public function get vo():PlayerVO
        {
            return _vo;
        }

        public function set coo(p:Point):void
        {
            x = p.x;
            y = p.y;
        }

        public function get coo():Point
        {
            return new Point(x, y);
        }

        public function destroy():void
        {
            _vo = null;
        }
    }
}
