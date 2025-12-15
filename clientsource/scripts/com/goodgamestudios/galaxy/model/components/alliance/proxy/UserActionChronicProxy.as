package com.goodgamestudios.galaxy.model.components.alliance.proxy
{
   public class UserActionChronicProxy extends BaseAllianceChronicProxy implements IAllianceChronicProxy
   {
      
      private const BOOSTER_CHRONIC_ENTRY_ID:int = 3;
      
      public function UserActionChronicProxy(param1:Object)
      {
         super(param1);
         _chronicVO.playerName = param1.AFPN;
      }
   }
}

