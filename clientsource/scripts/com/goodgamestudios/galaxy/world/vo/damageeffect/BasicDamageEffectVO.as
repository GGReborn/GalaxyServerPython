package com.goodgamestudios.galaxy.world.vo.damageeffect
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class BasicDamageEffectVO extends GalaxyWorldObjectVO
   {
      
      public function BasicDamageEffectVO()
      {
         super();
         height = 1;
         width = 1;
      }
      
      override public function getVisClassName() : String
      {
         if(type == "")
         {
            return name + "_" + group;
         }
         return name + "_" + group + "_" + type;
      }
   }
}

