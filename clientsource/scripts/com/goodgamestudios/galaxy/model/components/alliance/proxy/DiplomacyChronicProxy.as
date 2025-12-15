package com.goodgamestudios.galaxy.model.components.alliance.proxy
{
   public class DiplomacyChronicProxy extends BaseAllianceChronicProxy implements IAllianceChronicProxy
   {
      
      public function DiplomacyChronicProxy(param1:Object)
      {
         super(param1);
         _chronicVO.playerName = param1.ACPN;
      }
   }
}

