package com.goodgamestudios.galaxy.model.components.playerinfo
{
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerStationListVO;
   import com.goodgamestudios.ui.scrolllist.ScrollItemVO;
   
   public class PlayerInfoBaseListItemVO extends ScrollItemVO
   {
      
      public var baseVO:OwnerStationListVO;
      
      public var playerName:String;
      
      public function PlayerInfoBaseListItemVO(param1:OwnerStationListVO, param2:String)
      {
         super();
         this.baseVO = param1;
         this.playerName = param2;
      }
   }
}

