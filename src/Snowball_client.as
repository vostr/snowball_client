package {

import flash.display.Sprite;
import flash.display.StageAlign;
import flash.display.StageScaleMode;
import flash.events.Event;
import flash.net.Socket;
import flash.system.Security;
import flash.system.System;
import flash.text.TextField;

import grid.Grid;

import model.GameModel;

import net.SocketConnector;

public class Snowball_client extends Sprite {
//    privatre var connector:SocketConnector;
    private var grid:Grid;
    private var model:GameModel;
    private var connector:SocketConnector;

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

        Security.allowDomain('*');
        Security.loadPolicyFile('xmlsocket://192.168.1.45:1235');

        model = GameModel.init();
        connector = new SocketConnector();
        connector.addEventListener(Event.CONNECT, connectHandler);
        connector.init();
    }

    private function connectHandler(e:Event):void
    {
        addChild(grid = new Grid());

    }

}
}
