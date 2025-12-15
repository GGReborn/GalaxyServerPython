package com.goodgamestudios.galaxy.model.components.ingameevents.proxy
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_IngameEvents;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IBaseIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IIsoIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.ISectorMapIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.vo.GoroxExpansionIngameEventVO;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.GalaxyIngameEventDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.goroxexpansion.GalaxyEventGoroxExpansionDialog;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.goroxexpansion.GalaxyEventGoroxExpansionRewardDialog;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.InteractiveAnimationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.MovementComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   
   public class GoroxExpansionIngameEventProxy extends BaseIngameEventProxy implements ISectorMapIngameEventProxy, IIsoIngameEventProxy, IBaseIngameEventProxy
   {
      
      public function GoroxExpansionIngameEventProxy()
      {
         super();
         baseEventVO = new GoroxExpansionIngameEventVO();
      }
      
      public function setup() : void
      {
         layoutManager.uiComponentCreator.addElement(GalaxyEventGoroxExpansionDialog.NAME,GalaxyEventGoroxExpansionDialog,EventGoroxExpansion);
         layoutManager.uiComponentCreator.addElement(GalaxyEventGoroxExpansionRewardDialog.NAME,GalaxyEventGoroxExpansionRewardDialog,EventGoroxExpansionReward);
      }
      
      public function parseSpecificEventData(param1:Object) : void
      {
         this.baseID = param1.BID;
         this.level = param1.L;
         _isActive = parseInt(param1.A) == 1;
         _isDone = parseInt(param1.D) == 1;
      }
      
      public function createEventObjectVO() : void
      {
         var _loc3_:StringComponent = null;
         this.removeEventObjectVO();
         this.ingameEventVO.isoObjectVO = new GalaxyWorldObjectVO();
         this.ingameEventVO.isoObjectVO.objectID = Constants_IngameEvents.EVENT_GOROX_ISO_OBJECT_ID_EVENT;
         this.ingameEventVO.isoObjectVO.width = 2;
         this.ingameEventVO.isoObjectVO.height = 2;
         var _loc1_:MovementComponent = new MovementComponent();
         this.ingameEventVO.isoObjectVO.addComponent(_loc1_);
         var _loc2_:InteractiveAnimationComponent = new InteractiveAnimationComponent();
         _loc2_.isInteractive = true;
         _loc2_.frameRate = Constants_Basic.FRAME_RATE;
         this.ingameEventVO.isoObjectVO.addComponent(_loc2_);
         _loc3_ = new StringComponent();
         this.ingameEventVO.isoObjectVO.group = _loc3_.objectGroup = GalaxyWorldObjectCreator.GROUP_UNIT;
         this.ingameEventVO.isoObjectVO.type = _loc3_.objectType = GalaxyWorldObjectCreator.GROUP_UNIT;
         this.ingameEventVO.isoObjectVO.name = _loc3_.objectName = "EventSpyShip";
         this.ingameEventVO.isoObjectVO.addComponent(_loc3_);
         GalaxyModel.ingameEventData.isoPosCalculator.calculate(this.ingameEventVO.isoObjectVO);
      }
      
      public function showEventDialog() : void
      {
         layoutManager.showDialog(GalaxyEventGoroxExpansionDialog.NAME,new GalaxyIngameEventDialogProperties(this));
      }
      
      public function update(param1:Number) : void
      {
      }
      
      public function removeEventObjectVO() : void
      {
         if(layoutManager.isoScreen && layoutManager.isoScreen.isoWorld && Boolean(this.ingameEventVO.isoObjectVO))
         {
            layoutManager.isoScreen.isoWorld.removeObjectByID(this.ingameEventVO.isoObjectVO.objectID);
         }
      }
      
      public function get isVisibleInOtherStations() : Boolean
      {
         return false;
      }
      
      public function get isVisibleInOutposts() : Boolean
      {
         return false;
      }
      
      override public function finishEvent() : void
      {
         this.removeEventObjectVO();
         super.finishEvent();
      }
      
      override public function activateEvent() : void
      {
         super.activateEvent();
         this.baseIsVisible = true;
      }
      
      public function showEventPanel() : void
      {
      }
      
      override public function get dialogName() : String
      {
         return GalaxyEventGoroxExpansionDialog.NAME;
      }
      
      public function get isStaticObject() : Boolean
      {
         return true;
      }
      
      public function get eventObjectVO() : GalaxyWorldObjectVO
      {
         return this.ingameEventVO.isoObjectVO;
      }
      
      public function set baseID(param1:int) : void
      {
         this.ingameEventVO.baseID = param1;
      }
      
      public function get baseID() : int
      {
         return this.ingameEventVO.baseID;
      }
      
      public function set level(param1:int) : void
      {
         this.ingameEventVO.level = param1;
      }
      
      public function get level() : int
      {
         return this.ingameEventVO.level;
      }
      
      public function get baseIsVisible() : Boolean
      {
         return this.ingameEventVO.visible;
      }
      
      public function set baseIsVisible(param1:Boolean) : void
      {
         this.ingameEventVO.visible = param1;
      }
      
      public function get ingameEventVO() : GoroxExpansionIngameEventVO
      {
         return baseEventVO as GoroxExpansionIngameEventVO;
      }
   }
}

