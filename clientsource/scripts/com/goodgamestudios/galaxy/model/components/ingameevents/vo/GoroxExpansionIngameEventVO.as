package com.goodgamestudios.galaxy.model.components.ingameevents.vo
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class GoroxExpansionIngameEventVO extends BasicIngameEventVO
   {
      
      public var isoObjectVO:GalaxyWorldObjectVO;
      
      public var baseID:int;
      
      public var level:int;
      
      public var visible:Boolean;
      
      public function GoroxExpansionIngameEventVO()
      {
         super();
      }
   }
}

