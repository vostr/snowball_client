/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 06.12.11
 * Time: 1:04
 * To change this template use File | Settings | File Templates.
 */
package gui {
    import command.Controller;
    import command.game.FightStartConnectCommand;

    import flash.events.KeyboardEvent;

    import flash.events.MouseEvent;
    import flash.ui.Keyboard;

    import net.opengames.client.gui.skin.custom.BrightButton;
    import net.opengames.client.gui.text.custom.InputTF;
    import net.opengames.client.gui.utils.LocalStore;
    import net.opengames.client.gui.window.base.BaseWindowContent;

    public class LoginWindowContent extends BaseWindowContent {
        var hostTF:InputTF;
        var loginBtn:BrightButton;
        var cloudBtn:BrightButton;
        var localDataBtn:BrightButton;

        public function LoginWindowContent()
        {
            hostTF = new InputTF();
            hostTF.addEventListener(KeyboardEvent.KEY_DOWN, hostTfKeyHandler);
            addChild(hostTF);

            LocalStore.instance.restorePropsWithDefaults(['text'], ['46.182.31.12:1234'], hostTF, 'loginHost');

            loginBtn = new BrightButton('Login');
            loginBtn.addEventListener(MouseEvent.CLICK, loginHandler)
            loginBtn.width = 60;
            loginBtn.draw();
            addChild(loginBtn);

            cloudBtn = new BrightButton('Cloud');
            cloudBtn.addEventListener(MouseEvent.CLICK, cloudHandler)
            cloudBtn.width = 60;
            cloudBtn.draw();
            addChild(cloudBtn);

            localDataBtn = new BrightButton('Local Data');
            localDataBtn.addEventListener(MouseEvent.CLICK, localDataHandler)
            localDataBtn.width = 70;
            localDataBtn.draw();
            addChild(localDataBtn);
        }

        private function loginHandler(e:MouseEvent):void
        {
            loginAndSave(hostTF.text);
        }

        private function cloudHandler(e:MouseEvent):void
        {
            login('46.182.31.12:1234');
        }

        private function localDataHandler(e:MouseEvent):void
        {
            login('');
        }

        private function hostTfKeyHandler(e:KeyboardEvent):void
        {
            if (e.keyCode == Keyboard.ENTER) {
                loginHandler(null);
            }
        }

        private function loginAndSave(s:String):void
        {
            LocalStore.instance.saveProps(['text'], hostTF, 'loginHost');
            login(s);
        }

        private function login(s:String):void
        {
            Controller.execute(FightStartConnectCommand, s);
            window.close();
        }

        override public function draw():void
        {
            super.draw();

            hostTF.width = width - 50;
            hostTF.draw();
            hostTF.center_x = this.center_x;
            hostTF.center_y = this.center_y - 30;

            loginBtn.center_y = cloudBtn.center_y = localDataBtn.center_y = this.center_y + 30;

            loginBtn.center_x = this.center_x - 80;
            cloudBtn.center_x = this.center_x;
            localDataBtn.center_x = this.center_x + 70;
        }
    }
}
