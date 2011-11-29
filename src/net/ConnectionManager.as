/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 0:35
 * To change this template use File | Settings | File Templates.
 */
package net {
import com.pnwrain.flashsocket.FlashSocket;
import com.pnwrain.flashsocket.events.FlashSocketEvent;

import command.netReceive.DeletePlayerEvent;

import command.netReceive.InitEvent;
import command.netReceive.MovePlayerEvent;
import command.netReceive.AddPlayerEvent;

public class ConnectionManager {
    static private var _socket:FlashSocket;

    static public function init():void {
//        _socket = new FlashSocket('localhost:1234');
        _socket = new FlashSocket('192.168.1.45:1234');
        _socket.addEventListener(FlashSocketEvent.CONNECT, socketEvent);
        _socket.addEventListener(FlashSocketEvent.CONNECT_ERROR, socketEvent);
        _socket.addEventListener(FlashSocketEvent.IO_ERROR, socketEvent);
        _socket.addEventListener(FlashSocketEvent.CLOSE, socketEvent);
        _socket.addEventListener(FlashSocketEvent.DISCONNECT, socketEvent);
        _socket.addEventListener(FlashSocketEvent.SECURITY_ERROR, socketEvent);
        _socket.addEventListener(FlashSocketEvent.MESSAGE, socketEvent);

        registerNetReceiveCommand('init', InitEvent);
        registerNetReceiveCommand('movePlayer', MovePlayerEvent);
        registerNetReceiveCommand('addPlayer', AddPlayerEvent);
        registerNetReceiveCommand('deletePlayer', DeletePlayerEvent);
    }

    static private function registerNetReceiveCommand(eventName:String, controller:Class):void
    {
        var bridge:NetReceiveCommandBridge = new NetReceiveCommandBridge(eventName, controller);
        _socket.addEventListener(bridge.eventName, bridge.callBack);
    }

    static public function send(cmd:String, obj:Object):void {
        _socket.send(obj, cmd);
    }

    static private function socketEvent(e:FlashSocketEvent):void {
        trace('event', e.type);
    }


}
}
