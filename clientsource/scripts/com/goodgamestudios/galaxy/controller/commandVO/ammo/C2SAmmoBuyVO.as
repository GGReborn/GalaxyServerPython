package com.goodgamestudios.galaxy.controller.commandVO.ammo
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAmmoBuyVO extends BasicCommandVO
   {
      
      public var ID:int;
      
      public var A:int;
      
      public function C2SAmmoBuyVO(param1:Object)
      {
         super();
         this.ID = param1.ID;
         this.A = param1.A;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_AMMO_BUY;
      }
   }
}

