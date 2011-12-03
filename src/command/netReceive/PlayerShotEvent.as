/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:02
 * To change this template use File | Settings | File Templates.
 */
package command.netReceive {
import command.base.NetReceiveCommand;

    import model.valueObjects.ActionShotVO;
    import model.valueObjects.BulletQuantityVO;

    import view.DisplayManager;

public class PlayerShotEvent extends NetReceiveCommand{
    public function PlayerShotEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        //TODO:переделать на модель?
        //(GameModel.fight.playerGet(playerId) as PlayerVO)
        DisplayManager.playerShot(new ActionShotVO(_data['action']));
        DisplayManager.playerBulletQuantity(new BulletQuantityVO(_data['quantity']));
    }
}
}
