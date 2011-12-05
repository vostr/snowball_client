/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 06.12.11
 * Time: 1:20
 * To change this template use File | Settings | File Templates.
 */
package gui {
    import net.opengames.client.gui.window.custom.DialogWindowSettings;

    public class LoginWindowSettings extends DialogWindowSettings {
        public function LoginWindowSettings()
        {
            super('login window');
            closable = false;
            minWidth = 260;
            minHeight = 160;
        }
    }
}
