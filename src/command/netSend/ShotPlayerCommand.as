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

    public class ShotPlayerCommand extends NetSendCommand {

    public function ShotPlayerCommand(data:Object) {
        super(ConnectionManager.CMD_SEND_SHOT_PLAYER, data);
    }

}
}
