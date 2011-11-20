/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 20.11.11
 * Time: 0:42
 * To change this template use File | Settings | File Templates.
 */
package net {
import com.clevr.socket.SocketIo;

import flash.events.Event;
import flash.events.EventDispatcher;
import flash.events.ProgressEvent;
import flash.events.SecurityErrorEvent;
import flash.net.Socket;

public class SocketConnector extends EventDispatcher {
    static private var _instance:SocketConnector;

    private var socket:SocketIo;

    public function SocketConnector() {
    }

    public function init():void
    {
        socket = new SocketIo('192.168.1.45', {port:1234});
        socket.addEventListener(Event.CONNECT, connectHandler);
        socket.addEventListener(SecurityErrorEvent.SECURITY_ERROR, securityHandler);
        socket.addEventListener(ProgressEvent.SOCKET_DATA, dataHandler);
        connect();
    }

    private function connect():void
    {
        socket.connect();
    }

    private function securityHandler(e:SecurityErrorEvent):void
    {
        trace('securityHandler');
        connect();
    }

    private function connectHandler(e:Event):void
    {
        trace('connectHandler');
        dispatchEvent(e);

    }

    private function dataHandler(e:ProgressEvent):void
    {
        trace(dataHandler);
    }

}
}
