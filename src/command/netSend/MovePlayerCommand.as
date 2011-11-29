/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 20:49
 * To change this template use File | Settings | File Templates.
 */
package command.netSend {
import command.base.NetSendCommand;

public class MovePlayerCommand extends NetSendCommand {

    public function MovePlayerCommand(data:Object) {
        super('movePlayer',data);
    }

}
}
