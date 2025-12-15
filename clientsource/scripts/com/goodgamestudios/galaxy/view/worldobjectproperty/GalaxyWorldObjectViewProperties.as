package com.goodgamestudios.galaxy.view.worldobjectproperty
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class GalaxyWorldObjectViewProperties extends BasicProperties
   {
      
      public var vo:GalaxyWorldObjectVO;
      
      public function GalaxyWorldObjectViewProperties(param1:GalaxyWorldObjectVO)
      {
         this.vo = param1;
         super();
      }
   }
}

