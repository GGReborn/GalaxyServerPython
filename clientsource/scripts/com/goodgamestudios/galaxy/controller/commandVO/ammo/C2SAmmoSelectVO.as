package com.goodgamestudios.galaxy.controller.commandVO.ammo
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAmmoSelectVO extends BasicCommandVO
   {
      
      public var OID:int;
      
      public var BID:int;
      
      public function C2SAmmoSelectVO(param1:Object)
      {
         super();
         this.OID = param1.OID;
         this.BID = param1.BID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_AMMO_SELECT;
      }
   }
}

