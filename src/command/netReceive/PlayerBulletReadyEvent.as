/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:02
 * To change this template use File | Settings | File Templates.
 */
package command.netReceive {
import command.base.NetReceiveCommand;

import model.GameModel;
    import model.valueObjects.ActionBulletCreateVO;
    import model.valueObjects.BulletQuantityVO;

    import model.valueObjects.PlayerVO;

    import view.DisplayManager;

    public class PlayerBulletReadyEvent extends NetReceiveCommand{
    public function PlayerBulletReadyEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        DisplayManager.playerBulletQuantity(new BulletQuantityVO(_data));
    }
}
}
