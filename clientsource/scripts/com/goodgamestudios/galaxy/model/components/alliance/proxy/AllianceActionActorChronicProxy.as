package com.goodgamestudios.galaxy.model.components.alliance.proxy
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class AllianceActionActorChronicProxy extends BaseAllianceChronicProxy implements IAllianceChronicProxy
   {
      
      public function AllianceActionActorChronicProxy(param1:Object)
      {
         super(param1);
         _chronicVO.playerName = GalaxyModel.ownAllianceData.allianceName;
      }
   }
}

