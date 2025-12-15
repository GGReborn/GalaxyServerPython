package com.goodgamestudios.galaxy.world.vo.tutorialmarker
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class BasicTutorialmarkerVO extends GalaxyWorldObjectVO
   {
      
      public function BasicTutorialmarkerVO()
      {
         super();
         wodId = 998;
         _objectID = -666;
         name = "Basic";
         group = "Tutorialmarker";
         type = "";
         walkable = true;
      }
      
      override public function loadFromParamObject(param1:Object) : void
      {
         _x = param1.X;
         _y = param1.Y;
         _width = param1.W;
         _height = param1.H;
      }
   }
}

