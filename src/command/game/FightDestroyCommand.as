/**
 * Created by IntelliJ IDEA.
 * User: vostr
 * Date: 06.12.11
 * Time: 13:42
 * To change this template use File | Settings | File Templates.
 */
package command.game {
    import command.base.BaseCommand;

    import net.SocketConnector;

    import view.Fight;

    public class FightDestroyCommand extends BaseCommand {
        public function FightDestroyCommand()
        {
            super({});
        }

        override public function execute():void
        {
            SocketConnector.instance.destroy();
            Fight.instance.destroy();
            //открыть главное меню или что там при возврате в игру...
        }
    }
}
