/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 20:49
 * To change this template use File | Settings | File Templates.
 */
package command.netSend {
import command.base.NetSendCommand;

    import net.ConnectionManager;

    public class PlayerShotCommand extends NetSendCommand {

    public function PlayerShotCommand(data:Object) {
        super(ConnectionManager.CMD_SEND_PLAYER_SHOT, data);
    }

}
}
