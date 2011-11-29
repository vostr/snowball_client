/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 20.11.11
 * Time: 22:42
 * To change this template use File | Settings | File Templates.
 */
package command.base {
public class BaseCommand {
    protected var _data:Object;

    public function BaseCommand(data:Object) {
        _data = data;
    }

    public function execute():void
    {

    }
}
}
