package com.goodgamestudios.galaxy.controller.serverCommands.constructionlist
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class MCICommand extends GalaxyCommand
   {
      
      public function MCICommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_MOVE_CONSTRUCTION_ITEM;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               _loc4_ = [];
               _loc4_.push(_loc3_.OIP);
               if(_loc3_.SO)
               {
                  _loc4_.push(_loc3_.SO);
               }
               GalaxyModel.stationData.updateObjectInfo(_loc4_);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
   }
}

