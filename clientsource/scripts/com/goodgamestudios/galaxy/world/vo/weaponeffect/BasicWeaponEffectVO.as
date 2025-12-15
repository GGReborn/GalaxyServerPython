package com.goodgamestudios.galaxy.world.vo.weaponeffect
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class BasicWeaponEffectVO extends GalaxyWorldObjectVO
   {
      
      public var id:int;
      
      public var reflected:Boolean;
      
      public var angle:Number;
      
      public var distance:Number;
      
      public var time:Number;
      
      public var assetClassName:String;
      
      public function BasicWeaponEffectVO()
      {
         super();
         height = 1;
         width = 1;
      }
   }
}

