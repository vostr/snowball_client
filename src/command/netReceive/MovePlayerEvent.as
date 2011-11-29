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

import view.DisplayManager;

public class MovePlayerEvent extends NetReceiveCommand{
    public function MovePlayerEvent(data:Object) {
        super(data);
    }

    override public function execute():void {
        //TODO: при получении хода игроком нужно хранить ход в игроке, чтобы присылать его каждый раз вновь зашедшим игрокам
        DisplayManager.movePlayer(new MoveVO(_data));
    }
}
}
