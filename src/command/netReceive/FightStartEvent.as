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

import model.valueObjects.FightVO;

    import view.Fight;

    public class FightStartEvent extends NetReceiveCommand{
    public function FightStartEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        new Fight();
        GameModel.fight = new FightVO(_data);
    }
}
}
