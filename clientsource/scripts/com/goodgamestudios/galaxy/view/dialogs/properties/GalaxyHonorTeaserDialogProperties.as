package com.goodgamestudios.galaxy.view.dialogs.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.model.components.honor.teaser.PlayerHonorVO;
   
   public class GalaxyHonorTeaserDialogProperties extends BasicProperties
   {
      
      public var teaserVO:PlayerHonorVO;
      
      public function GalaxyHonorTeaserDialogProperties(param1:PlayerHonorVO)
      {
         this.teaserVO = param1;
         super();
      }
   }
}

