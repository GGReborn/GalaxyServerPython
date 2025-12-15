package com.goodgamestudios.galaxy.view.dialogs.battlereport.components
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementPlaceHolder;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyBattleReportUserInfoComponent extends GalaxyFlashUIComponent
   {
      
      public function GalaxyBattleReportUserInfoComponent(param1:DisplayObject)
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
      
      public function setUserInfo(param1:String, param2:String, param3:int, param4:int, param5:int, param6:String, param7:int, param8:int, param9:int, param10:int) : void
      {
         this.userInfoComponent.icon_user_faction.gotoAndStop(param4);
         this.userInfoComponent.icon_user_faction.mouseChildren = false;
         this.userInfoComponent.icon_user_faction.toolTipText = param4 + Constants_XML_Ids.NAMES_FACTION;
         this.userInfoComponent.playerl_level_hitarea.toolTipText = Constants_XML_Ids.TERMS_LEVEL;
         this.userInfoComponent.player_alliance_status_hitarea.toolTipText = Constants_XML_Ids.TERMS_USER_ALLIANCE_STATUS;
         textfieldManager.setText(this.userInfoComponent.txt_user_name,param1);
         textfieldManager.setText(this.userInfoComponent.txt_user_level,String(param5));
         if(param2 == "")
         {
            this.userInfoComponent.txt_user_alliance_name.text = "";
            this.userInfoComponent.icon_user_alliance_rank.visible = false;
         }
         else
         {
            textfieldManager.setText(this.userInfoComponent.txt_user_alliance_name,param2);
            this.userInfoComponent.icon_user_alliance_rank.visible = true;
            this.userInfoComponent.icon_user_alliance_rank.gotoAndStop(param3);
            this.userInfoComponent.icon_user_alliance_rank.mouseChildren = false;
            this.userInfoComponent.icon_user_alliance_rank.toolTipText = Constants_XML_Ids.TERMS_USER_ALLIANCE_STATUS;
         }
         if(GalaxyModel.tutorialData.active)
         {
            this.userInfoComponent.icon_user_faction.visible = false;
            this.userInfoComponent.icon_user_alliance_rank.visible = false;
         }
         else
         {
            this.userInfoComponent.icon_user_faction.visible = param4 > 0;
         }
         this.userInfoComponent.playerHitHome.ttvo = this.createUserToolTipVO(param1,param5,param6,param9,param10);
      }
      
      public function setEnemyInfo(param1:String, param2:String, param3:int, param4:int, param5:int, param6:String, param7:int, param8:int, param9:int, param10:int) : void
      {
         textfieldManager.setText(this.userInfoComponent.txt_enemy_name,param1);
         this.userInfoComponent.icon_enemy_faction.toolTipText = param4 + Constants_XML_Ids.NAMES_FACTION;
         this.userInfoComponent.icon_enemy_faction.gotoAndStop(param4);
         this.userInfoComponent.icon_enemy_faction.mouseChildren = false;
         this.userInfoComponent.enemyl_level_hitarea.toolTipText = Constants_XML_Ids.TERMS_LEVEL;
         this.userInfoComponent.enemy_alliance_status_hitarea.toolTipText = Constants_XML_Ids.TERMS_USER_ALLIANCE_STATUS;
         textfieldManager.setText(this.userInfoComponent.txt_enemy_level,String(param5));
         var _loc11_:* = param7 == -1;
         if(_loc11_)
         {
            this.userInfoComponent.icon_enemy_alliance_rank.visible = false;
            textfieldManager.saveAndSetText(this.userInfoComponent.txt_enemy_alliance_name,Constants_XML_Ids.NAMES_PVE_BASE);
            param6 = Constants_XML_Ids.NAMES_PVE_BASE;
         }
         else if(param2 == "")
         {
            this.userInfoComponent.txt_enemy_alliance_name.text = "";
            this.userInfoComponent.icon_enemy_alliance_rank.visible = false;
         }
         else
         {
            textfieldManager.setText(this.userInfoComponent.txt_enemy_alliance_name,param2);
            this.userInfoComponent.icon_enemy_alliance_rank.visible = true;
            this.userInfoComponent.icon_enemy_alliance_rank.gotoAndStop(param3);
            this.userInfoComponent.icon_enemy_alliance_rank.mouseChildren = false;
         }
         this.userInfoComponent.playerHitIncoming.ttvo = this.createUserToolTipVO(param1,param5,param6,param9,param10);
      }
      
      protected function createUserToolTipVO(param1:String, param2:Number, param3:String, param4:int, param5:int) : GalaxyTooltipVO
      {
         var _loc6_:String = Constants_Outerspace.getSectorNameByStationPosition(param4,param5);
         var _loc7_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc7_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc8_:Number = SharedBalancing.calcPercentualDamageBonusFromLevel(param2);
         var _loc9_:Number = SharedBalancing.calcPercentualHpBonusFromLevel(param2);
         var _loc10_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc10_.push(new DynamicToolTipElementHeader(param1));
         _loc10_.push(new DynamicToolTipElementFull(param3,null,_loc6_));
         _loc10_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_LEVEL,null,param2));
         _loc10_.push(new DynamicToolTipElementPlaceHolder());
         _loc10_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_HITPOINTS,null,Math.round(_loc9_) + "%"));
         _loc10_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_DAMAGE,null,Math.round(_loc8_) + "%"));
         _loc7_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc10_);
         _loc7_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         return _loc7_;
      }
      
      private function get userInfoComponent() : BattleReportUserInfoComponent
      {
         return disp as BattleReportUserInfoComponent;
      }
   }
}

