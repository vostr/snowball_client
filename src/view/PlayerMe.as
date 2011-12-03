/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:23
 * To change this template use File | Settings | File Templates.
 */
package view {

    import flash.geom.Point;

    import model.valueObjects.MoveVO;

import model.valueObjects.PlayerVO;

public class PlayerMe extends Player {
    private var _vo:PlayerVO;
    private var _moveVO:MoveVO;

    public function PlayerMe(vo:PlayerVO) {
        super(vo);
    }

    override public function drawColor():void
    {
        graphics.clear();
        graphics.lineStyle(1, 0xFF0000);
        graphics.beginFill(0x00FF00, 0.5);
        graphics.drawCircle(0, 0, 30);
        graphics.endFill();
    }

}
}
