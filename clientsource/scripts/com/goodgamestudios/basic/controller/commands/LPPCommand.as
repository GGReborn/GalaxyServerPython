package com.goodgamestudios.basic.controller.commands
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.commanding.CommandController;
   
   public class LPPCommand extends BasicCommand
   {
      
      public function LPPCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return BasicSmartfoxConstants.S2C_LOST_PASSWORD_EVENT;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         CommandController.instance.executeCommand(BasicController.COMMAND_LOST_PASSWORD,param1);
         return super.executeCommand(param1,param2);
      }
   }
}

