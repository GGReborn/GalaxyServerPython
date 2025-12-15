package com.goodgamestudios.galaxy.model.components.ammo
{
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.ui.scrolllist.ScrollItemVO;
   
   public class GalaxyAmmoListItemVO extends ScrollItemVO
   {
      
      public var ammoVO:GalaxyWorldObjectVO;
      
      public var objectVO:GalaxyWorldObjectVO;
      
      public var isSelected:Boolean;
      
      public var moduleDamageWOValue:GalaxyWOValueVO;
      
      public function GalaxyAmmoListItemVO()
      {
         super();
      }
   }
}

