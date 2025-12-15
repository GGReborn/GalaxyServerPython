package com.goodgamestudios.galaxy.controller.commandVO.globalinventory
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGlobalInventoryUseItem extends BasicCommandVO
   {
      
      public var SI:int;
      
      public function C2SGlobalInventoryUseItem(param1:Object)
      {
         super();
         this.SI = param1.SI;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GLOBAL_INVENTORY_USE_ITEM;
      }
   }
}

