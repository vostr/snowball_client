/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 20:49
 * To change this template use File | Settings | File Templates.
 */
package command.netSend {
import command.base.NetSendCommand;

    import net.SocketConnector;

    public class PlayerCreateBulletCommand extends NetSendCommand {

    public function PlayerCreateBulletCommand(data:Object) {
        super(SocketConnector.CMD_SEND_PLAYER_CREATE_BULLET, {});
    }

}
}
