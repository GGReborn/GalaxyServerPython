package com.goodgamestudios.galaxy.controller.commandVO.globalinventory
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGlobalInventoryGet extends BasicCommandVO
   {
      
      public function C2SGlobalInventoryGet()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GLOBAL_INVENTORY_GET;
      }
   }
}

