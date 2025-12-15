package com.goodgamestudios.galaxy.view.panels.ranking
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxyRankingPanelProperties extends BasicProperties
   {
      
      public var category:String;
      
      public var subCategory:String;
      
      public function GalaxyRankingPanelProperties(param1:String, param2:String = null)
      {
         super();
         this.category = param1;
         this.subCategory = param2;
      }
   }
}

