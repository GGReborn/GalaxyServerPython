package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class TechComponent extends AComponent
   {
      
      public static const TYPE:String = "Tech";
      
      public function TechComponent()
      {
         super();
         type = TYPE;
      }
   }
}

