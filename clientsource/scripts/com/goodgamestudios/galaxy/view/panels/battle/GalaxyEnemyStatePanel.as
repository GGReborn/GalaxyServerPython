package com.goodgamestudios.galaxy.view.panels.battle
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.constants.shared.Faction;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.battle.C2SBattleCancelVO;
   import com.goodgamestudios.galaxy.factories.PVEStationNameGenerator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementLeftTextBold;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementPlaceHolder;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyEnemyStatePanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyEnemyStatePanel";
      
      private var tooltipVO:GalaxyTooltipVO;
      
      public function GalaxyEnemyStatePanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_ENEMYSTATE;
      }
      
      override public function show() : void
      {
         super.show();
         this.updateBattleData();
         this.onBattleStart();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.battleData.battleStartSignal.add(this.onBattleStart);
         GalaxyModel.battleData.battleDurationSignal.add(this.onChangeBattleTime);
         GalaxyModel.battleData.attackerDataUpdateSignal.add(this.updateBattleData);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.battleData.battleStartSignal.remove(this.onBattleStart);
         GalaxyModel.battleData.battleDurationSignal.remove(this.onChangeBattleTime);
         GalaxyModel.battleData.attackerDataUpdateSignal.remove(this.updateBattleData);
         super.removeEventsOnHide();
      }
      
      private function updateBattleData() : void
      {
         var _loc1_:String = null;
         textFieldManager.saveAndSetText(this.panel.battleTimer.txt_copy,Constants_XML_Ids.ATTACK_COPY_DURATION);
         this.panel.battleTimer.btn_finish.visible = true;
         if(this.battleInOwnStation)
         {
            _loc1_ = GalaxyModel.battleData.attackerData.sector;
            textFieldManager.setText(this.panel.txt_username,GalaxyModel.battleData.attackerData.attackerName);
            textFieldManager.setText(this.panel.txt_fraction,GalaxyModel.battleData.attackerData.allianceName);
            textFieldManager.setText(this.panel.txt_level,GalaxyModel.battleData.attackerData.level.toString());
            this.panel.icon_fraction_type.gotoAndStop(GalaxyModel.battleData.attackerData.factionId);
            this.panel.icon_fraction_type.toolTipText = GalaxyModel.battleData.attackerData.factionId + Constants_XML_Ids.NAMES_FACTION;
            this.panel.battleTimer.btn_finish.visible = false;
            this.tooltipVO = this.createToolTipVO(GalaxyModel.battleData.attackerData.attackerName,GalaxyModel.battleData.attackerData.factionId,GalaxyModel.battleData.attackerData.allianceName,GalaxyModel.battleData.attackerData.level,GalaxyModel.battleData.attackerData.attackerBaseName,_loc1_,true);
         }
         else
         {
            _loc1_ = Constants_Outerspace.getSectorNameByStationPosition(GalaxyModel.stationData.stationCoordinates.x,GalaxyModel.stationData.stationCoordinates.y);
            if(GalaxyModel.stationData.stationInfo.objectType == BaseType.PVE)
            {
               textFieldManager.saveAndSetText(this.panel.txt_fraction,Faction.PVE + Constants_XML_Ids.NAMES_FACTION);
               textFieldManager.setText(this.panel.txt_username,PVEStationNameGenerator.instance().getName(GalaxyModel.stationData.stationInfo.objectID,GalaxyModel.stationData.stationInfo.ownerInfo.playerLevel));
               this.tooltipVO = this.createToolTipVO(PVEStationNameGenerator.instance().getName(GalaxyModel.stationData.stationInfo.objectID,GalaxyModel.stationData.stationInfo.ownerInfo.playerLevel),Faction.PVE,Constants_XML_Ids.NAMES_PVE_BASE,GalaxyModel.stationData.stationInfo.ownerInfo.playerLevel,Constants_XML_Ids.NAMES_PVE_BASE,_loc1_,false);
            }
            else
            {
               textFieldManager.setText(this.panel.txt_fraction,GalaxyModel.stationData.stationInfo.ownerInfo.allianceName);
               textFieldManager.setText(this.panel.txt_username,GalaxyModel.stationData.stationInfo.ownerInfo.playerName);
               this.tooltipVO = this.createToolTipVO(GalaxyModel.stationData.stationInfo.ownerInfo.playerName,GalaxyModel.stationData.stationInfo.ownerInfo.factionId,GalaxyModel.stationData.stationInfo.ownerInfo.allianceName,GalaxyModel.stationData.stationInfo.ownerInfo.playerLevel,GalaxyModel.stationData.stationInfo.stationNameString,_loc1_,false);
            }
            this.panel.icon_fraction_type.gotoAndStop(GalaxyModel.stationData.stationInfo.ownerInfo.factionId);
            this.panel.icon_fraction_type.toolTipText = GalaxyModel.stationData.stationInfo.ownerInfo.factionId + Constants_XML_Ids.NAMES_FACTION;
            textFieldManager.setText(this.panel.txt_level,GalaxyModel.stationData.stationInfo.ownerInfo.playerLevel.toString());
         }
         if(GalaxyModel.tutorialData.active)
         {
            this.panel.battleTimer.btn_finish.enableButton = false;
            this.panel.battleTimer.btn_finish.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_CANCEL;
         }
         else
         {
            this.panel.battleTimer.btn_finish.enableButton = true;
            this.panel.battleTimer.btn_finish.toolTipText = Constants_XML_Ids.ATTACK_TT_CANCEL;
         }
         if(GalaxyModel.battleData.isPlayerObserver)
         {
            this.panel.battleTimer.btn_finish.enableButton = true;
            this.panel.battleTimer.btn_finish.toolTipText = GenericTextIds.BUTTON_CLOSE;
         }
      }
      
      private function onBattleStart() : void
      {
         textFieldManager.setText(this.panel.battleTimer.txt_duration,"");
         if(Boolean(layoutManager.getPanel(GalaxyScoutPanel.NAME)) && layoutManager.getPanel(GalaxyScoutPanel.NAME).isVisible())
         {
            this.panel.spyIcon.visible = true;
            this.panel.fightIcon.visible = false;
            this.panel.battleTimer.visible = false;
         }
         else
         {
            this.panel.spyIcon.visible = false;
            this.panel.fightIcon.visible = true;
            this.panel.battleTimer.visible = true;
         }
      }
      
      private function onChangeBattleTime(param1:String) : void
      {
         textFieldManager.setText(this.panel.battleTimer.txt_duration,param1);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(isLocked)
         {
            return;
         }
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         switch(param1.target)
         {
            case this.panel.battleTimer.btn_finish:
               if(GalaxyModel.battleData.inBattle && !GalaxyModel.battleData.isPlayerObserver)
               {
                  GalaxyModel.smartfoxClient.sendCommandVO(new C2SBattleCancelVO());
                  GalaxyModel.battleData.battleCancelSignal.signal();
                  break;
               }
               GalaxyModel.outerSpaceSectorData.joinMyLastViewedStation();
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = 0;
            disp.x = disp.stage.stageWidth / 2;
         }
      }
      
      private function get battleInOwnStation() : Boolean
      {
         return GalaxyModel.stationData.isUserStation;
      }
      
      protected function get panel() : EnemyStatePanel
      {
         return disp as EnemyStatePanel;
      }
      
      private function createToolTipVO(param1:String, param2:int, param3:String, param4:Number, param5:String, param6:String, param7:Boolean) : GalaxyTooltipVO
      {
         var _loc12_:Icon_Faction_Type = null;
         var _loc8_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc8_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc9_:Number = SharedBalancing.calcPercentualDamageBonusFromLevel(param4);
         var _loc10_:Number = SharedBalancing.calcPercentualHpBonusFromLevel(param4);
         var _loc11_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc11_.push(new DynamicToolTipElementHeader(param1));
         _loc11_.push(new DynamicToolTipElementFull(param5,null,param6));
         _loc11_.push(new DynamicToolTipElementPlaceHolder());
         if(param2 > 0)
         {
            _loc12_ = new Icon_Faction_Type();
            _loc12_.gotoAndStop(param2);
            _loc12_.scaleX = _loc12_.scaleY = 0.8;
            _loc11_.push(new DynamicToolTipElementFull(param2 + Constants_XML_Ids.NAMES_FACTION,null,null,_loc12_));
         }
         _loc11_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_LEVEL,null,param4));
         _loc11_.push(new DynamicToolTipElementPlaceHolder());
         if(param7)
         {
            _loc11_.push(new DynamicToolTipElementLeftTextBold(Constants_XML_Ids.ATTACK_TT_ATTACK_BONUS));
         }
         else
         {
            _loc11_.push(new DynamicToolTipElementLeftTextBold(Constants_XML_Ids.ATTACK_TT_DEFENSE_BONUS));
         }
         _loc11_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_HITPOINTS,null,Math.round(_loc10_) + "%"));
         _loc11_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_DAMAGE,null,Math.round(_loc9_) + "%"));
         _loc8_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc11_);
         _loc8_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         return _loc8_;
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
         if(Boolean(this.tooltipVO) && param1.target == this.panel.hitAreaEnemy)
         {
            layoutManager.tooltipManager.showAdvancedTooltip(this.tooltipVO,disp);
         }
      }
   }
}

