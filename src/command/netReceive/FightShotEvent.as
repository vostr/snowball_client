/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:02
 * To change this template use File | Settings | File Templates.
 */
package command.netReceive {
import command.base.NetReceiveCommand;

    import model.valueObjects.FightShotVO;

    import view.DisplayManager;

public class FightShotEvent extends NetReceiveCommand{
    public function FightShotEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        DisplayManager.fightShot(new FightShotVO(_data));
    }
}
}
