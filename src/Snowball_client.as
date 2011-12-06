package {

    import flash.display.Sprite;
    import flash.display.StageAlign;
    import flash.display.StageScaleMode;
    import flash.events.Event;
    import flash.system.System;

    import gui.LoginWindowContent;
    import gui.LoginWindowSettings;

    import net.opengames.client.gui.factory.GUIFactory;
    import net.opengames.client.gui.utils.LocalStore;
    import net.opengames.client.gui.window.base.BaseWindow;
    import net.opengames.client.gui.window.base.BaseWindowSettings;

    import net.opengames.client.gui.window.core.LayerManager;
    import net.opengames.client.gui.window.core.WindowManager;
    import net.opengames.client.gui.window.custom.DefaultWindow;

    import view.Fight;

    import net.SocketConnector;

    public class Snowball_client extends Sprite {

        public function Snowball_client()
        {
            if (stage) {
                addedToStage(null);
            } else {
                addEventListener(Event.ADDED_TO_STAGE, addedToStage);
            }
        }

        public function addedToStage(e:Event):void
        {
            stage.align = StageAlign.TOP_LEFT;
            stage.scaleMode = StageScaleMode.NO_SCALE;
            stage.frameRate = 60;

            //TODO: выводить всю инфу о памяти, о фпс, график
//        System.freeMemory
//        System.totalMemory
//        System.totalMemoryNumber
            //TODO: сделать чтобы можно было тайминги выводить в дебуг для оптимизации

            //TODO: сделать обвязку, в которой коннект и создаётся игра, если сервер отлетает или юзер дохнет - выкидываем в этот скрин
            //потом тут будет игра не боевого режима

            //TODO: показывать лаги сети, сделать пинги

            LocalStore.init('snowballs1');

            var fightContainer:Sprite = new Sprite();
            addChild(fightContainer);

            var layerManagerContainer:Sprite = new Sprite();
            layerManagerContainer.mouseEnabled = false;
            layerManagerContainer.tabEnabled = false;
            layerManagerContainer.name = "objectContainer";
            addChild(layerManagerContainer);
            LayerManager.init(layerManagerContainer, stage);

            Fight.init(fightContainer);


//        ConnectionManager.init();
//            ConnectionManager.init('192.168.1.41:1234');
//            ConnectionManager.init('46.182.31.12:1234');
//        ConnectionManager.init('localhost:1234');

            WindowManager.addWindow(new DefaultWindow(new LoginWindowSettings(), new LoginWindowContent()))
        }


    }
}
