package com.goodgamestudios.galaxy.world.objects.building.states
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.objects.components.HPDisplayComponent;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clip.GoodgameBitmapClipExternal;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.ExternalTexturePackerClipSource;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class BattleState extends ABuildingState
   {
      
      public function BattleState(param1:BasicBuilding)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         super.init();
         var _loc1_:HealthComponent = parentBuilding.buildingVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(_loc1_.isDeadByHitPoints)
         {
            this.loadDebris();
            parentBuilding.removeBuildingBar();
         }
      }
      
      override public function update(param1:AComponent) : void
      {
         var _loc2_:HealthComponent = null;
         if(parentBuilding.hasRingMenu)
         {
            return;
         }
         super.update(param1);
         if(param1 is HealthComponent)
         {
            _loc2_ = param1 as HealthComponent;
            if(!parentBuilding.buildingBar)
            {
               buildingBar = new HPDisplayComponent(parentBuilding,parentBuilding.staticIconLayer);
               parentBuilding.buildingBar = buildingBar;
            }
            buildingBar.update(_loc2_.hitpoints,_loc2_.hitpointsInPercent);
            if(_loc2_.isDeadByHitPoints)
            {
               this.loadDebris();
               parentBuilding.removeBuildingBar();
               BasicController.getInstance().soundController.playSoundEffectByName("SoundEffect_Explosion_Building");
            }
         }
      }
      
      public function loadDebris() : void
      {
         parentBuilding.removeObjectClip();
         parentBuilding.removeAllAdditionalClips();
         parentBuilding.isVisualDestroyed = true;
         var _loc1_:* = "Building_Debris_" + parentBuilding.buildingVO.width + "to" + parentBuilding.buildingVO.height + "_Building";
         var _loc2_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(_loc1_);
         parentBuilding.objectClipSource = GoodgameBitmapEngine.clipFactory.getExternalClipSource(_loc1_,_loc2_,null,ExternalTexturePackerClipSource);
         parentBuilding.objectClip = new GoodgameBitmapClipExternal(parentBuilding.objectClipSource,2,GalaxyModel.gfxData.animationActive && parentBuilding.wasOnMap && !parentBuilding.interactiveAnimation.isScriptAnimated);
         parentBuilding.objectClip.isInteractive = false;
         Sprite(parentBuilding.objectClip).mouseEnabled = false;
         Sprite(parentBuilding.objectClip).mouseChildren = false;
         parentBuilding.objectContainer.addItem(parentBuilding.objectClip);
         if(!parentBuilding.objectClipSource.isLoaded)
         {
            parentBuilding.objectClipSource.clipLoadedAndConverted.addOnce(this.onDebrisLoaded);
         }
         else
         {
            this.onDebrisLoaded(parentBuilding.objectClipSource);
         }
         parentBuilding.onVisualDestroyed();
      }
      
      private function onDebrisLoaded(param1:IExternalClipSource) : void
      {
         parentBuilding.updateOriginImageSize(param1);
         parentBuilding.setTexturePackerObjectClipPosition(parentBuilding.objectClip);
      }
      
      public function drawHitpoints(param1:Array, param2:String) : void
      {
         var _loc3_:MovieClip = null;
         switch(param2)
         {
            case Constants_Basic.STYLE_RED:
               _loc3_ = new HPNotificationAssetRed();
               break;
            case Constants_Basic.STYLE_DARK:
               _loc3_ = new HPNotificationAssetDark();
         }
         _loc3_.y = -60;
         parentBuilding.damageLayer.addChild(_loc3_);
         _loc3_.txt_amount.text = param1[1];
         _loc3_.bg.width = _loc3_.txt_amount.textWidth + 15;
         this.startTweenNotification(_loc3_);
      }
      
      private function startTweenNotification(param1:MovieClip) : void
      {
         GTweener.to(param1,1.5,{
            "x":param1.x,
            "y":param1.y - 30
         },{"onComplete":this.onTweenComplete});
      }
      
      private function onTweenComplete(param1:GTween) : void
      {
         GTweener.to(param1.target,1,{"alpha":0},{"onComplete":this.onAlphaTweenComplete});
      }
      
      protected function onAlphaTweenComplete(param1:GTween) : void
      {
         parentBuilding.damageLayer.removeChild(param1.target as MovieClip);
      }
      
      override public function destroy() : void
      {
         var _loc2_:MovieClip = null;
         parentBuilding.objectClipSource.clipLoadedAndConverted.remove(this.onDebrisLoaded);
         var _loc1_:int = 0;
         while(_loc1_ < parentBuilding.damageLayer.numChildren)
         {
            _loc2_ = parentBuilding.damageLayer.getChildAt(_loc1_) as MovieClip;
            GTweener.removeTweens(_loc2_);
            _loc1_++;
         }
         super.destroy();
      }
   }
}

