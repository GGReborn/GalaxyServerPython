package com.goodgamestudios.galaxy.world.objects.building.resource
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Storage;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.buildingvisualeffectsproperties.IVisualProperties;
   import com.goodgamestudios.galaxy.world.objects.building.buildingvisualeffectsproperties.ResourceBuildingVisualObject;
   import com.goodgamestudios.galaxy.world.vo.component.ProductionComponent;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   
   public class ResourceBuilding extends BasicBuilding
   {
      
      private var decoBoosterItemInRange:DecoBoosterEffectInRange;
      
      private var decosBoosterItemOutRange:DecoBoosterEffectOutRange;
      
      public function ResourceBuilding()
      {
         super();
      }
      
      override public function addStaticItemByType(param1:String, param2:IVisualProperties = null) : void
      {
         var _loc3_:ResourceBuildingVisualObject = null;
         switch(param1.toUpperCase())
         {
            case Constants_Basic.BUILDING_CATEGORY_DECO:
               _loc3_ = param2.properties as ResourceBuildingVisualObject;
               this.addDecoBoosterItem(_loc3_);
         }
      }
      
      override public function removeStaticItemByType(param1:String) : void
      {
         switch(param1.toUpperCase())
         {
            case Constants_Basic.BUILDING_CATEGORY_DECO:
               this.removeDecoBoosterItem();
         }
      }
      
      private function addDecoBoosterItem(param1:ResourceBuildingVisualObject) : void
      {
         this.removeDecoBoosterItem();
         if(param1.inRange)
         {
            if(!this.decoBoosterItemInRange)
            {
               this.createDecoBoosterItemInRange();
            }
            if(staticIconLayer.contains(this.decoBoosterItemInRange))
            {
               return;
            }
            GoodgameTextFieldManager.getInstance().setText(this.decoBoosterItemInRange.txt_boost,"+ " + param1.totalBoost + "%");
            staticIconLayer.addChild(this.decoBoosterItemInRange);
            this.decoBoosterItemInRange.pulsAnimation.play();
         }
         else
         {
            if(!this.decosBoosterItemOutRange)
            {
               this.createDecoBoosterItemOutRange();
            }
            if(staticIconLayer.contains(this.decosBoosterItemOutRange))
            {
               return;
            }
            GoodgameTextFieldManager.getInstance().setText(this.decosBoosterItemOutRange.txt_boost,"+ " + param1.totalBoost + "%");
            staticIconLayer.addChild(this.decosBoosterItemOutRange);
         }
      }
      
      private function createDecoBoosterItemOutRange() : void
      {
         this.decosBoosterItemOutRange = new DecoBoosterEffectOutRange();
         this.decosBoosterItemOutRange.x = 0;
         this.decosBoosterItemOutRange.y = 0;
      }
      
      private function createDecoBoosterItemInRange() : void
      {
         this.decoBoosterItemInRange = new DecoBoosterEffectInRange();
         this.decoBoosterItemInRange.x = 0;
         this.decoBoosterItemInRange.y = 0;
      }
      
      private function removeDecoBoosterItem() : void
      {
         if(Boolean(this.decoBoosterItemInRange) && staticIconLayer.contains(this.decoBoosterItemInRange))
         {
            staticIconLayer.removeChild(this.decoBoosterItemInRange);
            this.decoBoosterItemInRange.pulsAnimation.stop();
         }
         if(Boolean(this.decosBoosterItemOutRange) && staticIconLayer.contains(this.decosBoosterItemOutRange))
         {
            staticIconLayer.removeChild(this.decosBoosterItemOutRange);
         }
      }
      
      override public function get ringMenuState() : String
      {
         return Constants_Storage.RESOURCE + ProductionComponent.TYPE;
      }
   }
}

