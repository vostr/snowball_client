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
//    private var _shots:Array = [];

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
        DisplayManager.fieldBuild(_field);

        for each(var s:Object in data['players']) {
//            trace(JSON.encode(s));
//            Controller.execute(AddPlayerEvent, s);
            playerAdd(new PlayerVO(s));
        }

        for each(var s2:Object in data['shots']) {
            fightShot(new FightShotVO(s2));
        }

    }

    public function playerAdd(playerVO:PlayerVO):void {
        _players[playerVO.id] = playerVO;
        if (playerVO.id == _myId) {
            DisplayManager.playerMeCreate(playerVO);
        } else {
            DisplayManager.playerCreate(playerVO);
        }
    }

    public function fightShot(shotVO:FightShotVO):void
    {
        DisplayManager.fightShot(shotVO);
    }

    public function playerDelete(id:String):void
    {
        DisplayManager.playerDelete(id);
        (_players[id] as PlayerVO).destroy();
        _players[id] = null;
        delete _players[id];
    }

    public function get serverTime():Number {
//        var currDate:Date = new Date(Number(YOUR_TIMESTAMP_HERE)*1000);
        return _serverTimeStamp + getTimer() - _localTimeStamp;
    }

    public function get myId():String
    {
        return _myId;
    }

    //TODO:
    //playerGet(id:String)

}
}
