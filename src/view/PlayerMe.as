/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:23
 * To change this template use File | Settings | File Templates.
 */
package view {

    import model.valueObjects.ActionMoveVO;

    import model.valueObjects.PlayerVO;

    public class PlayerMe extends Player {
        private var _vo:PlayerVO;
        private var _moveVO:ActionMoveVO;

        public function PlayerMe(vo:PlayerVO)
        {
            super(vo);
        }


    }
}
