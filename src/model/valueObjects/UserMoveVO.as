/**
 * Created by IntelliJ IDEA.
 * User: user
 * Date: 25.11.11
 * Time: 20:33
 * To change this template use File | Settings | File Templates.
 */
package model.valueObjects {

public class UserMoveVO extends VO {

    public var userId:Number;
    public var points:Array;
    public var startTime:Number;
    public var endTime:Number;

    public function UserMoveVO(data:Object) {
        super('UserMoveVO', data);
    }

}
}
