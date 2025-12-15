package com.goodgamestudios.galaxy.model.components.ingameevents.proxy
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_IngameEvents;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.controller.commandVO.ingameevents.C2SIngameEventWrackedCarrierConfirm;
   import com.goodgamestudios.galaxy.controller.serverCommands.ingameevents.IEWCCommand;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IBaseIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IIsoIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.vo.WrackedCargoShipIngameEventVO;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.GalaxyIngameEventDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.wreckedcargoship.GalaxyEventWreckedCargoShipDialog;
   import com.goodgamestudios.galaxy.world.objects.tube.MainTube;
   import com.goodgamestudios.galaxy.world.objects.tube.basic.BasicTube;
   import com.goodgamestudios.galaxy.world.tubesystem.GalaxyTubeSystem;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.InteractiveAnimationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.MovementComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SpeedComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.geom.Point;
   
   public class WreckedCargoshipIngameEventProxy extends BaseIngameEventProxy implements IIsoIngameEventProxy, IBaseIngameEventProxy
   {
      
      private var _step:int;
      
      private var _premiumCosts:Number;
      
      public function WreckedCargoshipIngameEventProxy()
      {
         super();
         baseEventVO = new WrackedCargoShipIngameEventVO();
      }
      
      public function setup() : void
      {
         layoutManager.uiComponentCreator.addElement(GalaxyEventWreckedCargoShipDialog.NAME,GalaxyEventWreckedCargoShipDialog,EventWrackedCargoShip);
         BasicController.commandDict[Constants_SFCommands.S2C_INGAMEEVENT_WRACKEDCARRIER_CONFIRM] = new IEWCCommand();
      }
      
      public function parseSpecificEventData(param1:Object) : void
      {
         _isActive = parseInt(param1.A) == 1;
         _isDone = parseInt(param1.D) == 1;
         if(param1.C)
         {
            this.parseWreckData(param1.C);
         }
      }
      
      private function parseWreckData(param1:Object) : void
      {
         parseReward(param1.R);
         this._premiumCosts = param1.PC;
         if(this._premiumCosts > 0)
         {
            this._step = 1;
         }
         else
         {
            this._step = 0;
         }
      }
      
      public function createEventObjectVO() : void
      {
         var _loc2_:Point = null;
         var _loc4_:BasicTube = null;
         var _loc6_:Point = null;
         var _loc7_:int = 0;
         var _loc1_:Vector.<Point> = new Vector.<Point>();
         var _loc3_:Array = layoutManager.isoScreen.isoWorld.objectCollection.getObjectsByGroup("Tube");
         var _loc5_:int = 10;
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_ is MainTube)
            {
               _loc1_.push(_loc4_.basicTubeVO.isoPos);
            }
         }
         _loc1_.sort(Array.CASEINSENSITIVE);
         _loc7_ = 0;
         while(_loc7_ < _loc1_.length)
         {
            if(_loc1_[_loc7_].x > GalaxyTubeSystem.VERTICAL_HQ_TUBE_X)
            {
               _loc6_ = _loc1_[_loc7_];
               break;
            }
            _loc7_++;
         }
         _loc2_ = _loc1_[_loc1_.length - 1];
         this.ingameEventVO.isoObjectVO = new GalaxyWorldObjectVO();
         this.ingameEventVO.isoObjectVO.objectID = Constants_IngameEvents.EVENT_WRACKEDSHIP_ISO_OBJECT_ID_EVENT;
         this.ingameEventVO.isoObjectVO.width = 1;
         this.ingameEventVO.isoObjectVO.height = 1;
         this.ingameEventVO.isoObjectVO.isoPos = _loc2_;
         var _loc8_:MovementComponent = new MovementComponent();
         _loc8_.x = _loc2_.x + _loc5_;
         _loc8_.y = _loc2_.y;
         _loc8_.targetPosition = _loc6_;
         this.ingameEventVO.isoObjectVO.addComponent(_loc8_);
         var _loc9_:SpeedComponent = new SpeedComponent();
         _loc9_.speed = 30;
         this.ingameEventVO.isoObjectVO.addComponent(_loc9_);
         var _loc10_:InteractiveAnimationComponent = new InteractiveAnimationComponent();
         _loc10_.isInteractive = true;
         _loc10_.frameRate = Constants_Basic.FRAME_RATE;
         this.ingameEventVO.isoObjectVO.addComponent(_loc10_);
         var _loc11_:StringComponent = new StringComponent();
         this.ingameEventVO.isoObjectVO.type = _loc11_.objectType = GalaxyWorldObjectCreator.GROUP_UNIT;
         this.ingameEventVO.isoObjectVO.name = _loc11_.objectName = "WrackedCargoShip";
         this.ingameEventVO.isoObjectVO.group = _loc11_.objectGroup = GalaxyWorldObjectCreator.GROUP_UNIT;
         this.ingameEventVO.isoObjectVO.addComponent(_loc11_);
      }
      
      public function get isVisibleInOutposts() : Boolean
      {
         return false;
      }
      
      public function get isVisibleInOtherStations() : Boolean
      {
         return false;
      }
      
      public function showEventDialog() : void
      {
         layoutManager.showDialog(GalaxyEventWreckedCargoShipDialog.NAME,new GalaxyIngameEventDialogProperties(this));
      }
      
      public function update(param1:Number) : void
      {
      }
      
      public function showEventPanel() : void
      {
      }
      
      override public function get dialogName() : String
      {
         return GalaxyEventWreckedCargoShipDialog.NAME;
      }
      
      public function get isStaticObject() : Boolean
      {
         return false;
      }
      
      public function get eventObjectVO() : GalaxyWorldObjectVO
      {
         return this.ingameEventVO.isoObjectVO;
      }
      
      public function removeEventObjectVO() : void
      {
         if(layoutManager.isoScreen && layoutManager.isoScreen.isoWorld && Boolean(this.ingameEventVO.isoObjectVO))
         {
            layoutManager.isoScreen.isoWorld.removeObjectByID(this.ingameEventVO.isoObjectVO.objectID);
         }
      }
      
      public function get ingameEventVO() : WrackedCargoShipIngameEventVO
      {
         return baseEventVO as WrackedCargoShipIngameEventVO;
      }
      
      public function get step() : int
      {
         return this._step;
      }
      
      public function set step(param1:int) : void
      {
         this._step = param1;
      }
      
      public function sendConfirm(param1:Boolean = true) : void
      {
         var _loc2_:Object = {"C":param1};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SIngameEventWrackedCarrierConfirm(_loc2_));
      }
      
      public function get premiumCosts() : Number
      {
         return this._premiumCosts;
      }
      
      public function set premiumCosts(param1:Number) : void
      {
         this._premiumCosts = param1;
      }
   }
}

