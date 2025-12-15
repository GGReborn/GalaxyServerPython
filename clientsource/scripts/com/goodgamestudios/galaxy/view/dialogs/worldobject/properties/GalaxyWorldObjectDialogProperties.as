package com.goodgamestudios.galaxy.view.dialogs.worldobject.properties
{
   import com.goodgamestudios.galaxy.view.worldobjectproperty.GalaxyWorldObjectViewProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class GalaxyWorldObjectDialogProperties extends GalaxyWorldObjectViewProperties
   {
      
      public static const MAX_WIDTH:int = 70;
      
      public static const MAX_HEIGHT:int = 90;
      
      public var functionOne:Function;
      
      public var functionTwo:Function;
      
      public function GalaxyWorldObjectDialogProperties(param1:GalaxyWorldObjectVO, param2:Function = null, param3:Function = null)
      {
         this.functionOne = param2;
         this.functionTwo = param3;
         super(param1);
      }
   }
}

