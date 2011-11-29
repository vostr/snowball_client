package view.grid {

    import flash.geom.Point;

    import net.opengames.client.gui.base.BaseSprite;

    import view.Player;

    import model.valueObjects.FieldVO;

    public class Field extends BaseSprite {
        private var cells:Array = [];
        private var cellsXY:Array = [];
//    private var _vo:FieldVO;

        public function Field(fieldVO:FieldVO)
        {
//        _vo = fieldVO;

            var cell:FieldCell;
            var move:Boolean = false;

            for (var i:Number = 0; i < fieldVO.height; i++) {
                cellsXY[i] = [];
                for (var j:Number = 0; j < fieldVO.width; j++) {
                    cell = new FieldCell((i + 1) * (j + 1) - 1, j, i, fieldVO.cells[j][i]);
                    cell.coo = convertPosToCoo(new Point(j, i));
                    cellsXY[i][j] = cell;

                    cells.push(cell);
                    addChild(cell);
                }

                move = !move;
            }
        }

        public function setStartCooToPlayer(player:Player):void
        {
            player.coo = convertPosToCoo(player.vo.pos);
        }

        static public function setPosToPlayer(player:Player, pos:Point):void
        {
            player.coo = convertPosToCoo(pos);
        }

        static public function convertPosToCoo(p:Point):Point
        {
            return new Point(
                    55 + p.x * 75,
                    50 + p.y * 90 + Math.floor(p.x % 2) * 45
            );
        }

    }

}