package com.goodgamestudios.galaxy.view.dialogs.session.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.model.components.session.onlinetimereward.OnlineTimeRewardVO;
   
   public class GalaxyOnlineTimeRewardDialogProperties extends BasicProperties
   {
      
      public var onlineTimeRewardVO:OnlineTimeRewardVO;
      
      public function GalaxyOnlineTimeRewardDialogProperties(param1:OnlineTimeRewardVO)
      {
         this.onlineTimeRewardVO = param1;
         super();
      }
   }
}

