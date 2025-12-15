package com.goodgamestudios.galaxy.world.vo.component.stringComponent
{
   import com.goodgamestudios.galaxy.model.components.booster.GalaxyBoosterData;
   
   public class BoosterStringComponent extends StringComponentDecorator
   {
      
      public function BoosterStringComponent(param1:StringComponent)
      {
         super(param1);
      }
      
      public function get assetClassName() : String
      {
         var _loc1_:String = "";
         switch(objectType)
         {
            case GalaxyBoosterData.TYPE_RESOURCE:
               _loc1_ += objectName + "_";
               break;
            case GalaxyBoosterData.TYPE_SUPPORT:
               _loc1_ += objectName + "_";
               break;
            case GalaxyBoosterData.TYPE_COMBAT:
               _loc1_ += objectName + "_";
         }
         return _loc1_ + (objectType + "_" + objectGroup);
      }
      
      public function get iconFrame() : int
      {
         switch(objectType)
         {
            case GalaxyBoosterData.TYPE_RESOURCE:
               return 1;
            case GalaxyBoosterData.TYPE_SUPPORT:
               return 2;
            case GalaxyBoosterData.TYPE_COMBAT:
               return 3;
            default:
               return 1;
         }
      }
      
      public function get simpleIconClassName() : String
      {
         return "IconSimple_" + objectType + "_" + objectName;
      }
   }
}

