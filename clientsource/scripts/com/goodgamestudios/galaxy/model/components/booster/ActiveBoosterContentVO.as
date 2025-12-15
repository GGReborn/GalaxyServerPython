package com.goodgamestudios.galaxy.model.components.booster
{
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.ContentVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class ActiveBoosterContentVO extends ContentVO
   {
      
      public var boosterVO:GalaxyWorldObjectVO;
      
      public function ActiveBoosterContentVO(param1:GalaxyWorldObjectVO)
      {
         this.boosterVO = param1;
         super();
      }
   }
}

