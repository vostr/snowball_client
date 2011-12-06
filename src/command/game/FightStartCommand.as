/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 06.12.11
 * Time: 1:30
 * To change this template use File | Settings | File Templates.
 */
package command.game {
    import command.base.BaseCommand;

    import net.SocketCommandConnector;

    public class FightStartCommand extends BaseCommand {
        public function FightStartCommand(data:Object)
        {
            super(data);
        }

        override public function execute():void
        {
            SocketCommandConnector.init(_data as String);
        }
    }
}
