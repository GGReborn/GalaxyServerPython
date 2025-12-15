package com.goodgamestudios.galaxy.view.dialogs.battlereport.components
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.dialogs.battlereport.GalaxyBaseBattleReportDialog;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.GalaxyPremiumShopPanel;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.properties.GalaxyPremiumShopPanelProperties;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyBattleReportBoosterAdvertisementComponent extends GalaxyFlashUIComponent
   {
      
      private var isMessage:Boolean;
      
      private var shopCategory:String;
      
      private var scaleFac:Number;
      
      private var boosterName:String;
      
      private var list:Vector.<GalaxyWorldObjectVO>;
      
      public function GalaxyBattleReportBoosterAdvertisementComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target == this.advertismentComponent.btn_premiumshop && (param1.target as BasicButton).enabled)
         {
            this.onHireBoost();
         }
      }
      
      private function onHireBoost() : void
      {
         if(this.isMessage)
         {
            layoutManager.hideAllDialogs();
            layoutManager.showPanel(GalaxyPremiumShopPanel.NAME,new GalaxyPremiumShopPanelProperties(this.shopCategory));
            return;
         }
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_OWN_STATION_AND_SHOW_PANEL,[GalaxyModel.userData.stationList.lastViewedOwnStationId,GalaxyPremiumShopPanel.NAME,new GalaxyPremiumShopPanelProperties(this.shopCategory)]);
      }
      
      public function setContent(param1:Boolean, param2:String, param3:Boolean) : void
      {
         this.scaleFac = 1;
         this.isMessage = param3;
         textfieldManager.saveAndSetText(this.advertismentComponent.btn_premiumshop.textField,Constants_XML_Ids.COMBATLOG_BTN_TEASER_PREMIUMSHOP);
         this.list = GalaxyModel.premiumShopData.boosterList;
         if(param1)
         {
            this.setAttackerAdvertisment(param2);
         }
         else
         {
            this.setDefenderAdvertisement(param2);
         }
         this.setBooster();
         if(GalaxyModel.tutorialData.active)
         {
            this.advertismentComponent.btn_premiumshop.enableButton = false;
            this.advertismentComponent.btn_premiumshop.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
         }
         else
         {
            this.advertismentComponent.btn_premiumshop.enableButton = true;
            this.advertismentComponent.btn_premiumshop.toolTipText = Constants_XML_Ids.COMBATLOG_TT_TEASER_PREMIUMSHOP;
         }
      }
      
      private function setAttackerAdvertisment(param1:String) : void
      {
         switch(param1)
         {
            case GalaxyBaseBattleReportDialog.USER_WON:
               this.boosterName = GalaxyWorldObjectCreator.NAME_COMBAT_XP;
               textfieldManager.saveAndSetText(this.advertismentComponent.txt_booster_title,Constants_XML_Ids.COMBATLOG_TITLE_TEASER_ATTACK_VICTORY);
               textfieldManager.saveAndSetText(this.advertismentComponent.txt_booster_copy,Constants_XML_Ids.COMBATLOG_COPY_TEASER_ATTACK_VICTORY);
               this.shopCategory = Constants_Basic.PREMIUM_BOOSTER;
               break;
            case GalaxyBaseBattleReportDialog.USER_RETREAT:
               this.boosterName = GalaxyWorldObjectCreator.NAME_DAMAGE;
               textfieldManager.saveAndSetText(this.advertismentComponent.txt_booster_title,Constants_XML_Ids.COMBATLOG_TITLE_TEASER_ATTACK_RETREAT);
               textfieldManager.saveAndSetText(this.advertismentComponent.txt_booster_copy,Constants_XML_Ids.COMBATLOG_COPY_TEASER_ATTACK_RETREAT);
               this.shopCategory = Constants_Basic.PREMIUM_BOOSTER;
               break;
            case GalaxyBaseBattleReportDialog.USER_LOST:
               this.boosterName = GalaxyWorldObjectCreator.NAME_HITPOINTS;
               textfieldManager.saveAndSetText(this.advertismentComponent.txt_booster_title,Constants_XML_Ids.COMBATLOG_TITLE_TEASER_ATTACK_DEFEAT);
               textfieldManager.saveAndSetText(this.advertismentComponent.txt_booster_copy,Constants_XML_Ids.COMBATLOG_COPY_TEASER_ATTACK_DEFEAT);
               this.shopCategory = Constants_Basic.PREMIUM_BOOSTER;
         }
      }
      
      private function setDefenderAdvertisement(param1:String) : void
      {
         switch(param1)
         {
            case GalaxyBaseBattleReportDialog.USER_WON:
               this.boosterName = GalaxyWorldObjectCreator.NAME_HONOR;
               textfieldManager.saveAndSetText(this.advertismentComponent.txt_booster_title,Constants_XML_Ids.COMBATLOG_TITLE_TEASER_DEFENSE_VICTORY);
               textfieldManager.saveAndSetText(this.advertismentComponent.txt_booster_copy,Constants_XML_Ids.COMBATLOG_COPY_TEASER_DEFENSE_VICTORY);
               this.shopCategory = Constants_Basic.PREMIUM_BOOSTER;
               break;
            case GalaxyBaseBattleReportDialog.USER_LOST:
               this.boosterName = GalaxyWorldObjectCreator.TYPE_SHIELD;
               this.list = GalaxyModel.premiumShopData.consumablesList;
               textfieldManager.saveAndSetText(this.advertismentComponent.txt_booster_title,Constants_XML_Ids.COMBATLOG_TITLE_TEASER_DEFENSE_DEFEAT);
               textfieldManager.saveAndSetText(this.advertismentComponent.txt_booster_copy,Constants_XML_Ids.COMBATLOG_COPY_TEASER_DEFENSE_DEFEAT);
               this.scaleFac = 4;
               this.shopCategory = Constants_Basic.PREMIUM_CONSUMABLES;
         }
      }
      
      private function setBooster() : void
      {
         var _loc1_:GalaxyWorldObjectVO = this.getBoosterByName();
         var _loc2_:StringComponent = _loc1_.getComponent(StringComponent.TYPE) as StringComponent;
         var _loc3_:String = _loc2_.visClassName;
         if(_loc1_.type == GalaxyWorldObjectCreator.TYPE_SHIELD)
         {
            this.setShieldPic(_loc1_.type + "_" + _loc1_.name + "_" + "71004");
            this.addShieldToolTip(_loc1_,this.advertismentComponent.assetHolder);
         }
         else
         {
            this.setBoosterPic(_loc3_);
            this.addBoosterToolTip(_loc1_,this.advertismentComponent.assetHolder);
         }
      }
      
      private function addShieldToolTip(param1:GalaxyWorldObjectVO, param2:MovieClip) : void
      {
         var _loc3_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc4_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc4_.push(new DynamicToolTipElementHeader("71004" + Constants_XML_Ids.PREMIUMSHOP_GENERAL_NAME));
         _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
         _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         param2.ttvo = _loc3_;
      }
      
      private function setShieldPic(param1:String) : void
      {
         WodPicHelper.addWodPicWithClassName(param1,this.advertismentComponent.assetHolder,0,0,this.scaleFac,true);
      }
      
      private function getBoosterByName() : GalaxyWorldObjectVO
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         for each(_loc1_ in this.list)
         {
            if(_loc1_.name == this.boosterName)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      private function setBoosterPic(param1:String) : void
      {
         WodPicHelper.addWodPicWithClassName(param1,this.advertismentComponent.assetHolder,0,0,this.scaleFac,true);
      }
      
      private function addBoosterToolTip(param1:GalaxyWorldObjectVO, param2:MovieClip) : void
      {
         var _loc3_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc4_:BaseDefinitionComponent = param1.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc5_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc5_.push(new DynamicToolTipElementHeader(_loc4_.baseID + Constants_XML_Ids.PREMIUM_BONUS_NAME));
         _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc5_);
         _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         param2.ttvo = _loc3_;
      }
      
      private function get advertismentComponent() : BattleReportStatisticsComponent
      {
         return disp as BattleReportStatisticsComponent;
      }
   }
}

