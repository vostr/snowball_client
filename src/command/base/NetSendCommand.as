/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 20.11.11
 * Time: 22:43
 * To change this template use File | Settings | File Templates.
 */
package command.base {
import com.adobe.serialization.json.JSON;

import command.base.BaseCommand;

import net.SocketCommandConnector;

public class NetSendCommand extends BaseCommand {
    private var _cmd:String;

    function NetSendCommand(cmd:String, data:Object) {
        _cmd = cmd;
        super(data);
    }

    override public function execute():void {
        trace('net send', _cmd, JSON.encode(_data));
        SocketCommandConnector.send(_cmd, _data);
    }
}
}
