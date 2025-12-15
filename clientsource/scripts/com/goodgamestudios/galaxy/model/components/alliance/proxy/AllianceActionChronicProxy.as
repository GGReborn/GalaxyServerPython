package com.goodgamestudios.galaxy.model.components.alliance.proxy
{
   public class AllianceActionChronicProxy extends BaseAllianceChronicProxy implements IAllianceChronicProxy
   {
      
      public function AllianceActionChronicProxy(param1:Object)
      {
         super(param1);
         _chronicVO.playerName = param1.ACPN;
      }
   }
}

