/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 21:23
 * To change this template use File | Settings | File Templates.
 */
package view {

    import model.valueObjects.MoveVO;

    import model.valueObjects.PlayerVO;

    public class PlayerMe extends Player {
        private var _vo:PlayerVO;
        private var _moveVO:MoveVO;

        public function PlayerMe(vo:PlayerVO)
        {
            super(vo);
        }

        override protected function set animState(s:String):void
        {
            _animState = s;

            graphics.clear();
            graphics.lineStyle(3, 0x00FF00);


            switch (s) {
                case ANIM_STAY:
                    graphics.beginFill(0x000000, 0.5);
                    break;
                case ANIM_WALK:
                    graphics.beginFill(0x00FF00, 0.5);
                    break;
                case ANIM_CREATE_BULLET:
                    graphics.beginFill(0xFFFF00, 0.5);
                    break;
                case ANIM_SHOT:
                    graphics.beginFill(0xFF0000, 0.5);
                    break;
            }

            graphics.drawCircle(0, 0, 30);
            graphics.endFill();
        }

    }
}
