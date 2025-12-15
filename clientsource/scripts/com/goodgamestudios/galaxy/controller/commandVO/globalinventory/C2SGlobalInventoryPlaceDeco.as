package com.goodgamestudios.galaxy.controller.commandVO.globalinventory
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGlobalInventoryPlaceDeco extends BasicCommandVO
   {
      
      public var SI:int;
      
      public var X:int;
      
      public var Y:int;
      
      public var R:int;
      
      public function C2SGlobalInventoryPlaceDeco(param1:Object)
      {
         super();
         this.SI = param1.SI;
         this.X = param1.X;
         this.Y = param1.Y;
         this.R = param1.R;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GLOBAL_INVENTORY_PLACE_DECO;
      }
   }
}

