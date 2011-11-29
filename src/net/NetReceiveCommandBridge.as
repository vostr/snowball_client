/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 27.11.11
 * Time: 1:23
 * To change this template use File | Settings | File Templates.
 */
package net {
import com.adobe.serialization.json.JSON;
import com.pnwrain.flashsocket.events.FlashSocketEvent;

import command.Controller;

public class NetReceiveCommandBridge {
    private var _eventName:String;
    private var _controller:Class;

    public function NetReceiveCommandBridge(eventName:String, controller:Class) {
        _eventName = eventName;
        _controller = controller;
    }

    public function get eventName():String
    {
        return _eventName;
    }

    public function get controller():Class
    {
        return _controller;
    }

    public function callBack(e:FlashSocketEvent):void
    {
        trace('connection event', e.type, JSON.encode(e.data));
        Controller.execute(_controller, e.data[0]);
    }
}
}
