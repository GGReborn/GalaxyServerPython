package com.goodgamestudios.galaxy.view.tooltips.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   
   public class GalaxyIconAdvancedToolTipProperties extends BasicProperties
   {
      
      public var woValue:GalaxyWOValueVO;
      
      public var level:int;
      
      public function GalaxyIconAdvancedToolTipProperties(param1:GalaxyWOValueVO)
      {
         super();
         this.woValue = param1;
      }
   }
}

