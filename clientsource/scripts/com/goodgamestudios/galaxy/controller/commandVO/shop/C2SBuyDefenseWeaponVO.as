package com.goodgamestudios.galaxy.controller.commandVO.shop
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SBuyDefenseWeaponVO extends BasicCommandVO
   {
      
      public var WID:int;
      
      public function C2SBuyDefenseWeaponVO(param1:Object)
      {
         super();
         this.WID = param1.WID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_BUY_DEFENSE_WEAPON;
      }
   }
}

