package com.goodgamestudios.galaxy.view.dialogs.portalwarp
{
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.portalwarp.PortalWarpVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyPortalLoaderComponent
   {
      
      public static const BIG_RADIUS_STYLE:int = 1;
      
      public static const SMALL_RADIUS_STYLE:int = 2;
      
      private const NUM_WARPS:int = 3;
      
      private const WARP_BAR_START_RADIAN:Number = 3.6302848441482056;
      
      private const WARP_BAR_RADIAN_LENGTH:Number = -1.3264502315156903;
      
      private const WARP_BAR_DIST:Number = -0.06981317007977318;
      
      private const FULL_COLOR:uint = 6286777;
      
      private const MID_COLOR:uint = 16367146;
      
      private const LOW_COLOR:uint = 16711767;
      
      private const FULL_MIN_LIMIT:Number = 1;
      
      private const MID_MIN_LIMIT:Number = 0.5;
      
      private const INNER_RADIUS_SMALL:Number = 30;
      
      private const OUTER_RADIUS_SMALL:Number = 35;
      
      private const INNER_RADIUS_BIG:Number = 54;
      
      private const OUTER_RADIUS_BIG:Number = 63;
      
      private const RADIAN_STEP:Number = -Math.PI / 180;
      
      private var innerRadius:Number;
      
      private var outerRadius:Number;
      
      private var warpBarSprite:Sprite;
      
      private var _enabled:Boolean = true;
      
      private var _disp:MovieClip;
      
      public function GalaxyPortalLoaderComponent(param1:MovieClip)
      {
         super();
         this._disp = param1;
         this.warpBarSprite = new Sprite();
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this._enabled = param1;
         this.centerPointMC.useHandCursor = this.centerPointMC.buttonMode = this._enabled;
      }
      
      public function show() : void
      {
         this.initBars();
         this.addEventsOnShow();
      }
      
      private function addEventsOnShow() : void
      {
         GalaxyModel.portalWarpData.warpsProgressedSignal.add(this.onWarpProgress);
         this.centerPointMC.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.centerPointMC.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         this.centerPointMC.addEventListener(MouseEvent.CLICK,this.onOpenWarpDialog,false,0,true);
      }
      
      public function hide() : void
      {
         GoodgameMovieClip(this.centerPointMC).clear();
         this.removeEventsOnHide();
      }
      
      private function removeEventsOnHide() : void
      {
         GalaxyModel.portalWarpData.warpsProgressedSignal.remove(this.onWarpProgress);
         this.centerPointMC.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.centerPointMC.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         this.centerPointMC.removeEventListener(MouseEvent.CLICK,this.onOpenWarpDialog);
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               this.layoutManager.tooltipManager.hide();
            }
            return;
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               this.layoutManager.tooltipManager.show(param1.target.toolTipText,param1.target as DisplayObject);
            }
            return;
         }
      }
      
      private function initBars() : void
      {
         GoodgameMovieClip(this.centerPointMC).clear();
         this.warpBarSprite.graphics.clear();
         this.centerPointMC.addChild(this.warpBarSprite);
         this.centerPointMC.mouseChildren = false;
         this.centerPointMC.toolTipText = Constants_XML_Ids.TERMS_PORTALWARP;
         this.centerPointMC.useHandCursor = this.centerPointMC.buttonMode = this._enabled;
         this.drawProgress();
      }
      
      protected function onOpenWarpDialog(param1:MouseEvent) : void
      {
         if(!this._enabled)
         {
            return;
         }
         this.layoutManager.hideAllDialogs();
         this.layoutManager.showDialog(GalaxyPortalWarpMainDialog.NAME);
      }
      
      private function drawProgress() : void
      {
         var _loc2_:PortalWarpVO = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:uint = 0;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         var _loc1_:Vector.<PortalWarpVO> = GalaxyModel.portalWarpData.warpList;
         if(!_loc1_ || _loc1_.length == 0)
         {
            return;
         }
         this.warpBarSprite.graphics.clear();
         _loc7_ = 0;
         while(_loc7_ < 3)
         {
            _loc2_ = _loc1_[_loc7_];
            _loc3_ = this.WARP_BAR_START_RADIAN + (this.WARP_BAR_RADIAN_LENGTH + this.WARP_BAR_DIST) * _loc7_;
            _loc4_ = _loc3_ + this.WARP_BAR_RADIAN_LENGTH;
            _loc5_ = this.getColor(_loc2_.progress);
            _loc6_ = 0.5;
            this.drawItem(_loc3_,_loc4_,_loc5_,_loc6_);
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < 3)
         {
            _loc2_ = _loc1_[_loc7_];
            _loc3_ = this.WARP_BAR_START_RADIAN + (this.WARP_BAR_RADIAN_LENGTH + this.WARP_BAR_DIST) * _loc7_;
            _loc4_ = _loc3_ + _loc2_.progress * this.WARP_BAR_RADIAN_LENGTH;
            _loc5_ = this.getColor(_loc2_.progress);
            _loc6_ = 1;
            this.drawItem(_loc3_,_loc4_,_loc5_,_loc6_);
            _loc7_++;
         }
      }
      
      private function drawItem(param1:Number, param2:Number, param3:uint, param4:Number) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         _loc7_ = this.innerRadius;
         _loc5_ = Math.cos(param1) * _loc7_;
         _loc6_ = -Math.sin(param1) * _loc7_;
         this.warpBarSprite.graphics.moveTo(_loc5_,_loc6_);
         this.warpBarSprite.graphics.beginFill(param3,param4);
         _loc8_ = param1;
         while(_loc8_ >= param2)
         {
            _loc5_ = Math.cos(_loc8_) * _loc7_;
            _loc6_ = -Math.sin(_loc8_) * _loc7_;
            this.warpBarSprite.graphics.lineTo(_loc5_,_loc6_);
            _loc8_ += this.RADIAN_STEP;
         }
         _loc7_ = this.outerRadius;
         _loc8_ = param2;
         while(_loc8_ <= param1)
         {
            _loc5_ = Math.cos(_loc8_) * _loc7_;
            _loc6_ = -Math.sin(_loc8_) * _loc7_;
            this.warpBarSprite.graphics.lineTo(_loc5_,_loc6_);
            _loc8_ -= this.RADIAN_STEP;
         }
         _loc7_ = this.innerRadius;
         _loc5_ = Math.cos(param1) * _loc7_;
         _loc6_ = -Math.sin(param1) * _loc7_;
         this.warpBarSprite.graphics.lineTo(_loc5_,_loc6_);
         this.warpBarSprite.graphics.endFill();
      }
      
      private function getColor(param1:Number) : uint
      {
         if(param1 >= this.FULL_MIN_LIMIT)
         {
            return this.FULL_COLOR;
         }
         if(param1 >= this.MID_MIN_LIMIT)
         {
            return this.MID_COLOR;
         }
         return this.LOW_COLOR;
      }
      
      private function onWarpProgress() : void
      {
         this.drawProgress();
      }
      
      public function set radiusSize(param1:int) : void
      {
         switch(param1)
         {
            case SMALL_RADIUS_STYLE:
               this.outerRadius = this.OUTER_RADIUS_SMALL;
               this.innerRadius = this.INNER_RADIUS_SMALL;
               break;
            case BIG_RADIUS_STYLE:
               this.outerRadius = this.OUTER_RADIUS_BIG;
               this.innerRadius = this.INNER_RADIUS_BIG;
         }
      }
      
      private function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      public function get centerPointMC() : MovieClip
      {
         return this._disp.warp_holder;
      }
   }
}

