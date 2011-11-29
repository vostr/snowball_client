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

import model.valueObjects.PlayerVO;

public class AddPlayerEvent extends NetReceiveCommand{
    public function AddPlayerEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        var vo:PlayerVO = new PlayerVO(_data);
        GameModel.fight.addPlayer(vo);
    }
}
}
