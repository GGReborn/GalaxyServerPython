package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   
   public class GalaxyAllianceEffectListItem extends GalaxyScrollItem
   {
      
      public function GalaxyAllianceEffectListItem(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function customFillItem() : void
      {
         disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOut);
         super.customFillItem();
         var _loc1_:AllianceEffectVO = (scrollItemVO as AllianceEffectScrollItemVO).allianceEffectVO;
         var _loc2_:Number = _loc1_.maxValue;
         var _loc3_:Number = _loc1_.value;
         var _loc4_:String = _loc1_.effectType.toLocaleLowerCase();
         var _loc5_:String = this.setMaxEffectTT(_loc1_.effectType);
         var _loc6_:String = Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_BOOST + _loc4_;
         var _loc7_:String = Constants_XML_Ids.ALLIANCEMENU_COPY_FUNDS + _loc4_;
         textfieldManager.saveAndSetText(this.item.txt_title_effect,_loc7_);
         if(_loc3_ >= _loc2_)
         {
            this.item.btn_increaseAmount.toolTipText = _loc5_;
            this.item.btn_increaseAmount.enableButton = false;
         }
         else
         {
            this.item.btn_increaseAmount.toolTipText = _loc6_;
            this.item.btn_increaseAmount.enableButton = true;
         }
         var _loc8_:String = _loc1_.effectType == Constants_Alliance.EFFECT_MEMBER_LIMIT ? GenericTextIds.VALUE_PROPORTIONAL_VALUE : Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE;
         var _loc9_:Array = _loc1_.effectType == Constants_Alliance.EFFECT_MEMBER_LIMIT ? [_loc3_,_loc2_] : [_loc3_];
         textfieldManager.saveAndSetText(this.item.txt_copy_effectAmount,_loc8_,_loc9_);
         this.item.fxBar_Grow.scaleX = Math.min(_loc3_ / _loc2_,1);
         var _loc10_:Class = getDefinitionByName("Icon_" + _loc1_.name) as Class;
         var _loc11_:MovieClip = new _loc10_();
         GoodgameMovieClip(this.item.mc_iconHolder).clear();
         this.item.mc_iconHolder.addChild(_loc11_);
      }
      
      private function setMaxEffectTT(param1:String) : String
      {
         if(param1 == Constants_Alliance.EFFECT_MEMBER_LIMIT)
         {
            return Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_BOOST_MEMBER_LIMIT_MAX;
         }
         return Constants_XML_Ids.ALLIANCEMENU_TT_FUNDS_EFFECT_BOOST_MAX;
      }
      
      override public function remove() : void
      {
         disp.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         disp.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOut);
         super.remove();
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         if(this.item.btn_increaseAmount.enabled)
         {
            super.onMouseClick(param1);
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               layoutManager.tooltipManager.hide();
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
               layoutManager.tooltipManager.show(param1.target.toolTipText,param1.target as DisplayObject);
            }
            return;
         }
      }
      
      public function get item() : AllianceCashDeskEffectItem
      {
         return disp as AllianceCashDeskEffectItem;
      }
   }
}

