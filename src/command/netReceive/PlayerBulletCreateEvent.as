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

    import model.valueObjects.PlayerVO;

    import view.Game;

    public class PlayerBulletCreateEvent extends NetReceiveCommand{
    public function PlayerBulletCreateEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        Game.instance.playerBulletCreate(new ActionBulletCreateVO(_data));
    }
}
}
