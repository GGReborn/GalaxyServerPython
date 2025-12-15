package com.goodgamestudios.galaxy.model.components.alliance.vo
{
   import com.goodgamestudios.galaxy.model.components.alliance.proxy.IAllianceChronicProxy;
   import com.goodgamestudios.ui.scrolllist.ScrollItemVO;
   
   public class AllianceChronicEntryScrollItemVO extends ScrollItemVO
   {
      
      public var allianceChronicProxy:IAllianceChronicProxy;
      
      public function AllianceChronicEntryScrollItemVO()
      {
         super();
      }
   }
}

