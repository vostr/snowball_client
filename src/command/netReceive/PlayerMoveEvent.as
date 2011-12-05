/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:02
 * To change this template use File | Settings | File Templates.
 */
package command.netReceive {
import command.base.NetReceiveCommand;

import model.valueObjects.ActionMoveVO;

import view.DisplayManager;

public class PlayerMoveEvent extends NetReceiveCommand{
    public function PlayerMoveEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        DisplayManager.playerMove(new ActionMoveVO(_data));
    }
}
}
