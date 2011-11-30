package {

import flash.display.Sprite;
import flash.display.StageAlign;
import flash.display.StageScaleMode;
import flash.events.Event;

    import net.opengames.client.gui.factory.GUIFactory;

    import net.opengames.client.gui.window.core.LayerManager;

    import view.DisplayManager;

import net.ConnectionManager;

public class Snowball_client extends Sprite {

    public function Snowball_client() {
        if (stage) {
            addedToStage(null);
        } else {
            addEventListener(Event.ADDED_TO_STAGE, addedToStage);
        }
    }

    public function addedToStage(e:Event):void {
        stage.align = StageAlign.TOP_LEFT;
        stage.scaleMode = StageScaleMode.NO_SCALE;
        DisplayManager.init(this);
        ConnectionManager.init();
//        ConnectionManager.init('192.168.1.45:1234');
//        ConnectionManager.init('localhost:1234');

        var layerManagerContainer:Sprite = new Sprite();
        layerManagerContainer.mouseEnabled = false;
        layerManagerContainer.tabEnabled = false;
        layerManagerContainer.name = "objectContainer";
        addChild(layerManagerContainer);
        LayerManager.init(layerManagerContainer, stage);

        GUIFactory.alert('Hui Pizda !!!');
    }



}
}
