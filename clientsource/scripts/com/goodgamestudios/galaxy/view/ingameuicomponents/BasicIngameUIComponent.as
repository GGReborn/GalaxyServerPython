package com.goodgamestudios.galaxy.view.ingameuicomponents
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.view.AnimatedFlashUIComponent;
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.components.IGalaxyViewComponent;
   import com.goodgamestudios.galaxy.world.objects.IIngameUICapable;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BasicIngameUIComponent extends AnimatedFlashUIComponent implements IGalaxyViewComponent
   {
      
      public var isPermanent:Boolean = false;
      
      protected var _target:IIngameUICapable;
      
      protected var _dispBounds:Rectangle;
      
      public function BasicIngameUIComponent(param1:MovieClip)
      {
         super(param1);
         param1.visible = false;
         this._dispBounds = param1.getBounds(null);
         this.addEventsOnInit();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
      }
      
      protected function initComponent() : void
      {
      }
      
      override public function show() : void
      {
         super.show();
         this.addEventsOnShow();
      }
      
      public function addEventsOnInit() : void
      {
      }
      
      public function addEventsOnShow() : void
      {
         disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      override public function hide() : void
      {
         this.removeEventsOnHide();
         this._target = null;
         super.hide();
      }
      
      public function removeEventsOnHide() : void
      {
         disp.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      override public function destroy() : void
      {
         this._target = null;
         super.destroy();
         this.removeEventsOnDestroy();
      }
      
      public function removeEventsOnDestroy() : void
      {
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            this.layoutManager.tooltipManager.show(param1.target.toolTipText,param1.target as DisplayObject);
            return;
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            this.layoutManager.tooltipManager.hide();
            return;
         }
      }
      
      override public function onEnterFrameUpdate() : void
      {
         super.update();
         if(!isVisible())
         {
            return;
         }
         if(!this._target)
         {
            this.hide();
            return;
         }
         if(!disp)
         {
            this._target = null;
            return;
         }
         this.updateMenuPosition();
      }
      
      protected function get hasTargetToShowComponent() : Boolean
      {
         return Boolean(this.target) && Boolean(this.target.uiDisp);
      }
      
      protected function updateMenuPosition() : void
      {
         var _loc1_:Point = this._target.uiPos;
         if(!this.worldLayer)
         {
            this.hide();
            return;
         }
         var _loc2_:BasicBuilding = this.target as BasicBuilding;
         var _loc3_:Point = this.worldLayer.localToGlobal(new Point(_loc1_.x + Constants_Basic.ISOTILESIZE_Y,_loc1_.y + 1 + _loc2_.buildingVO.height / 2 * Constants_Basic.ISOTILESIZE_Y));
         disp.x = _loc3_.x;
         disp.y = _loc3_.y;
      }
      
      public function get target() : IIngameUICapable
      {
         return this._target;
      }
      
      public function set target(param1:IIngameUICapable) : void
      {
         if(this._target == param1)
         {
            return;
         }
         this._target = param1;
         this.updateMenuPosition();
         this.initComponent();
      }
      
      protected function get worldLayer() : Sprite
      {
         return this.layoutManager.isoScreen.isoWorld.worldLayer;
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      protected function get controller() : BasicController
      {
         return BasicController.getInstance();
      }
      
      protected function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

