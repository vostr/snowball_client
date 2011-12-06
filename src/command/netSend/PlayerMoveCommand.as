/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 20:49
 * To change this template use File | Settings | File Templates.
 */
package command.netSend {
import command.base.NetSendCommand;

    import net.SocketCommandConnector;

    public class PlayerMoveCommand extends NetSendCommand {

    public function PlayerMoveCommand(data:Object) {
        super(SocketCommandConnector.CMD_SEND_PLAYER_MOVE, data);
    }

}
}
