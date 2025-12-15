package com.goodgamestudios.galaxy.view.ingameuicomponents.iso
{
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_Storage;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.UpgradeHqBuildingToLevel2;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.UpgradeTitanResourceBuildingToLevel2;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.BasicIngameUIComponent;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.BasicRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.BoosterRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.DecorationRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.DefenceRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.HqRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.IRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.PopulationProductionRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.PortalRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.ResourceProductionRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.ResourceStorageRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.ShipyardRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.SpaceportRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.TechRingMenuState;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states.UnitStorageRingMenuState;
   import com.goodgamestudios.galaxy.world.objects.IIngameUICapable;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ProductionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.StorageComponent;
   import com.goodgamestudios.galaxy.world.vo.component.UpgradeComponent;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.utils.DictionaryUtil;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import com.gskinner.motion.easing.Sine;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;
   
   public class RingMenuBuilding extends BasicIngameUIComponent
   {
      
      public static const NAME:String = "RingMenuBuilding";
      
      private var _initByUpdate:Boolean = false;
      
      public var currentBuildingObjectID:Object;
      
      private var progressBarHandler:RingMenuProgressBarHandler;
      
      private var stateDict:Dictionary;
      
      private var state:IRingMenuState;
      
      private var premiumRepairButton:PremiumButtonModel;
      
      private var premiumInstantButton:PremiumButtonModel;
      
      public function RingMenuBuilding(param1:MovieClip)
      {
         super(param1);
         this.stateDict = new Dictionary();
         this.stateDict[GalaxyWorldObjectCreator.TYPE_BASIC] = BasicRingMenuState;
         this.stateDict[GalaxyWorldObjectCreator.TYPE_DECORATION] = DecorationRingMenuState;
         this.stateDict[GalaxyWorldObjectCreator.TYPE_BOOSTER] = BoosterRingMenuState;
         this.stateDict[GalaxyWorldObjectCreator.TYPE_DEFENSE] = DefenceRingMenuState;
         this.stateDict[GalaxyWorldObjectCreator.NAME_HQ] = HqRingMenuState;
         this.stateDict[GalaxyWorldObjectCreator.NAME_TECH] = TechRingMenuState;
         this.stateDict[GalaxyWorldObjectCreator.NAME_SPACEPORT] = SpaceportRingMenuState;
         this.stateDict[GalaxyWorldObjectCreator.NAME_SHIPYARD] = ShipyardRingMenuState;
         this.stateDict[GalaxyWorldObjectCreator.NAME_PORTAL] = PortalRingMenuState;
         this.stateDict[Constants_Storage.UNIT + StorageComponent.TYPE] = UnitStorageRingMenuState;
         this.stateDict[Constants_Storage.RESOURCE + StorageComponent.TYPE] = ResourceStorageRingMenuState;
         this.stateDict[Constants_Resources.POPULATION + ProductionComponent.TYPE] = PopulationProductionRingMenuState;
         this.stateDict[Constants_Storage.RESOURCE + ProductionComponent.TYPE] = ResourceProductionRingMenuState;
         this.progressBarHandler = new RingMenuProgressBarHandler(this.ringMenu.progressInfo);
         isPermanent = true;
         this.premiumRepairButton = new PremiumButtonModel(this.ringMenu.btn_repair);
         this.premiumInstantButton = new PremiumButtonModel(this.ringMenu.btn_instantBuild);
         this.premiumRepairButton.setCostToButton();
         this.premiumInstantButton.setCostToButton();
      }
      
      public static function onTutorialOpen() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorialOpen);
      }
      
      override public function set target(param1:IIngameUICapable) : void
      {
         if(this.targetBuilding)
         {
            this.hide();
         }
         if(Boolean(_target) && !_target.hasRingMenu)
         {
            _target.hasRingMenu = false;
         }
         if(!param1)
         {
            this.hide();
            return;
         }
         _target = param1;
         this.targetBuilding.hasRingMenu = true;
         super.updateMenuPosition();
         this.setState(this.targetBuilding.ringMenuState);
         this.initComponent();
      }
      
      public function setState(param1:String) : void
      {
         if(this.state != null)
         {
            this.destroyState();
         }
         if(DictionaryUtil.containsKey(this.stateDict,param1))
         {
            this.state = new this.stateDict[param1]();
            this.state.init(this);
            return;
         }
         throw new Error("STATE UNKNOWN " + param1);
      }
      
      private function destroyState() : void
      {
         this.state.destroy();
      }
      
      override public function show() : void
      {
         if(layoutManager.screensLocked)
         {
            this.hide();
            return;
         }
         this.hideInfoTexts();
         this.progressBarHandler.init(this.targetBuilding.getVisualVO() as GalaxyWorldObjectVO);
         this.progressBarHandler.show();
         this.currentBuildingObjectID = 0;
         this.targetBuilding.stopAllAnimations();
         this.updateMenuPosition();
      }
      
      override public function hide() : void
      {
         if(this.targetBuilding)
         {
            this.targetBuilding.hasRingMenu = false;
            this.targetBuilding.executeUpdate(getTimer());
            this.targetBuilding.buildingVO.updateValuesFromServerSignal.remove(this.onTargetDataChange);
            if(GalaxyModel.gfxData.animationActive)
            {
               this.targetBuilding.startAllAnimations();
            }
            if(GalaxyModel.tutorialData.active)
            {
               layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
            }
            this.hideInfoTexts();
            this.progressBarHandler.destroy();
         }
         super.hide();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumInstantButton.destroy();
         this.premiumRepairButton.destroy();
      }
      
      override protected function updateMenuPosition() : void
      {
         if(!hasTargetToShowComponent)
         {
            this.hide();
            return;
         }
         super.updateMenuPosition();
         if(!isVisible())
         {
            this.showTweenedMenu();
         }
      }
      
      private function showTweenedMenu() : void
      {
         super.show();
         this.ringMenu.bg.rotationZ = -20;
         this.ringMenu.alpha = this.ringMenu.scaleX = this.ringMenu.scaleY = 0.7;
         GTweener.removeTweens(this.ringMenu.bg);
         GTweener.removeTweens(this.ringMenu);
         GTweener.to(this.ringMenu,0.2,{
            "alpha":1,
            "scaleX":1,
            "scaleY":1
         },{
            "ease":Sine.easeIn,
            "onComplete":this.onCompleteTween
         });
         GTweener.to(this.ringMenu.bg,0.1,{"rotationZ":0},{
            "ease":Sine.easeIn,
            "delay":0.2
         });
      }
      
      private function onCompleteTween(param1:GTween) : void
      {
         if(Boolean(this.targetBuilding) && GalaxyModel.tutorialData.active)
         {
            if(GalaxyModel.tutorialData.currentStep.toCreateElementWodId == this.targetBuilding.wodId)
            {
               if(GalaxyModel.tutorialData.currentStep is UpgradeHqBuildingToLevel2 || GalaxyModel.tutorialData.currentStep is UpgradeTitanResourceBuildingToLevel2)
               {
                  if(this.targetBuilding.build.isBuilded && !this.targetBuilding.build.inBuildProgress)
                  {
                     layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.ringMenu.btn_upgradeBuilding);
                     if(GalaxyModel.tutorialData.currentStep is UpgradeHqBuildingToLevel2)
                     {
                        layoutManager.tutorialLayoutElementsManager.spotOnElement(this.ringMenu.btn_upgradeBuilding);
                     }
                     onTutorialOpen();
                  }
               }
            }
            else
            {
               GalaxyModel.tutorialData.currentStep.resetSubSteps();
            }
         }
      }
      
      override protected function initComponent() : void
      {
         var _loc1_:Timer = null;
         if(!hasTargetToShowComponent)
         {
            this.hide();
            return;
         }
         this.targetBuilding.buildingVO.updateValuesFromServerSignal.add(this.onTargetDataChange);
         this.state.initComponent();
         if(this._initByUpdate)
         {
            _loc1_ = new Timer(1000,1);
            _loc1_.addEventListener(TimerEvent.TIMER,this.onUpdateTimer);
            _loc1_.start();
            this._initByUpdate = false;
         }
      }
      
      private function showRepairInfoText() : void
      {
         textfieldManager.setText(this.ringMenu.mc_costs.icon_premim_costs.txt_amount,String(GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.BUILDING_REPAIR_PREMIUM)));
         this.ringMenu.mc_costs.visible = true;
         this.showInfoText(Constants_XML_Ids.RINGMENU_TT_BUILDING_PREMIUM_REPAIR);
      }
      
      private function showInstantBuildInfoText() : void
      {
         this.ringMenu.mc_costs.visible = true;
         textfieldManager.setText(this.ringMenu.mc_costs.icon_premim_costs.txt_amount,String(GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.calcPremiumForTimeInSeconds(this.targetBuilding.build.progressTimeLeftInSeconds,GalaxyModel.userData.userXP))));
         this.showInfoText(Constants_XML_Ids.RINGMENU_TT_BUILDING_PREMIUM_COMPLETE);
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
         this.hideInfoTexts();
         switch(param1.target)
         {
            case this.ringMenu.btn_instantBuild:
               this.showInstantBuildInfoText();
               break;
            case this.ringMenu.btn_repair:
            case this.ringMenu.btn_repair_all:
               this.showRepairInfoText();
               break;
            default:
               if(param1.target is BasicButton && Boolean(param1.target.textId))
               {
                  this.showInfoText(param1.target.textId);
               }
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         this.hideInfoTexts();
         this.resetRing();
      }
      
      override protected function onMouseUp(param1:MouseEvent) : void
      {
         if(this.targetBuilding)
         {
            this.targetBuilding.stopDrag();
         }
         layoutManager.isoScreen.isoWorld.mouse.isWorldDragging = false;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(!(param1.target is BasicButton) || !(param1.target as BasicButton).enabled)
         {
            return;
         }
         this.currentBuildingObjectID = this.targetBuilding.objectID;
         super.onClick(param1);
      }
      
      private function hideInfoTexts() : void
      {
         this.ringMenu.mc_infoText.visible = false;
         this.ringMenu.mc_costs.visible = false;
      }
      
      private function resetRing() : void
      {
         this.progressBarHandler.show();
      }
      
      private function showInfoText(param1:String) : void
      {
         textfieldManager.saveAndSetText(this.ringMenu.mc_infoText.txt_info,param1);
         this.ringMenu.mc_infoText.visible = true;
         this.progressBarHandler.hide();
      }
      
      private function onTargetDataChange(param1:VisualVO) : void
      {
         this._initByUpdate = true;
         this.initComponent();
      }
      
      private function onUpdateTimer(param1:Event) : void
      {
         param1.target.removeEventListener(TimerEvent.TIMER,this.onUpdateTimer);
         if(disp.visible)
         {
            this.initComponent();
         }
      }
      
      public function get isBuildingUpgradeAble() : Boolean
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc1_:UpgradeComponent = this.targetBuilding.buildingVO.getComponent(UpgradeComponent.TYPE) as UpgradeComponent;
         if(_loc1_)
         {
            _loc2_ = _loc1_.upgradeVO;
         }
         return !(!_loc2_ || this.targetBuilding.build.inBuildProgress || this.targetBuilding.build.inStop);
      }
      
      public function get targetBuilding() : BasicBuilding
      {
         return _target as BasicBuilding;
      }
      
      protected function get ringMenu() : RingMenu_Building
      {
         return disp as RingMenu_Building;
      }
      
      public function get initByUpdate() : Boolean
      {
         return this._initByUpdate;
      }
   }
}

