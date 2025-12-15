package com.goodgamestudios.galaxy.view.dialogs.quest
{
   import com.goodgamestudios.galaxy.view.components.*;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import fl.motion.easing.Exponential;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyMissionTipInfoComponent extends GalaxyFlashUIComponent
   {
      
      private var _infoTextDescId:String;
      
      private var _infoTextDescParams:Array;
      
      private var _infoTextTitleId:String;
      
      private var _infoTextTitleParams:Array;
      
      private var _scaleWidth:Number;
      
      private var _scaleHeight:Number;
      
      private var defaultWidth:Number;
      
      private var defaultHeight:Number;
      
      public function GalaxyMissionTipInfoComponent(param1:DisplayObject)
      {
         super(param1);
         this.defaultWidth = this.uiComponent.btn_info.bg.width;
         this.defaultHeight = this.uiComponent.btn_info.bg.height;
      }
      
      override public function hide() : void
      {
         this.uiComponent.txt_infoTitle.visible = false;
         this.uiComponent.txt_infoDesc.visible = false;
         super.hide();
      }
      
      override public function show() : void
      {
         super.show();
         this.uiComponent.txt_infoTitle.visible = true;
         this.uiComponent.txt_infoDesc.visible = true;
         this.uiComponent.txt_infoTitle.alpha = 0;
         this.uiComponent.txt_infoDesc.alpha = 0;
      }
      
      public function setInfoTitle(param1:String, param2:Array = null) : void
      {
         this._infoTextTitleId = param1;
         this._infoTextTitleParams = param2;
         textfieldManager.saveAndSetText(this.uiComponent.txt_infoTitle,this._infoTextTitleId,this._infoTextDescParams);
      }
      
      public function setInfoText(param1:String, param2:Array = null) : void
      {
         this._infoTextDescId = param1;
         this._infoTextDescParams = param2;
         textfieldManager.saveAndSetText(this.uiComponent.txt_infoDesc,this._infoTextDescId,this._infoTextDescParams);
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
         if(param1.target == this.uiComponent.hit_info)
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
      }
      
      private function onCompleteScaleInfo(param1:GTween) : void
      {
         GTweener.removeTweens(this.uiComponent.txt_infoTitle);
         this.uiComponent.txt_infoTitle.alpha = 0;
         GTweener.to(this.uiComponent.txt_infoTitle,0.1,{"alpha":1});
         GTweener.removeTweens(this.uiComponent.txt_infoDesc);
         this.uiComponent.txt_infoDesc.alpha = 0;
         GTweener.to(this.uiComponent.txt_infoDesc,0.1,{"alpha":1});
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         if(param1.target == this.uiComponent.hit_info)
         {
            GTweener.removeTweens(this.uiComponent.txt_infoTitle);
            GTweener.removeTweens(this.uiComponent.txt_infoDesc);
            this.uiComponent.txt_infoTitle.alpha = 0;
            this.uiComponent.txt_infoDesc.alpha = 0;
            GTweener.removeTweens(this.uiComponent.btn_info.bg);
            GTweener.to(this.uiComponent.btn_info.bg,0.3,{
               "width":this.defaultWidth,
               "height":this.defaultHeight
            },{
               "ease":Exponential.easeOut,
               "onComplete":this.onCompleteScaleInfoToNormal
            });
         }
      }
      
      private function onCompleteScaleInfoToNormal(param1:GTween) : void
      {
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

