/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 06.12.11
 * Time: 1:30
 * To change this template use File | Settings | File Templates.
 */
package command.game {
    import command.base.BaseCommand;

    import net.SocketConnector;

    import view.Fight;

    public class FightStartConnectCommand extends BaseCommand {
        public function FightStartConnectCommand(data:Object)
        {
            super(data);
        }

        override public function execute():void
        {
            new SocketConnector(_data.toString());
        }
    }
}
