package com.goodgamestudios.galaxy.controller.serverCommands.account
{
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.constants.shared.IngameEventType;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class SOECommand extends GalaxyCommand
   {
      
      public function SOECommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return BasicSmartfoxConstants.S2C_SPECIAL_OFFER_EVENT;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = new Object();
               _loc4_ = int(param2.shift());
               _loc5_ = int(param2.shift());
               _loc6_ = int(param2.shift());
               _loc7_ = int(param2.shift());
               _loc3_.ET = IngameEventType.PRIMETIME;
               _loc3_.EI = 1;
               _loc3_.D = _loc6_;
               _loc3_.P = _loc4_;
               _loc3_.RB = _loc7_;
               GalaxyModel.ingameEventData.parseIES(_loc3_);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

