package com.goodgamestudios.galaxy.view.panels.premiumshop.preview
{
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   
   public class AGalaxyPremiumShopPanelItemPreview extends GalaxyFlashUIComponent
   {
      
      protected static const itemGlow:GlowFilter = new GlowFilter(0,1,5,5,1);
      
      private const DEFAULT_ITEMPREVIEW_ASSET_HOLDER_Y:int = 135;
      
      private var previewScaleY:Number = 0;
      
      private var _glowHelper:Object;
      
      private var previewGlow:GlowFilter = new GlowFilter(16777215,1,20,20,3,1);
      
      private var previewColorMatrix:ColorMatrix = new ColorMatrix();
      
      protected var selectedWodId:int;
      
      protected const PREVIEW_MAX_WIDTH:Number = 130;
      
      protected const PREVIEW_MAX_HEIGHT:Number = 130;
      
      public function AGalaxyPremiumShopPanelItemPreview(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function clear() : void
      {
         this.preview.mc_itemPreview.clear();
         this.preview.mc_itemPreview.filters = [];
         textfieldManager.saveAndSetText(this.preview.txt_title_itemHeadline,"");
         textfieldManager.saveAndSetText(this.preview.txt_copy_itemProperty,"");
         textfieldManager.saveAndSetText(this.preview.txt_copy_itemDesciption,"");
         textfieldManager.saveAndSetText(this.preview.txt_copy_premium,"");
         textfieldManager.setText(this.preview.txt_copy_amount_owned,"");
         this.preview.btn_buy.visible = false;
         this.preview.btn_buy.enableButton = true;
         this.preview.icon_lock.visible = false;
      }
      
      public function resetPreview() : void
      {
         this.preview.mc_itemPreview.y = this.DEFAULT_ITEMPREVIEW_ASSET_HOLDER_Y;
         this.preview.mc_itemPreview.scaleX = this.preview.mc_itemPreview.scaleY = 1;
         this.preview.mc_itemPreview.visible = true;
         this.preview.icon_lock.visible = false;
      }
      
      public function saveItemWodIdAnSavePreviewScaleY(param1:int) : void
      {
         this.selectedWodId = param1;
         this.previewScaleY = this.preview.mc_itemPreview.scaleY;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.preview.btn_buy:
               this.onBuyItem();
         }
      }
      
      public function onBuyItem() : void
      {
      }
      
      public function fadeInPreview() : void
      {
         GTweener.removeTweens(this._glowHelper);
         this._glowHelper = {
            "blurX":0,
            "blurY":0,
            "glowAlpha":0,
            "alpha":0,
            "strength":0,
            "colorAlpha":1,
            "scaleY":0
         };
         this.updateFilters(null);
         GTweener.to(this._glowHelper,0.15,{
            "blurX":30,
            "blurY":50,
            "glowAlpha":1,
            "alpha":0.33,
            "strength":3,
            "colorAlpha":1,
            "scaleY":this.previewScaleY
         },{
            "onComplete":this.onFadeInTwenComplete,
            "onChange":this.updateFilters
         });
      }
      
      private function onFadeInTwenComplete(param1:GTween) : void
      {
         GTweener.to(this._glowHelper,0.3,{
            "blurX":10,
            "blurY":10,
            "glowAlpha":0.8,
            "alpha":1,
            "strength":1,
            "colorAlpha":0,
            "scaleY":this.previewScaleY
         },{
            "onComplete":this.removeFilters,
            "onChange":this.updateFilters
         });
      }
      
      protected function removeFilters(param1:GTween) : void
      {
         if(this.preview.mc_itemPreview)
         {
            this.preview.removeEventListener(Event.ENTER_FRAME,this.updateFilters);
            this.preview.mc_itemPreview.filters = [];
         }
      }
      
      private function updateFilters(param1:GTween) : void
      {
         if(this.preview.mc_itemPreview)
         {
            this.previewGlow.alpha = this._glowHelper.glowAlpha;
            this.previewGlow.blurX = this._glowHelper.blurX;
            this.previewGlow.blurY = this._glowHelper.blurY;
            this.previewGlow.strength = this._glowHelper.strength;
            this.preview.mc_itemPreview.alpha = this._glowHelper.alpha;
            this.previewColorMatrix.reset();
            this.previewColorMatrix.colorize(16777215,this._glowHelper.colorAlpha);
            this.previewColorMatrix.adjustBrightness(this._glowHelper.colorAlpha * 400,this._glowHelper.colorAlpha * 400,this._glowHelper.colorAlpha * 400);
            this.preview.mc_itemPreview.filters = [this.previewColorMatrix.filter,this.previewGlow];
         }
      }
      
      public function tweenUsedBoughtLayer() : void
      {
         var _loc1_:MovieClip = this.preview.used_clip;
         _loc1_.alpha = 0;
         GTweener.removeTweens(_loc1_);
         GTweener.to(_loc1_,1,{"alpha":1},{"onComplete":this.tweenUsedBoughtLayerComplete});
      }
      
      protected function tweenUsedBoughtLayerComplete(param1:GTween) : void
      {
         var _loc2_:MovieClip = this.preview.used_clip;
         GTweener.removeTweens(_loc2_);
         GTweener.to(_loc2_,0.5,{"alpha":0},{"delay":2});
      }
      
      protected function get preview() : MovieClip
      {
         return disp as MovieClip;
      }
   }
}

