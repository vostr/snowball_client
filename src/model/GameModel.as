/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 20.11.11
 * Time: 1:20
 * To change this template use File | Settings | File Templates.
 */
package model {
public class GameModel {
    static private var _instance:GameModel;

    public var fight:FightModel = FightModel.init();

    static public function init():GameModel {
        if (!_instance) {
            _instance = new GameModel();
        }
        return _instance;
    }

    static public function instance():GameModel
    {
        return _instance;
    }


}
}
