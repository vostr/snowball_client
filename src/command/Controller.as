/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 20:41
 * To change this template use File | Settings | File Templates.
 */
package command {
import command.base.BaseCommand;

public class Controller {

    static public function execute(command:Class, data:Object):void {
        var cmd:BaseCommand = new command(data);
        cmd.execute();
    }
}
}
