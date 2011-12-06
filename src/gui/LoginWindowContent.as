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

    import flash.events.MouseEvent;

    import net.opengames.client.gui.skin.custom.BrightButton;
    import net.opengames.client.gui.text.custom.InputTF;
    import net.opengames.client.gui.window.base.BaseWindowContent;

    public class LoginWindowContent extends BaseWindowContent {
        var hostTF:InputTF;
        var loginBtn:BrightButton;

        public function LoginWindowContent(defIp:String)
        {
            hostTF = new InputTF(defIp);
            addChild(hostTF);

            //сделать чтоы host сохранялся и загружался из шаредобджекта

            loginBtn = new BrightButton('Login');
            loginBtn.width = 50;
            loginBtn.draw();
            addChild(loginBtn);

            loginBtn.addEventListener(MouseEvent.CLICK, loginHandler)
        }

        private function loginHandler(e:MouseEvent):void
        {
            Controller.execute(FightStartConnectCommand, hostTF.text);
            window.close();
        }

        override public function draw():void
        {
            super.draw();

            hostTF.width = width - 50;
            hostTF.draw();
            hostTF.center_x = this.center_x;
            hostTF.center_y = this.center_y - 30;

            loginBtn.center_x = this.center_x;
            loginBtn.center_y = this.center_y + 30;
        }
    }
}
