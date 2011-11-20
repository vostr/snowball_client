/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 20.11.11
 * Time: 1:23
 * To change this template use File | Settings | File Templates.
 */
package model {
public class FightModel {
    static private var _instance:FightModel;

    public var user:FightUserModel;

    static public function init():FightModel {
        if (!_instance) {
            _instance = new FightModel();
        }
        return _instance;
    }

    static public function instance():FightModel
    {
        return _instance;
    }
}
}
