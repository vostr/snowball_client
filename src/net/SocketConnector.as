/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 0:35
 * To change this template use File | Settings | File Templates.
 */
package net {
    import com.adobe.serialization.json.JSON;
    import com.pnwrain.flashsocket.FlashSocket;
    import com.pnwrain.flashsocket.events.FlashSocketEvent;

    import command.Controller;
    import command.netReceive.FightShotEvent;
    import command.netReceive.PlayerBulletCreateEvent;
    import command.netReceive.PlayerBulletReadyEvent;
    import command.netReceive.PlayerDamageEvent;
    import command.netReceive.PlayerDeathEvent;
    import command.netReceive.PlayerDeleteEvent;
    import command.netReceive.FightStartEvent;
    import command.netReceive.PlayerMoveEvent;
    import command.netReceive.PlayerAddEvent;
    import command.netReceive.PlayerShotEvent;

    import model.GameModel;

    import net.opengames.client.gui.factory.GUIFactory;

    import view.Fight;

    public class SocketConnector {
        static public const CMD_SEND_PLAYER_MOVE:String = 'playerMove';
        static public const CMD_SEND_PLAYER_SHOT:String = 'playerShot';
        static public const CMD_SEND_PLAYER_CREATE_BULLET:String = 'playerCreateBullet';

        static private var _instance:SocketConnector;

        private var _socket:FlashSocket;
        private var _host:String;

        static public function get instance():SocketConnector
        {
            return _instance;
        }

        static public function send(cmd:String, obj:Object):void
        {
            if (!instance) {
                trace('SocketConnector.send: no instance');
            }
            instance.send(cmd, obj);
        }

        public function destroy():void
        {
            //disconnect...
            _socket = null;
            _instance = null;
        }

        public function SocketConnector(host:String = ''):void
        {
            if (instance) {
                trace('SocketConnector.constructor: instance is alreade created');
            }

            _instance = this;

            _host = host;

            if (host.length > 0) {
                _socket = new FlashSocket(host);
                _socket.addEventListener(FlashSocketEvent.CONNECT, socketEvent);
                _socket.addEventListener(FlashSocketEvent.CONNECT_ERROR, socketEvent);
                _socket.addEventListener(FlashSocketEvent.IO_ERROR, socketEvent);
                _socket.addEventListener(FlashSocketEvent.CLOSE, socketEvent);
                _socket.addEventListener(FlashSocketEvent.DISCONNECT, socketEvent);
                _socket.addEventListener(FlashSocketEvent.SECURITY_ERROR, socketEvent);
                _socket.addEventListener(FlashSocketEvent.MESSAGE, socketEvent);

                registerNetReceiveCommand('fightStart', FightStartEvent);
                registerNetReceiveCommand('fightShot', FightShotEvent);
                registerNetReceiveCommand('playerMove', PlayerMoveEvent);
                registerNetReceiveCommand('playerAdd', PlayerAddEvent);
                registerNetReceiveCommand('playerDelete', PlayerDeleteEvent);
                registerNetReceiveCommand('playerShot', PlayerShotEvent);
                registerNetReceiveCommand('playerCreateBullet', PlayerBulletCreateEvent);
                registerNetReceiveCommand('playerBulletReady', PlayerBulletReadyEvent);
                registerNetReceiveCommand('playerDamage', PlayerDamageEvent);
                registerNetReceiveCommand('playerDeath', PlayerDeathEvent);
            } else {

                //TODO: сделать чтобы VO умел конвертироваться в обычный Object для типизированных тестов

                Controller.execute(FightStartEvent, {
                    timestamp:1000,
                    field:{
                        width:7,
                        height:7,
                        cells:[
                            [0,0,0,0,1,0,1],
                            [0,0,0,0,1,1,0],
                            [0,0,0,0,0,0,0],
                            [0,0,0,0,0,0,0],
                            [0,0,1,0,0,0,0],
                            [1,1,0,0,0,0,0],
                            [1,1,1,1,1,1,1]
                        ]},
                    myId:'1',
                    players:[
                        {id:'1', name:'Player 1', move:{id:'1',startTime:1000,endTime:4000,path:[
                            {x:0,y:0},
                            {x:1,y:0},
                            {x:2,y:0},
                            {x:2,y:1}
                        ]}},
                        {id:'2', name:'Player 2', move:{id:'2',startTime:0,endTime:0,path:[
                            {x:1,y:1}
                        ]}},
                        {id:'3', name:'Player 3', move:{id:'3',startTime:4000,endTime:0,path:[
                            {x:2,y:2}
                        ]}}
                    ]
                });
            }
        }

        private function registerNetReceiveCommand(eventName:String, controller:Class):void
        {
            var bridge:NetReceiveCommandBridge = new NetReceiveCommandBridge(eventName, controller);
            _socket.addEventListener(bridge.eventName, bridge.callBack);
        }

        private function send(cmd:String, obj:Object):void
        {
            if (_host.length > 0) {
                _socket.send(obj, cmd);
            } else {
                trace('SEND CMD:', cmd, JSON.encode(obj));
                var prevPath:Array = Fight.instance.playerGet(GameModel.fight.myId).vo.move.path;
                if (cmd == CMD_SEND_PLAYER_MOVE) {
                    Controller.execute(PlayerMoveEvent, {
                        id:GameModel.fight.myId,
                        startTime:GameModel.fight.serverTime,
                        endTime:GameModel.fight.serverTime + 1000,
                        path:[
                            {x:prevPath[prevPath.length - 1].x, y:prevPath[prevPath.length - 1].y},
                            {x:obj.x,y:obj.y}
                        ]
                    });
                }
            }
        }

        private function socketEvent(e:FlashSocketEvent):void
        {
            trace('event', e.type);
            if (e.type == 'connectError') {
                GUIFactory.alert('connect error');
            }
            if (e.type == 'close') {
                GUIFactory.alert('server close');
            }
        }


    }
}
