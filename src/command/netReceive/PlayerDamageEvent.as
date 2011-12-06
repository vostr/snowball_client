/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:02
 * To change this template use File | Settings | File Templates.
 */
package command.netReceive {
import command.base.NetReceiveCommand;

    import model.valueObjects.ActionDamageVO;

    import view.Fight;

public class PlayerDamageEvent extends NetReceiveCommand{
    public function PlayerDamageEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        Fight.instance.playerDamage(new ActionDamageVO(_data));
    }
}
}
