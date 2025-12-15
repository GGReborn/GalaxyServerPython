package com.goodgamestudios.galaxy.view.components
{
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import fl.motion.easing.Exponential;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyWorldObjectInfoComponent extends GalaxyFlashUIComponent
   {
      
      private var _infoTextId:String;
      
      private var _infoTextParams:Array;
      
      private var _scaleWidth:Number;
      
      private var _scaleHeight:Number;
      
      private var defaultWidth:Number;
      
      private var defaultHeight:Number;
      
      public function GalaxyWorldObjectInfoComponent(param1:DisplayObject)
      {
         super(param1);
         this.defaultWidth = this.uiComponent.btn_info.bg.width;
         this.defaultHeight = this.uiComponent.btn_info.bg.height;
      }
      
      override public function show() : void
      {
         super.show();
         this.uiComponent.txt_info.visible = false;
         this.uiComponent.txt_info.alpha = 0;
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.uiComponent.hit_info.addEventListener(MouseEvent.ROLL_OVER,this.onOverHit);
         this.uiComponent.hit_info.addEventListener(MouseEvent.ROLL_OUT,this.onOutHit);
      }
      
      override public function hide() : void
      {
         this.uiComponent.txt_info.visible = false;
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.uiComponent.hit_info.removeEventListener(MouseEvent.ROLL_OVER,this.onOverHit);
         this.uiComponent.hit_info.removeEventListener(MouseEvent.ROLL_OUT,this.onOutHit);
         super.removeEventsOnHide();
      }
      
      public function setInfoText(param1:String, param2:Array = null) : void
      {
         this._infoTextId = param1;
         this._infoTextParams = param2;
         textfieldManager.saveAndSetText(this.uiComponent.txt_info,this._infoTextId,this._infoTextParams);
      }
      
      protected function onOverHit(param1:MouseEvent) : void
      {
         GTweener.removeTweens(this.uiComponent.btn_info.bg);
         GTweener.to(this.uiComponent.btn_info.bg,0.3,{
            "width":this._scaleWidth,
            "height":this._scaleHeight
         },{
            "ease":Exponential.easeOut,
            "onComplete":this.onCompleteScaleInfo
         });
      }
      
      private function onCompleteScaleInfo(param1:GTween) : void
      {
         GTweener.removeTweens(this.uiComponent.txt_info);
         this.uiComponent.txt_info.visible = true;
         this.uiComponent.txt_info.alpha = 0;
         GTweener.to(this.uiComponent.txt_info,0.1,{"alpha":1});
      }
      
      protected function onOutHit(param1:MouseEvent) : void
      {
         GTweener.removeTweens(this.uiComponent.txt_info);
         this.uiComponent.txt_info.alpha = 0;
         GTweener.removeTweens(this.uiComponent.btn_info.bg);
         GTweener.to(this.uiComponent.btn_info.bg,0.3,{
            "width":this.defaultWidth,
            "height":this.defaultHeight
         },{
            "ease":Exponential.easeOut,
            "onComplete":this.onCompleteScaleInfoToNormal
         });
      }
      
      private function onCompleteScaleInfoToNormal(param1:GTween) : void
      {
         this.uiComponent.txt_info.visible = false;
      }
      
      private function get uiComponent() : MovieClip
      {
         return disp as MovieClip;
      }
      
      public function set scaleWidth(param1:Number) : void
      {
         this._scaleWidth = param1;
      }
      
      public function set scaleHeight(param1:Number) : void
      {
         this._scaleHeight = param1;
      }
   }
}

