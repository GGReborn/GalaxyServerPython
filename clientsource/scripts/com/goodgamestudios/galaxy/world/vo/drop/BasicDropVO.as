package com.goodgamestudios.galaxy.world.vo.drop
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class BasicDropVO extends GalaxyWorldObjectVO
   {
      
      public var dropWodId:int;
      
      public function BasicDropVO()
      {
         super();
         group = GalaxyWorldObjectCreator.GROUP_DROP;
         name = "Basic";
         type = "";
         height = 1;
         width = 1;
      }
   }
}

