/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 20.11.11
 * Time: 1:23
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {
import flash.utils.getTimer;

import view.DisplayManager;

public class FightVO extends VO {
    private var _serverTimeStamp:Number;
    private var _localTimeStamp:Number;
    private var _myId:String;
    private var _field:FieldVO;
    private var _players:Object = {};

    public function FightVO(data:Object):void
    {
        validateValues(['serverTimeStamp', 'localTimeStamp', 'myId', 'field', 'players']);

        super('FightVO', null);

//        trace(data['timestamp']);
        _serverTimeStamp = data['timestamp'];
        _localTimeStamp = getTimer();

        _myId = data['myId'];

//        trace(JSON.encode(_data['field']));
        _field = new FieldVO(data['field']);
        DisplayManager.buildField(_field);

        for each(var s:Object in data['players']) {
//            trace(JSON.encode(s));
//            Controller.execute(AddPlayerEvent, s);
            addPlayer(new PlayerVO(s));
        }

    }

    public function addPlayer(playerVO:PlayerVO):void {
        _players[playerVO.id] = playerVO;
        if (playerVO.id == _myId) {
            DisplayManager.createUserPlayer(playerVO);
        } else {
            DisplayManager.createPlayer(playerVO);
        }
    }

    public function deletePlayer(id:String):void
    {
        DisplayManager.deletePlayer(id);
        (_players[id] as PlayerVO).destroy();
        _players[id] = null;
    }

    public function get serverTime():Number {
//        var currDate:Date = new Date(Number(YOUR_TIMESTAMP_HERE)*1000);
        return _serverTimeStamp + getTimer() - _localTimeStamp;
    }

    public function get myId():String
    {
        return _myId;
    }

}
}
