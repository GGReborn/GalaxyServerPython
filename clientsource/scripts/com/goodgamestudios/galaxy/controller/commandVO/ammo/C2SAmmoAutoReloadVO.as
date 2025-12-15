package com.goodgamestudios.galaxy.controller.commandVO.ammo
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SAmmoAutoReloadVO extends BasicCommandVO
   {
      
      public var BID:int;
      
      public var R:Boolean;
      
      public function C2SAmmoAutoReloadVO(param1:Object)
      {
         super();
         this.BID = param1.BID;
         this.R = param1.R;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_AMMO_AUTORELOAD;
      }
   }
}

