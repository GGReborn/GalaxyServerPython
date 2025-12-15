package com.goodgamestudios.galaxy.view.components
{
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class GalaxyRewardComponent extends GalaxyFlashUIComponent
   {
      
      private var _iconScaleFac:Number = 1.8;
      
      public function GalaxyRewardComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function setRewards(param1:Vector.<RewardVO>) : void
      {
         var _loc3_:RewardVO = null;
         this.setItemsUnvisible();
         this.component.mouseChildren = true;
         this.setTitle(param1);
         var _loc2_:int = 0;
         for each(_loc3_ in param1)
         {
            if(_loc3_.rewardType != Constants_Tutorial.QUEST_REWARD_TUTORIALSTEP)
            {
               this.item(_loc2_).visible = true;
               textfieldManager.setText(this.item(_loc2_).txt_value,String(_loc3_.rewardAmount));
               this.item(_loc2_).assetHolder.clear();
               this.item(_loc2_).assetHolder.addChild(_loc3_.icon);
               this.item(_loc2_).assetHolder.scaleX = this._iconScaleFac;
               this.item(_loc2_).assetHolder.scaleY = this._iconScaleFac;
               this.item(_loc2_).assetHolder.toolTipText = _loc3_.toolTipProperty;
               this.item(_loc2_).assetHolder.mouseEnabled = true;
               this.item(_loc2_).assetHolder.mouseChildren = false;
               _loc2_++;
            }
         }
      }
      
      private function setTitle(param1:Vector.<RewardVO>) : void
      {
         if(!this.component.txt_title)
         {
            return;
         }
         if(param1 == null)
         {
            this.component.txt_title.visible = false;
         }
         else
         {
            this.component.txt_title.visible = true;
         }
         textfieldManager.saveAndSetText(this.component.txt_title,Constants_XML_Ids.TERMS_REWARD);
      }
      
      private function setItemsUnvisible() : void
      {
         var _loc1_:int = 0;
         while(this.item(_loc1_))
         {
            this.item(_loc1_).visible = false;
            _loc1_++;
         }
      }
      
      public function set iconScaleFac(param1:Number) : void
      {
         this._iconScaleFac = param1;
      }
      
      private function item(param1:int) : MovieClip
      {
         return this.component["item" + param1] as MovieClip;
      }
      
      private function get component() : MovieClip
      {
         return disp as MovieClip;
      }
   }
}

