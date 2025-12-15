package com.goodgamestudios.galaxy.world
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.world.vo.rangeCircle.BasicRangeCircleVO;
   import com.goodgamestudios.galaxy.world.vo.rangedecobooster.BasicRangeBoosterVO;
   import com.goodgamestudios.isocore.IsoWorldLayerCollection;
   import flash.display.Sprite;
   
   public class GalaxyIsoWorldLayerCollection extends IsoWorldLayerCollection
   {
      
      protected var _backgroundFloorLayer:Sprite;
      
      protected var _unitLayer:Sprite;
      
      protected var _weaponEffectLayer:Sprite;
      
      protected var _notificationsLayer:Sprite;
      
      protected var _damageEffectLayer:Sprite;
      
      protected var _rangeCircleLayer:Sprite;
      
      public function GalaxyIsoWorldLayerCollection(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init(param1:Sprite) : void
      {
         super.init(param1);
         this._backgroundFloorLayer = new Sprite();
         _backgroundLayer.addChild(this._backgroundFloorLayer);
         this._unitLayer = new Sprite();
         param1.addChild(this._unitLayer);
         this._damageEffectLayer = new Sprite();
         param1.addChild(this._damageEffectLayer);
         this._weaponEffectLayer = new Sprite();
         param1.addChild(this._weaponEffectLayer);
         this._notificationsLayer = new Sprite();
         param1.addChild(this._notificationsLayer);
         this._rangeCircleLayer = new Sprite();
         param1.addChild(this._rangeCircleLayer);
         this._rangeCircleLayer.mouseChildren = this._rangeCircleLayer.mouseEnabled = false;
      }
      
      override public function getLayerForObject(param1:String) : Sprite
      {
         var _loc2_:Sprite = null;
         switch(param1)
         {
            case GalaxyWorldObjectCreator.GROUP_BACKGROUND:
               _loc2_ = this._backgroundFloorLayer;
               break;
            case GalaxyWorldObjectCreator.GROUP_EXPANSION:
               _loc2_ = _floorTileLayer;
               break;
            case GalaxyWorldObjectCreator.GROUP_UNIT:
               _loc2_ = this._unitLayer;
               break;
            case GalaxyWorldObjectCreator.GROUP_WEAPONEFFECT:
               _loc2_ = this._weaponEffectLayer;
               break;
            case GalaxyWorldObjectCreator.GROUP_DAMAGEEFFECT:
            case GalaxyWorldObjectCreator.GROUP_DROP:
               _loc2_ = this._damageEffectLayer;
               break;
            case GalaxyWorldObjectCreator.GROUP_NOTIFICATION:
               _loc2_ = this._notificationsLayer;
               break;
            case BasicRangeBoosterVO.GROUP:
            case BasicRangeCircleVO.GROUP:
               _loc2_ = this._rangeCircleLayer;
               break;
            default:
               _loc2_ = super.getLayerForObject(param1);
         }
         return _loc2_;
      }
      
      public function get backgroundFloorLayer() : Sprite
      {
         return this._backgroundFloorLayer;
      }
      
      public function get unitLayer() : Sprite
      {
         return this._unitLayer;
      }
      
      public function get weaponEffectLayer() : Sprite
      {
         return this._weaponEffectLayer;
      }
      
      public function get rangeCircleLayer() : Sprite
      {
         return this._rangeCircleLayer;
      }
   }
}

