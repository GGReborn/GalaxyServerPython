package com.goodgamestudios.galaxy.world.objects.unit.unit
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IBaseIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.WreckedCargoshipIngameEventProxy;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.getTimer;
   
   public class WrackedCargoShipUnitUnit extends BasicUnit
   {
      
      private var startTime:Number;
      
      private var started:Boolean = false;
      
      private var _currentPosition:Point;
      
      private var _currentAngel:Number;
      
      private const RIGHT_DIRECTION_ANGEL:int = 0;
      
      private const LEFT_DIRECTION_ANGEL:Number = 3.141592653589793;
      
      public function WrackedCargoShipUnitUnit()
      {
         super();
      }
      
      private function createStartTime() : void
      {
         this.startTime = getTimer();
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         if(param1 >= this.startTime)
         {
            if(!this.started)
            {
               this.doStart();
            }
            this.started = true;
         }
         super.executeUpdate(param1);
      }
      
      override protected function initVisualRep() : void
      {
         if(!disp)
         {
            disp = new Sprite();
         }
         addObjectContainer();
         initLayer();
         addStaticIconLayer();
         this.loadObjectClip();
         this.createHitArea();
         addMouseHandler();
         addEventListener();
      }
      
      override protected function loadObjectClip() : void
      {
         var _loc1_:String = getObjectClipClassName;
         var _loc2_:String = getObjectClipAssetFileUrl;
         var _loc3_:GoodgameDisplayObjectClipExternal = new GoodgameDisplayObjectClipExternal(_loc1_,_loc2_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_LOW);
         objectClip = _loc3_;
         _loc3_.isInteractive = interactiveAnimation.isInteractive;
         objectContainer.addItem(_loc3_);
         if(_loc3_.isLoaded)
         {
            this.onDisplayObjectLoaded(_loc3_);
         }
         else
         {
            _loc3_.clipLoaded.addOnce(this.onDisplayObjectLoaded);
         }
         this.createStartTime();
      }
      
      private function onDisplayObjectLoaded(param1:IGoodgameClip) : void
      {
         worldObjectVO.wasOnMap = true;
         addAdditionalClips();
         refreshBounds();
         animationActive = true;
         _startBounds = objectContainer.asDisplayObject().getBounds(disp);
         disp.visible = true;
         rotateUnitToTarget();
         disp.mouseChildren = disp.mouseEnabled = true;
         objectContainer.x += 40;
         objectContainer.y += 15;
         GoodgameTextFieldManager.getInstance().saveAndSetText(this.ship.left.mc_info.txt_title,Constants_XML_Ids.WRACKEDCARGOSHIP_TT_TITLE_ISO_CARRIER);
         GoodgameTextFieldManager.getInstance().saveAndSetText(this.ship.left.mc_info.txt_copy,Constants_XML_Ids.WRACKEDCARGOSHIP_TT_COPY_ISO_CARRIER);
         GoodgameTextFieldManager.getInstance().saveAndSetText(this.ship.right.mc_info.txt_title,Constants_XML_Ids.WRACKEDCARGOSHIP_TT_TITLE_ISO_CARRIER);
         GoodgameTextFieldManager.getInstance().saveAndSetText(this.ship.right.mc_info.txt_copy,Constants_XML_Ids.WRACKEDCARGOSHIP_TT_COPY_ISO_CARRIER);
         this.hideTooltip();
      }
      
      override protected function createHitArea() : void
      {
         hitArea = new Sprite();
         hitArea.graphics.beginFill(16711680,0);
         hitArea.graphics.drawEllipse(0,0,world.map.grid.tileW * 4,world.map.grid.tileH * 2);
         hitArea.graphics.endFill();
         hitArea.mouseChildren = hitArea.mouseEnabled = interactiveAnimation.isInteractive;
         disp.addChild(hitArea);
         disp.setChildIndex(hitArea,disp.numChildren - 1);
         this.setHitAreaPosition();
      }
      
      private function setHitAreaPosition() : void
      {
         if(hitArea)
         {
            if(this.currentAngel == this.RIGHT_DIRECTION_ANGEL)
            {
               hitArea.x = world.map.grid.tileW / 2;
               hitArea.y = 0;
            }
            else
            {
               hitArea.x = 0;
               hitArea.y = -world.map.grid.tileH / 2;
            }
         }
      }
      
      override protected function onRollOut(param1:MouseEvent) : void
      {
         super.onRollOut(param1);
         this.hideTooltip();
         resume(this.currentPosition);
      }
      
      override protected function onRollOver(param1:MouseEvent) : void
      {
         super.onRollOver(param1);
         stop();
         this.currentPosition = world.map.grid.pixelPosToGridPos(new Point(disp.x,disp.y));
         if(this.currentAngel == this.RIGHT_DIRECTION_ANGEL)
         {
            this.ship.right.mc_info.visible = true;
            this.ship.right.mc_glow.visible = true;
            this.ship.left.mc_info.visible = false;
            this.ship.left.mc_glow.visible = false;
         }
         else if(this.currentAngel == this.LEFT_DIRECTION_ANGEL)
         {
            this.ship.right.mc_info.visible = false;
            this.ship.right.mc_glow.visible = false;
            this.ship.left.mc_info.visible = true;
            this.ship.left.mc_glow.visible = true;
         }
         this.ship.right.triangle.visible = false;
         this.ship.left.triangle.visible = false;
      }
      
      private function hideTooltip() : void
      {
         this.ship.right.mc_info.visible = false;
         this.ship.right.mc_glow.visible = false;
         this.ship.left.mc_info.visible = false;
         this.ship.left.mc_glow.visible = false;
         this.ship.right.triangle.visible = true;
         this.ship.left.triangle.visible = true;
      }
      
      override protected function onMouseDown(param1:MouseEvent) : void
      {
         super.onMouseDown(param1);
         var _loc2_:IBaseIngameEventProxy = GalaxyModel.ingameEventData.getEventProxyByVO(worldObjectVO);
         (_loc2_ as WreckedCargoshipIngameEventProxy).showEventDialog();
      }
      
      private function doStart() : void
      {
         move();
      }
      
      override public function rotate(param1:Number) : void
      {
         this.currentAngel = param1;
         if(!worldObjectVO.wasOnMap || !objectClip)
         {
            return;
         }
         if(param1 == this.RIGHT_DIRECTION_ANGEL)
         {
            this.ship.left.visible = false;
            this.ship.right.visible = true;
         }
         else if(param1 == this.LEFT_DIRECTION_ANGEL)
         {
            this.ship.right.visible = false;
            this.ship.left.visible = true;
         }
         this.ship.right.mc_info.visible = false;
         this.ship.right.mc_glow.visible = false;
         this.ship.left.mc_info.visible = false;
         this.ship.left.mc_glow.visible = false;
         this.setHitAreaPosition();
      }
      
      override protected function doZsortAtMoveEnd(param1:GTween) : void
      {
         super.doZsortAtMoveEnd(param1);
         this.findTargetObject();
         move();
      }
      
      private function findTargetObject() : void
      {
         var _loc1_:Point = new Point();
         _loc1_.x = movementComponent.objectPostion.x;
         _loc1_.y = movementComponent.objectPostion.y;
         movementComponent.x = movementComponent.targetPosition.x;
         movementComponent.y = movementComponent.targetPosition.y;
         unitVO.isoPos.x = movementComponent.targetPosition.x;
         unitVO.isoPos.y = movementComponent.targetPosition.y;
         movementComponent.targetPosition = _loc1_;
      }
      
      override protected function removeEventListener() : void
      {
         var _loc1_:HealthComponent = null;
         super.removeEventListener();
         if(unitVO.composite)
         {
            _loc1_ = unitVO.getComponent(HealthComponent.TYPE) as HealthComponent;
            if(_loc1_)
            {
               _loc1_.updateHitpointsSignal.remove(onChangeHitPoints);
            }
         }
      }
      
      override public function remove() : void
      {
         GTweener.removeTweens(objectClip.asDisplayObject());
         super.remove();
      }
      
      private function get ship() : MovieClip
      {
         return (objectClip.asDisplayObject() as Sprite).getChildAt(0) as MovieClip;
      }
      
      private function get currentPosition() : Point
      {
         return this._currentPosition;
      }
      
      private function set currentPosition(param1:Point) : void
      {
         this._currentPosition = param1;
      }
      
      public function get currentAngel() : Number
      {
         return this._currentAngel;
      }
      
      public function set currentAngel(param1:Number) : void
      {
         this._currentAngel = param1;
      }
   }
}

