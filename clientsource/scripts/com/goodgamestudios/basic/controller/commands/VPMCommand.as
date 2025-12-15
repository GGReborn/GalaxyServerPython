package com.goodgamestudios.basic.controller.commands
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.commanding.CommandController;
   
   public class VPMCommand extends BasicCommand
   {
      
      public function VPMCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return BasicSmartfoxConstants.S2C_VERIFY_PLAYER_MAIL_EVENT;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_VERIFY_PLAYER_MAIL,param1);
         return super.executeCommand(param1,param2);
      }
   }
}

