package com.goodgamestudios.galaxy.world.objects.tube.basic
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.ExpandGroundTutorialStep;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughResourcesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.BitmapClipLoaderHelper;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyAdvancedExpansionNormalTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyAdvancedExpansionPremiumTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyAdvancedExpansionTooltipProperties;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.objects.GalaxyInteractiveFloorObject;
   import com.goodgamestudios.galaxy.world.vo.tube.BasicTubeVO;
   import com.goodgamestudios.isocore.IsoWorld;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clip.GoodgameBitmapClipExternal;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.clipsource.concreteSources.ExternalTexturePackerClipSource;
   import com.goodgamestudios.rendering.container.BitmapClipContainer;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class BasicTube extends GalaxyInteractiveFloorObject
   {
      
      private var expandButton:MovieClip;
      
      private var previewLayer:Sprite;
      
      private const CURRENCY_TYPE_PREMIUM:int = 0;
      
      private const CURRENCY_TYPE_RESOURCE:int = 1;
      
      private var premiumButton:PremiumButtonModel;
      
      public function BasicTube()
      {
         super();
         isMutable = true;
      }
      
      override protected function initVisualRep() : void
      {
         disp = new Sprite();
         disp.mouseEnabled = false;
         objectLayer = new Sprite();
         disp.addChild(objectLayer);
         objectContainer = new BitmapClipContainer();
         disp.addChild(objectContainer.asDisplayObject());
         this.validateTubes();
      }
      
      protected function validateTubes() : void
      {
      }
      
      protected function addClipSource(param1:String) : IExternalClipSource
      {
         var _loc2_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(param1);
         var _loc3_:IExternalClipSource = GoodgameBitmapEngine.clipFactory.getExternalClipSource(param1,_loc2_,null,ExternalTexturePackerClipSource);
         if(!_loc3_.isLoaded)
         {
            _loc3_.clipLoadedAndConverted.addOnce(objectBitmapClipIsLoaded);
         }
         else
         {
            objectBitmapClipIsLoaded(_loc3_);
         }
         objectClip = new GoodgameBitmapClipExternal(_loc3_,interactiveAnimation.frameRate,GalaxyModel.gfxData.animationActive);
         objectClip.isInteractive = interactiveAnimation.isInteractive;
         objectContainer.addItem(objectClip);
         return _loc3_;
      }
      
      protected function setTexturePackerObjectClipPosition(param1:IGoodgameClip, param2:int) : void
      {
         var _loc3_:int = 400;
         var _loc4_:int = 400;
         param1.x = -_loc3_ / 2 + 40;
         param1.y = -_loc4_ / 2 + world.map.grid.tileH * param2 / 2;
      }
      
      protected function addExpandButton() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         var _loc3_:Point = null;
         var _loc4_:IGoodgameClip = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(this.basicTubeVO.hasExpandButton)
         {
            this.previewLayer = new Sprite();
            disp.addChild(this.previewLayer);
            _loc1_ = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("GridAssets");
            _loc2_ = "Preview_" + this.basicTubeVO.expandGroundPreviewId + "_" + this.basicTubeVO.buttonPosition;
            _loc4_ = BitmapClipLoaderHelper.loadBitmap(this.previewLayer,_loc1_,_loc2_,false);
            switch(this.basicTubeVO.buttonPosition)
            {
               case BasicTubeVO.POSITION_TOP:
                  this.expandButton = new ExpandButton();
                  this.expandButton.x = Constants_Basic.ISOTILESIZE_X;
                  this.expandButton.y = 0;
                  _loc5_ = -Constants_Basic.ISOTILESIZE_X / 4;
                  _loc6_ = 0;
                  break;
               case BasicTubeVO.POSITION_LEFT:
                  this.expandButton = new ExpandButton();
                  this.expandButton.scaleX = -1;
                  this.expandButton.x = Constants_Basic.ISOTILESIZE_X / 4;
                  this.expandButton.y = 0;
                  break;
               case BasicTubeVO.POSITION_RIGHT:
                  this.expandButton = new ExpandButton_2();
                  _loc3_ = world.map.grid.gridPosToPixelPos(new Point(this.basicTubeVO.getRotatedWidth(),this.basicTubeVO.getRotatedHeight()));
                  this.expandButton.x = _loc3_.x + Constants_Basic.ISOTILESIZE_Y * 1.5;
                  this.expandButton.y = _loc3_.y;
                  _loc5_ = Constants_Basic.ISOTILESIZE_X / 2;
                  _loc6_ = -Constants_Basic.ISOTILESIZE_Y / 2;
                  break;
               case BasicTubeVO.POSITION_BOTTOM:
                  this.expandButton = new ExpandButton_2();
                  this.expandButton.scaleX = -1;
                  _loc3_ = world.map.grid.gridPosToPixelPos(new Point(this.basicTubeVO.getRotatedWidth(),this.basicTubeVO.getRotatedHeight()));
                  this.expandButton.x = _loc3_.x + Constants_Basic.ISOTILESIZE_Y / 2;
                  this.expandButton.y = _loc3_.y - Constants_Basic.ISOTILESIZE_Y / 2;
                  _loc5_ = 0;
                  _loc6_ = 0;
            }
            _loc4_.x = this.expandButton.x + _loc5_;
            _loc4_.y = this.expandButton.y + _loc6_;
            this.premiumButton = new PremiumButtonModel(this.expandButton.btn_premium);
            disp.addChild(this.expandButton);
            this.showExpandButtons((world as GalaxyIsoWorld).worldState);
         }
         this.addMouseListener();
      }
      
      public function showExpandButtons(param1:int) : void
      {
         if(!this.expandButton)
         {
            return;
         }
         this.premiumButton.setCostToButton();
         if(this.basicTubeVO.buttonPosition == BasicTubeVO.POSITION_LEFT || this.basicTubeVO.buttonPosition == BasicTubeVO.POSITION_BOTTOM)
         {
            this.expandButton.btn_premium.specialIconHolder.scaleX = -1;
            this.expandButton.btn_premium.specialIconHolder.x = -25;
         }
         switch(param1)
         {
            case GalaxyIsoWorld.WORLDSTATE_RUN:
               this.expandButton.visible = false;
               this.previewLayer.visible = false;
               break;
            case GalaxyIsoWorld.WORLDSTATE_DECOMODE:
               this.expandButton.visible = true;
               this.previewLayer.visible = false;
               if(GalaxyModel.tutorialData.active)
               {
                  this.expandButton.btn_premium.enableButton = false;
                  this.expandButton.btn_normal.enableButton = false;
                  if(GalaxyModel.tutorialData.currentStep is ExpandGroundTutorialStep)
                  {
                     this.layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.expandButton.btn_normal);
                     this.layoutManager.tutorialLayoutElementsManager.spotOnElement(this.expandButton.btn_normal);
                     this.expandButton.btn_normal.enableButton = true;
                  }
                  break;
               }
               this.expandButton.btn_premium.enableButton = true;
               this.expandButton.btn_normal.enableButton = this.basicTubeVO.userHasLevelForBuyNormal;
         }
      }
      
      override protected function onMouseDown(param1:MouseEvent) : void
      {
         if(param1.target != BasicButton || !param1.target.enabled)
         {
            return;
         }
         super.onMouseDown(param1);
      }
      
      override protected function onMouseUp(param1:MouseEvent) : void
      {
         var _loc2_:GalaxyUseAdditionalPremiumDialogProperties = null;
         if(param1.target is ExpandArrow_Normal || param1.target is ExpandArrow_Premium || param1.target is ExpandArrow_Normal_2 || param1.target is ExpandArrow_Premium_2)
         {
            if(!param1.target.enabled || world.mouse.isWorldDragging || Boolean(world.mouse.iDragObject))
            {
               return;
            }
            if((param1.target is ExpandArrow_Premium || param1.target is ExpandArrow_Premium_2) && this.basicTubeVO.userHasLevelForBuyPremium)
            {
               this.basicTubeVO.currencyType = this.CURRENCY_TYPE_PREMIUM;
               if(this.basicTubeVO.userHasC2ForBuy)
               {
                  this.doExpansion(UseAdditionalPremiumEnum.DontUse,UseInstantEnum.Use);
               }
               else
               {
                  this.layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,BasicController.getInstance().onClickMoreMoney,null,null,GenericTextIds.BUTTON_OKAY,GenericTextIds.BUTTON_NO));
               }
            }
            if((param1.target is ExpandArrow_Normal || param1.target is ExpandArrow_Normal_2) && this.basicTubeVO.userHasLevelForBuyNormal && this.basicTubeVO.userHasResourcesForBuy)
            {
               this.basicTubeVO.currencyType = this.CURRENCY_TYPE_RESOURCE;
               this.doExpansion(UseAdditionalPremiumEnum.DontUse,UseInstantEnum.DontUse);
            }
            else if((param1.target is ExpandArrow_Normal || param1.target is ExpandArrow_Normal_2) && this.basicTubeVO.userHasLevelForBuyNormal && !this.basicTubeVO.userHasResourcesForBuy)
            {
               if(!param1.target.enabled || world.mouse.isWorldDragging || Boolean(world.mouse.iDragObject))
               {
                  return;
               }
               _loc2_ = new GalaxyUseAdditionalPremiumDialogProperties();
               _loc2_.shopComponent = GalaxyModel.expansionData.getExpansionCostByExpansionAmount(GalaxyModel.stationData.expansionAmount);
               _loc2_.instant = UseInstantEnum.DontUse;
               _loc2_.useAdditionalPremium = UseAdditionalPremiumEnum.Use;
               _loc2_.functionConfirm = this.doExpansion;
               _loc2_.basePremium = 0;
               this.layoutManager.showDialog(GalaxyNotEnoughResourcesDialog.NAME,_loc2_);
            }
         }
      }
      
      private function doExpansion(param1:UseAdditionalPremiumEnum, param2:UseInstantEnum) : void
      {
         this.expandButton.btn_premium.enableButton = false;
         this.expandButton.btn_normal.enableButton = false;
         this.basicTubeVO.currencyType = param2.bool ? this.CURRENCY_TYPE_PREMIUM : this.CURRENCY_TYPE_RESOURCE;
         this.basicTubeVO.useAdditionalPremium = param1;
         (world as IsoWorld).isoBuyExpansionSignal.signal(vo);
      }
      
      protected function addMouseListener() : void
      {
         if(disp)
         {
            disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            disp.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
            disp.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
            disp.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         }
      }
      
      override public function remove() : void
      {
         disp.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         disp.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         disp.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         if(objectContainer)
         {
            objectContainer.dispose();
         }
         removeEventListener();
         this.basicTubeVO.destroy();
         removeMouseHandler();
         removeAllAdditionalClips();
         if(this.premiumButton)
         {
            this.premiumButton.destroy();
         }
         super.remove();
      }
      
      override protected function onRollOut(param1:MouseEvent) : void
      {
      }
      
      override protected function onRollOver(param1:MouseEvent) : void
      {
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:GalaxyTooltipVO = null;
         _loc2_ = new GalaxyTooltipVO();
         _loc2_.staticOffset = new Point(0,-20);
         var _loc3_:GalaxyAdvancedExpansionTooltipProperties = new GalaxyAdvancedExpansionTooltipProperties();
         _loc2_.advancedTooltipProperties = _loc3_;
         if(param1.target is ExpandArrow_Premium || param1.target is ExpandArrow_Premium_2)
         {
            if(!GalaxyModel.tutorialData.active && this.basicTubeVO.userHasLevelForBuyPremium || GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStepId >= Constants_Tutorial.STEP_EXPAND_GROUND)
            {
               _loc3_.isUseable = true;
            }
            else
            {
               _loc3_.isUseable = false;
               _loc3_.neededLevel = Math.max(Constants_Tutorial.UPGRADE_NORMAL_FROM_LEVEL,GalaxyModel.expansionData.getNeededLevelForExpansionAmount(GalaxyModel.stationData.expansionAmount));
            }
            this.previewLayer.visible = true;
            _loc2_.advancedTooltipID = GalaxyAdvancedExpansionPremiumTooltip.NAME;
            this.layoutManager.tooltipManager.showAdvancedTooltip(_loc2_,param1.target as DisplayObject);
         }
         if(param1.target is ExpandArrow_Normal || param1.target is ExpandArrow_Normal_2)
         {
            if(!GalaxyModel.tutorialData.active && this.basicTubeVO.userHasLevelForBuyNormal || GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStepId >= Constants_Tutorial.STEP_EXPAND_GROUND)
            {
               _loc3_.isUseable = true;
            }
            else
            {
               _loc3_.isUseable = false;
               _loc3_.neededLevel = Math.max(Constants_Tutorial.UPGRADE_NORMAL_FROM_LEVEL,GalaxyModel.expansionData.getNeededLevelForExpansionAmount(GalaxyModel.stationData.expansionAmount));
            }
            this.previewLayer.visible = true;
            _loc2_.advancedTooltipID = GalaxyAdvancedExpansionNormalTooltip.NAME;
            this.layoutManager.tooltipManager.showAdvancedTooltip(_loc2_,param1.target as DisplayObject);
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         if(param1.target is ExpandArrow_Normal || param1.target is ExpandArrow_Premium || param1.target is ExpandArrow_Normal_2 || param1.target is ExpandArrow_Premium_2)
         {
            this.previewLayer.visible = false;
            this.layoutManager.tooltipManager.hideAdvancedTooltip();
         }
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      public function get basicTubeVO() : BasicTubeVO
      {
         return vo as BasicTubeVO;
      }
   }
}

