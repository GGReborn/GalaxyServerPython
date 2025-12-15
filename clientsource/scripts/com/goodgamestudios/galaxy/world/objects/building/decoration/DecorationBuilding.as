package com.goodgamestudios.galaxy.world.objects.building.decoration
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.isocore.vo.VisualVO;
   
   public class DecorationBuilding extends BasicBuilding
   {
      
      public function DecorationBuilding()
      {
         super();
      }
      
      override protected function addAdditionalClips() : void
      {
      }
      
      override protected function onValueObjectChange(param1:VisualVO) : void
      {
         super.onValueObjectChange(param1);
         tubeBackConnectionLayer.visible = false;
         tubeFrontConnectionLayer.visible = false;
         tubeFrontLayer.visible = false;
         tubeBackLayer.visible = false;
      }
      
      override public function get ringMenuState() : String
      {
         return GalaxyWorldObjectCreator.TYPE_DECORATION;
      }
   }
}

