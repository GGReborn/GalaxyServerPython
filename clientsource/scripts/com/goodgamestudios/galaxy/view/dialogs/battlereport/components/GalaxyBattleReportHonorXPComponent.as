package com.goodgamestudios.galaxy.view.dialogs.battlereport.components
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.battle.GalaxyBattleLogData;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFullBlue;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyBattleReportHonorXPComponent extends GalaxyFlashUIComponent
   {
      
      public function GalaxyBattleReportHonorXPComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
         if(param1.target is MovieClip)
         {
            this.showAdavancedTooltip(param1.target as MovieClip);
         }
      }
      
      private function showAdavancedTooltip(param1:MovieClip) : void
      {
         if(param1.ttvo)
         {
            layoutManager.tooltipManager.showAdvancedTooltip(param1.ttvo,param1);
         }
      }
      
      public function setContent(param1:GalaxyBattleLogData) : void
      {
         this.setHonorItem(param1);
         this.setXPItem(param1);
      }
      
      private function setXPItem(param1:GalaxyBattleLogData) : void
      {
         if(param1.attackerID != GalaxyModel.userData.playerID)
         {
            this.component.item_xp.visible = false;
            return;
         }
         this.component.item_xp.visible = true;
         textfieldManager.setText(this.component.item_xp.txt_value,param1.totalXP.toString());
         this.component.item_xp.assetHolder.clear();
         this.component.item_xp.assetHolder.addChild(new Icon_XP());
         this.component.item_xp.assetHolder.getChildAt(0).scaleX = 2;
         this.component.item_xp.assetHolder.getChildAt(0).scaleY = 2;
         this.applyXPBosterToolTip(param1,this.component.item_xp.assetHolder);
         this.component.item_xp.assetHolder.mouseEnabled = true;
         this.component.item_xp.assetHolder.mouseChildren = false;
      }
      
      private function setHonorItem(param1:GalaxyBattleLogData) : void
      {
         textfieldManager.setText(this.component.item_honor.txt_value,param1.totalHonorPoints.toString());
         this.component.item_honor.assetHolder.clear();
         this.component.item_honor.assetHolder.addChild(new Icon_Honor());
         this.applyHonorToolTip(param1,this.component.item_honor.assetHolder,param1.attackerID == GalaxyModel.userData.playerID);
         this.component.item_honor.assetHolder.getChildAt(0).scaleX = 2;
         this.component.item_honor.assetHolder.getChildAt(0).scaleY = 2;
         this.component.item_honor.assetHolder.mouseEnabled = true;
         this.component.item_honor.assetHolder.mouseChildren = false;
      }
      
      protected function applyHonorToolTip(param1:GalaxyBattleLogData, param2:MovieClip, param3:Boolean) : void
      {
         var _loc7_:String = null;
         var _loc8_:DynamicToolTipElementFull = null;
         var _loc9_:GalaxyWorldObjectVO = null;
         var _loc10_:DurationComponent = null;
         var _loc11_:String = null;
         var _loc12_:DynamicToolTipElementFull = null;
         var _loc4_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc4_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc5_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc5_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.TERMS_HONOR));
         var _loc6_:String = param3 ? Constants_XML_Ids.COMBATLOG_COPY_LOOT_ATTACK_HONOR : Constants_XML_Ids.COMBATLOG_COPY_LOOT_DEFENSE_HONOR;
         _loc5_.push(new DynamicToolTipElementFull(_loc6_,null,param1.honorPoints,new Icon_Honor()));
         if(param1.percentualHonorBonusAlliance > 0)
         {
            _loc7_ = GalaxyModel.languageData.getTextById(Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[param1.percentualHonorBonusAlliance]);
            _loc8_ = new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_ALLIANCE_EFFECT,null,_loc7_);
            _loc5_.push(_loc8_);
         }
         if(param1.percentualHonorBonusBoost > 0)
         {
            _loc9_ = GalaxyModel.playerBooster.honorBooster;
            _loc11_ = "";
            if(Boolean(_loc9_) && !param1.isMessage)
            {
               _loc10_ = _loc9_.getComponent(DurationComponent.TYPE) as DurationComponent;
               _loc11_ = _loc10_.remainingDurationStringToolTipTime;
            }
            _loc12_ = new DynamicToolTipElementFull("70100" + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[param1.percentualHonorBonusBoost],[_loc11_]);
            _loc5_.push(_loc12_);
         }
         _loc5_.push(new DynamicToolTipElementFullBlue(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,param1.totalHonorPoints));
         _loc4_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc5_);
         _loc4_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         param2.ttvo = _loc4_;
      }
      
      private function applyXPBosterToolTip(param1:GalaxyBattleLogData, param2:MovieClip) : void
      {
         var _loc5_:String = null;
         var _loc6_:DynamicToolTipElementFull = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc8_:DurationComponent = null;
         var _loc9_:String = null;
         var _loc10_:DynamicToolTipElementFull = null;
         var _loc3_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc4_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc4_.push(new DynamicToolTipElementHeader(Constants_XML_Ids.ALLIANCEMENU_COPY_FUNDS + Constants_Alliance.EFFECT_BONUS_BATTLE_XP.toLocaleLowerCase()));
         _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.COMBATLOG_COPY_LOOT_ATTACK_XP,null,param1.battleXP,new Icon_XP()));
         if(param1.percentualXPBonusAlliance > 0)
         {
            _loc5_ = GalaxyModel.languageData.getTextById(Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[param1.percentualXPBonusAlliance]);
            _loc6_ = new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_ALLIANCE_EFFECT,null,_loc5_);
            _loc4_.push(_loc6_);
         }
         if(param1.percentualXPBonusBoost > 0)
         {
            _loc7_ = GalaxyModel.playerBooster.combatXPBooster;
            _loc9_ = "";
            if(Boolean(_loc7_) && !param1.isMessage)
            {
               _loc8_ = _loc7_.getComponent(DurationComponent.TYPE) as DurationComponent;
               _loc9_ = _loc8_.remainingDurationStringToolTipTime;
            }
            _loc10_ = new DynamicToolTipElementFull("70020" + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[param1.percentualXPBonusBoost],[_loc9_]);
            _loc4_.push(_loc10_);
         }
         _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,param1.totalXP));
         _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
         _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         param2.ttvo = _loc3_;
      }
      
      private function get component() : HonorXPRewardList
      {
         return disp as HonorXPRewardList;
      }
   }
}

