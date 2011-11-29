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

public class InitEvent extends NetReceiveCommand{
    public function InitEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        GameModel.fight = new FightVO(_data);
    }
}
}
