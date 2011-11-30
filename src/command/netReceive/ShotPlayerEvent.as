/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:02
 * To change this template use File | Settings | File Templates.
 */
package command.netReceive {
import command.base.NetReceiveCommand;

import model.valueObjects.MoveVO;
    import model.valueObjects.ShotVO;

    import view.DisplayManager;

public class ShotPlayerEvent extends NetReceiveCommand{
    public function ShotPlayerEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        DisplayManager.shotPlayer(new ShotVO(_data));
    }
}
}
