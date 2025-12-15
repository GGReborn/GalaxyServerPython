package com.goodgamestudios.galaxy.controller.commandVO.battle
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SBattleUseWeaponVO extends BasicCommandVO
   {
      
      public var WID:int;
      
      public var X:int;
      
      public var Y:int;
      
      public function C2SBattleUseWeaponVO(param1:Object)
      {
         super();
         this.WID = param1.WID;
         this.X = param1.X;
         this.Y = param1.Y;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_BATTLE_USE_WEAPON;
      }
   }
}

