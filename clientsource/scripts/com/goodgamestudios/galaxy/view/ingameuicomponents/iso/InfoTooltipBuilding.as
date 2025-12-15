package com.goodgamestudios.galaxy.view.ingameuicomponents.iso
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.BasicIngameUIComponent;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.building.defense.RocketDefenseBuilding;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class InfoTooltipBuilding extends BasicIngameUIComponent
   {
      
      public static const NAME:String = "InfoTooltipBuilding";
      
      public function InfoTooltipBuilding(param1:MovieClip)
      {
         super(param1);
         param1.mouseChildren = false;
         param1.mouseEnabled = false;
      }
      
      override protected function updateMenuPosition() : void
      {
         var _loc1_:Rectangle = _target.uiBounds;
         var _loc2_:Point = _target.uiPos;
         var _loc3_:Point = this.worldLayer.localToGlobal(new Point(_loc2_.x + _loc1_.x + _loc1_.width / 2,_loc2_.y + _loc1_.y + _loc1_.height / 2));
         disp.x = _loc3_.x;
         disp.y = _loc3_.y;
      }
      
      override protected function get worldLayer() : Sprite
      {
         return layoutManager.isoScreen.isoWorld.worldLayer;
      }
      
      override public function show() : void
      {
         super.show();
         this.showBuildingSpecifics();
      }
      
      protected function showBuildingSpecifics() : void
      {
         layoutManager.ingameUIComponentManager.disableMouseInteraction();
         var _loc1_:BoostComponent = this.targetBuildingVO.getComponent(BoostComponent.TYPE) as BoostComponent;
         var _loc2_:HealthComponent = this.targetBuildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(_loc1_ && !_loc2_.isDeadByHitPoints && GalaxyModel.stationData.isUserStation)
         {
            layoutManager.isoScreen.isoWorld.showDecoBoosterEffectOnResourceBuildings(this.targetBuilding,false);
         }
         var _loc3_:WeaponComponent = this.targetBuildingVO.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         if(Boolean(_loc3_) && !_loc2_.isDeadByHitPoints)
         {
            if(!(this.targetBuilding is RocketDefenseBuilding && !GalaxyModel.stationData.isUserStation))
            {
               layoutManager.isoScreen.isoWorld.drawDefenceBuildingRangeCircle(this.targetBuildingVO);
            }
         }
         this.colorTargetAsset();
         this.targetBuilding.stopAllAnimations();
      }
      
      protected function colorTargetAsset() : void
      {
         var _loc1_:ColorMatrix = new ColorMatrix();
         _loc1_.adjustBrightness(50,50,80);
         this.targetBuilding.setAssetColor(_loc1_,0.9);
      }
      
      override public function hide() : void
      {
         this.hideBuildingSpecifics();
         super.hide();
      }
      
      protected function hideBuildingSpecifics() : void
      {
         var _loc1_:BoostComponent = null;
         var _loc2_:WeaponComponent = null;
         layoutManager.ingameUIComponentManager.enableMouseInteraction();
         if(this.targetBuilding && this.targetBuildingVO && !this.targetBuilding.isDying)
         {
            _loc1_ = this.targetBuildingVO.getComponent(BoostComponent.TYPE) as BoostComponent;
            if(_loc1_)
            {
               layoutManager.isoScreen.isoWorld.hideDecoBoosterEffectOnResourceBuildings();
               this.targetBuilding.removeStaticItemByType(null);
            }
            _loc2_ = this.targetBuildingVO.getComponent(WeaponComponent.TYPE) as WeaponComponent;
            if(_loc2_)
            {
               layoutManager.isoScreen.isoWorld.removeDefenceBuildingRangeCircle();
            }
            if(!this.targetBuilding.hasRingMenu && GalaxyModel.gfxData.animationActive)
            {
               this.targetBuilding.startAllAnimations();
            }
         }
         if(this.targetBuilding)
         {
            this.targetBuilding.setAssetColor(new ColorMatrix(),1);
         }
      }
      
      override protected function initComponent() : void
      {
         this.infoToolTip.txt_type.y = -73;
         this.infoToolTip.bg.height = 57;
         this.infoToolTip.bg.y = -54;
         var _loc1_:BaseDefinitionComponent = this.targetBuildingVO.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         textfieldManager.saveAndSetText(this.infoToolTip.txt_type,String(_loc1_.baseID) + Constants_XML_Ids.BUILDING_NAME);
         if(this.infoToolTip.txt_type.textHeight >= 34.6)
         {
            this.infoToolTip.txt_type.y -= 20;
            this.infoToolTip.bg.height = 77;
            this.infoToolTip.bg.y = -64;
         }
         var _loc2_:LevelComponent = this.targetBuildingVO.getComponent(LevelComponent.TYPE) as LevelComponent;
         textfieldManager.saveAndSetText(this.infoToolTip.txt_level,Constants_XML_Ids.TERMS_TT_STAGE,[_loc2_.level.toString()]);
      }
      
      protected function get infoToolTip() : MovieClip
      {
         return disp as InfoTooltip_Building;
      }
      
      protected function get targetBuilding() : BasicBuilding
      {
         return _target as BasicBuilding;
      }
      
      protected function get targetBuildingVO() : GalaxyWorldObjectVO
      {
         return this.targetBuilding.buildingVO as GalaxyWorldObjectVO;
      }
   }
}

