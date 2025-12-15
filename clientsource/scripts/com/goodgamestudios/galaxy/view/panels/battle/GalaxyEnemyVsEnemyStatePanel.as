package com.goodgamestudios.galaxy.view.panels.battle
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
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
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyEnemyVsEnemyStatePanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyEnemyVsEnemyStatePanel";
      
      private var enemyTooltipVO:GalaxyTooltipVO;
      
      private var attackerTooltipVO:GalaxyTooltipVO;
      
      public function GalaxyEnemyVsEnemyStatePanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_ENEMYSTATE;
      }
      
      override public function show() : void
      {
         super.show();
         this.fillEnemy();
         this.fillAttacker();
      }
      
      private function fillEnemy() : void
      {
         textFieldManager.setText(this.panel.txt_enemyFraction,GalaxyModel.stationData.stationInfo.ownerInfo.allianceName);
         textFieldManager.setText(this.panel.txt_enemyName,GalaxyModel.stationData.stationInfo.ownerInfo.playerName);
         var _loc1_:String = GalaxyModel.stationData.stationInfo.ownerInfo.stationsPosList[0].name;
         var _loc2_:String = Constants_Outerspace.getSectorNameByStationPosition(GalaxyModel.stationData.stationCoordinates.x,GalaxyModel.stationData.stationCoordinates.y);
         this.enemyTooltipVO = this.createToolTipVO(GalaxyModel.stationData.stationInfo.ownerInfo.playerName,GalaxyModel.stationData.stationInfo.ownerInfo.factionId,GalaxyModel.stationData.stationInfo.ownerInfo.allianceName,GalaxyModel.stationData.stationInfo.ownerInfo.playerLevel,_loc1_,_loc2_,false);
         this.panel.hitAreaUpper.ttvo = this.enemyTooltipVO;
         this.panel.icon_enemy_fraction_type.gotoAndStop(GalaxyModel.stationData.stationInfo.ownerInfo.factionId);
         this.panel.icon_enemy_fraction_type.toolTipText = GalaxyModel.stationData.stationInfo.ownerInfo.factionId + Constants_XML_Ids.NAMES_FACTION;
         textFieldManager.setText(this.panel.txt_enemyLevel,GalaxyModel.stationData.stationInfo.ownerInfo.playerLevel.toString());
      }
      
      private function fillAttacker() : void
      {
         textFieldManager.setText(this.panel.txt_attackerName,GalaxyModel.battleData.attackerData.attackerName);
         textFieldManager.setText(this.panel.txt_attackerFraction,GalaxyModel.battleData.attackerData.allianceName);
         textFieldManager.setText(this.panel.txt_attackerLevel,GalaxyModel.battleData.attackerData.level.toString());
         this.panel.icon_attacker_fraction_type.gotoAndStop(GalaxyModel.battleData.attackerData.factionId);
         this.panel.icon_attacker_fraction_type.toolTipText = GalaxyModel.battleData.attackerData.factionId + Constants_XML_Ids.NAMES_FACTION;
         var _loc1_:String = GalaxyModel.battleData.attackerData.attackerBaseName;
         this.attackerTooltipVO = this.createToolTipVO(GalaxyModel.battleData.attackerData.attackerName,GalaxyModel.battleData.attackerData.factionId,GalaxyModel.battleData.attackerData.allianceName,GalaxyModel.battleData.attackerData.level,_loc1_,GalaxyModel.battleData.attackerData.sector,true);
         this.panel.hitAreaLower.ttvo = this.attackerTooltipVO;
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = 0;
            disp.x = disp.stage.stageWidth / 2;
         }
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:GalaxyTooltipVO = null;
         super.onMouseOver(param1);
         if(param1.target == this.panel.hitAreaUpper || param1.target == this.panel.hitAreaLower)
         {
            _loc2_ = (param1.target as MovieClip).ttvo;
            layoutManager.tooltipManager.showAdvancedTooltip(_loc2_,param1.target as MovieClip);
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         layoutManager.tooltipManager.hideAdvancedTooltip();
         super.onMouseOut(param1);
      }
      
      private function createToolTipVO(param1:String, param2:int, param3:String, param4:Number, param5:String, param6:String, param7:Boolean) : GalaxyTooltipVO
      {
         var _loc8_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc8_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         var _loc9_:Number = SharedBalancing.calcPercentualDamageBonusFromLevel(param4);
         var _loc10_:Number = SharedBalancing.calcPercentualHpBonusFromLevel(param4);
         var _loc11_:Icon_Faction_Type = new Icon_Faction_Type();
         _loc11_.gotoAndStop(param2);
         _loc11_.scaleX = _loc11_.scaleY = 0.8;
         var _loc12_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc12_.push(new DynamicToolTipElementHeader(param1));
         _loc12_.push(new DynamicToolTipElementFull(param5,null,param6));
         _loc12_.push(new DynamicToolTipElementPlaceHolder());
         _loc12_.push(new DynamicToolTipElementFull(param2 + Constants_XML_Ids.NAMES_FACTION,null,null,_loc11_));
         _loc12_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_LEVEL,null,param4));
         _loc12_.push(new DynamicToolTipElementPlaceHolder());
         if(param7)
         {
            _loc12_.push(new DynamicToolTipElementLeftTextBold(Constants_XML_Ids.ATTACK_TT_ATTACK_BONUS));
         }
         else
         {
            _loc12_.push(new DynamicToolTipElementLeftTextBold(Constants_XML_Ids.ATTACK_TT_DEFENSE_BONUS));
         }
         _loc12_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_HITPOINTS,null,Math.round(_loc10_) + "%"));
         _loc12_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_DAMAGE,null,Math.round(_loc9_) + "%"));
         _loc8_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc12_);
         _loc8_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         return _loc8_;
      }
      
      protected function get panel() : EnemyVsEnemyStatePanel
      {
         return disp as EnemyVsEnemyStatePanel;
      }
   }
}

