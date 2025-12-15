package com.goodgamestudios.galaxy.view.panels.research.list
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.dialogs.research.GalaxyStartResearchDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.research.GalaxyResearchPanel;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyMultiLineAdvancedTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyTextLineAdvancedTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AvailabilityComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ResearchComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.UpgradeComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.events.MouseEvent;
   
   public class GalaxyResearchWOListItemDelegate
   {
      
      public var cItem:ResearchItem;
      
      private const MAX_HEIGHT:int = 80;
      
      private const MAX_WIDTH:int = 100;
      
      private var _lastResearchedLevel:int;
      
      private var currentItemAvailComponent:AvailabilityComponent;
      
      private var currentItemLevelComponent:LevelComponent;
      
      private var currentItemResearchComponent:ResearchComponent;
      
      private var currentItemShopComponent:ShopComponent;
      
      private var currentItemUpgradeComponent:UpgradeComponent;
      
      private var currentItemVO:GalaxyWorldObjectVO;
      
      private var referenceBaseDefComponent:BaseDefinitionComponent;
      
      private var referenceItemVO:GalaxyWorldObjectVO;
      
      private var upgradeItemResearchComponent:ResearchComponent;
      
      private var upgradeItemShopComponent:ShopComponent;
      
      private var upgradeItemVO:GalaxyWorldObjectVO;
      
      public function GalaxyResearchWOListItemDelegate(param1:ResearchItem, param2:GalaxyWorldObjectVO)
      {
         super();
         this.cItem = param1;
         this.currentItemVO = param2;
         this.prepareData();
         this.initDisplay();
         this.applyState();
      }
      
      public static function onSelectTutorialItem() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onSelectTutorialItem);
      }
      
      private function initDisplay() : void
      {
         this.cItem.buttonMode = this.cItem.useHandCursor = !GalaxyModel.researchData.inProgress && !this.hasItemReachedMaxResearchLevel;
         this.cItem.toolTipText = Constants_XML_Ids.RESEARCH_TT_SLOT_RESEARCH_POSSIBLE;
         this.cItem.icon_lock.visible = false;
         this.cItem.icon_progress.visible = false;
         this.cItem.hit.addEventListener(MouseEvent.CLICK,this.onClickItem,false,0,true);
         this.cItem.btn_info.addEventListener(MouseEvent.ROLL_OVER,this.onOverInfo,false,0,true);
         this.cItem.btn_info.addEventListener(MouseEvent.ROLL_OUT,this.onOutInfo,false,0,true);
         this.cItem.addEventListener(MouseEvent.ROLL_OVER,this.onOverItem,false,0,true);
         this.cItem.addEventListener(MouseEvent.ROLL_OUT,this.onOutItem,false,0,true);
      }
      
      public function destroy() : void
      {
         this.referenceItemVO.destroy();
         this.cItem.hit.removeEventListener(MouseEvent.CLICK,this.onClickItem);
         this.cItem.btn_info.removeEventListener(MouseEvent.ROLL_OVER,this.onOverInfo);
         this.cItem.btn_info.removeEventListener(MouseEvent.ROLL_OUT,this.onOutInfo);
         this.cItem.removeEventListener(MouseEvent.ROLL_OVER,this.onOverItem);
         this.cItem.removeEventListener(MouseEvent.ROLL_OUT,this.onOutItem);
      }
      
      public function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
      
      private function applyNameAndPic() : void
      {
         var _loc1_:StringComponent = null;
         switch(this.currentItemShopComponent.shopCategory)
         {
            case Constants_Basic.BUILDING_CATEGORY_DEFENSE:
            case Constants_Basic.BUILDING_CATEGORY_BOOSTER:
               this.textfieldManager.saveAndSetText(this.cItem.txt_type,this.referenceBaseDefComponent.baseID + Constants_XML_Ids.BUILDING_NAME);
               _loc1_ = this.referenceItemVO.getComponent(StringComponent.TYPE) as StringComponent;
               WodPicHelper.addWodPicWithClassName(_loc1_.getPreviewClipClassName,this.cItem.mc_contentHolder.mc_content,0,0,0.5);
               break;
            case Constants_Basic.UNIT_CATEGORY_UNIT:
               this.textfieldManager.saveAndSetText(this.cItem.txt_type,this.referenceBaseDefComponent.baseID + Constants_XML_Ids.UNIT_NAME);
               WodPicHelper.addWodPicWithClassName(this.previewClassName,this.cItem.mc_contentHolder.mc_content,this.MAX_WIDTH,this.MAX_HEIGHT);
         }
      }
      
      private function applyState() : void
      {
         this.applyNameAndPic();
         this.processAvailabilityBar();
         if(this.hasItemReachedMaxResearchLevel)
         {
            this.cItem.toolTipText = Constants_XML_Ids.RESEARCH_TT_SLOT_RESEARCH_MAX_STAGE;
            this.textfieldManager.setText(this.cItem.txt_energy,"---");
            return;
         }
         if(this.currentItemAvailComponent.hasToBeResearched)
         {
            this.textfieldManager.setText(this.cItem.txt_energy,this.currentItemShopComponent.costEnergy.toString());
            if(this.currentItemShopComponent.requiredTechRank > this.currentTechLevel)
            {
               this.cItem.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_STAGE_RESEARCHBUILDING + GalaxyToolTipManager.ID_PARAM_SEPERATOR + this.currentItemShopComponent.requiredTechRank;
               this.cItem.icon_lock.visible = true;
               return;
            }
         }
         else if(this.currentItemUpgradeComponent.isUpgradable)
         {
            this.textfieldManager.setText(this.cItem.txt_energy,this.upgradeItemShopComponent.costEnergy.toString());
            if(Boolean(this.upgradeItemShopComponent) && this.upgradeItemShopComponent.requiredTechRank > 0)
            {
               if(this.upgradeItemShopComponent.requiredTechRank > this.currentTechLevel)
               {
                  this.cItem.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_STAGE_RESEARCHBUILDING + GalaxyToolTipManager.ID_PARAM_SEPERATOR + this.upgradeItemShopComponent.requiredTechRank;
                  return;
               }
            }
         }
         this.setResearchStatus();
      }
      
      private function get currentResearchedLevel() : int
      {
         this._lastResearchedLevel = this.currentItemAvailComponent.hasToBeResearched ? 0 : this.currentItemLevelComponent.level;
         return this._lastResearchedLevel;
      }
      
      private function get currentTechLevel() : int
      {
         return GalaxyModel.stationData.techLevel;
      }
      
      private function get hasItemReachedMaxResearchLevel() : Boolean
      {
         return !this.currentItemUpgradeComponent.isUpgradable && this.currentItemLevelComponent.level == this.maxUpgrades;
      }
      
      protected function onClickItem(param1:MouseEvent) : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            if(GalaxyModel.tutorialData.currentStep.toCreateElementWodId == this.currentItemVO.wodId && !GalaxyModel.researchData.inProgress)
            {
               this.openStartReserach();
               onSelectTutorialItem();
            }
         }
         else
         {
            this.openStartReserach();
         }
      }
      
      protected function onOverInfo(param1:MouseEvent) : void
      {
         var _loc2_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc2_.advancedTooltipID = GalaxyMultiLineAdvancedTooltip.NAME;
         var _loc3_:ResearchComponent = this.currentItemVO.getComponent(ResearchComponent.TYPE) as ResearchComponent;
         var _loc4_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWOD(_loc3_.unlocksWodID) as GalaxyWorldObjectVO;
         var _loc5_:BaseDefinitionComponent = _loc4_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         _loc2_.advancedTooltipProperties = new GalaxyTextLineAdvancedTooltipProperties(_loc5_.baseID + "_" + this.currentItemVO.group.toLowerCase() + "_description");
         GalaxyLayoutManager.getInstance().tooltipManager.showAdvancedTooltip(_loc2_,this.cItem.btn_info);
         _loc4_.destroy();
      }
      
      protected function onOutInfo(param1:MouseEvent) : void
      {
         GalaxyLayoutManager.getInstance().tooltipManager.hideAdvancedTooltip();
      }
      
      protected function onOverItem(param1:MouseEvent) : void
      {
         GalaxyLayoutManager.getInstance().tooltipManager.show(this.cItem.toolTipText,this.cItem);
      }
      
      protected function onOutItem(param1:MouseEvent) : void
      {
         GalaxyLayoutManager.getInstance().tooltipManager.hide();
      }
      
      private function openStartReserach() : void
      {
         GalaxyLayoutManager.getInstance().showDialog(GalaxyStartResearchDialog.NAME,new GalaxyWorldObjectDialogProperties(this.currentItemVO));
         GalaxyLayoutManager.getInstance().hidePanel(GalaxyResearchPanel.NAME);
      }
      
      private function get maxUpgrades() : int
      {
         var _loc1_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWOD(GalaxyModel.worldObjectData.getWodofHighestExpansion(this.referenceBaseDefComponent.baseID)) as GalaxyWorldObjectVO;
         var _loc2_:int = LevelComponent(_loc1_.getComponent(LevelComponent.TYPE) as LevelComponent).level;
         _loc1_.destroy();
         return _loc2_;
      }
      
      private function prepareData() : void
      {
         this.currentItemResearchComponent = this.currentItemVO.getComponent(ResearchComponent.TYPE) as ResearchComponent;
         this.currentItemUpgradeComponent = this.currentItemVO.getComponent(UpgradeComponent.TYPE) as UpgradeComponent;
         this.currentItemShopComponent = this.currentItemVO.getComponent(ShopComponent.TYPE) as ShopComponent;
         this.currentItemLevelComponent = this.currentItemVO.getComponent(LevelComponent.TYPE) as LevelComponent;
         this.currentItemAvailComponent = this.currentItemVO.getComponent(AvailabilityComponent.TYPE) as AvailabilityComponent;
         this.referenceItemVO = GalaxyModel.worldObjectData.createVObyWOD(this.currentItemResearchComponent.unlocksWodID) as GalaxyWorldObjectVO;
         this.referenceBaseDefComponent = this.referenceItemVO.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         this.upgradeItemVO = this.currentItemUpgradeComponent.upgradeVO;
         if(this.upgradeItemVO)
         {
            this.upgradeItemShopComponent = this.upgradeItemVO.getComponent(ShopComponent.TYPE) as ShopComponent;
            this.upgradeItemResearchComponent = this.upgradeItemVO.getComponent(ResearchComponent.TYPE) as ResearchComponent;
         }
      }
      
      private function get previewClassName() : String
      {
         return this.currentItemVO.name + "_" + this.currentItemVO.type + "_Preview";
      }
      
      private function processAvailabilityBar() : void
      {
         var _loc1_:ResearchProgressItem = null;
         var _loc3_:ResearchProgressItem = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc7_:ShopComponent = null;
         var _loc2_:int = 0;
         while(_loc2_ < Constants_Basic.RESEARCH_MAX_LEVELS)
         {
            _loc3_ = this.cItem.progress["p" + _loc2_] as ResearchProgressItem;
            _loc4_ = _loc2_ + 1;
            if(_loc2_ < this.maxUpgrades)
            {
               _loc3_.visible = true;
               if(_loc4_ <= this.currentResearchedLevel)
               {
                  _loc3_.gotoAndStop(2);
                  _loc1_ = _loc3_;
               }
               else
               {
                  _loc5_ = GalaxyModel.worldObjectData.getWodWithExpansionLevel((this.currentItemVO.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent).baseID,_loc4_);
                  _loc6_ = GalaxyModel.worldObjectData.createVObyWOD(_loc5_) as GalaxyWorldObjectVO;
                  _loc7_ = _loc6_.getComponent(ShopComponent.TYPE) as ShopComponent;
                  if((Boolean(_loc7_)) && _loc7_.requiredTechRank <= this.currentTechLevel)
                  {
                     _loc3_.gotoAndStop(1);
                     _loc1_ = _loc3_;
                  }
                  else
                  {
                     _loc3_.gotoAndStop(3);
                     _loc1_ = _loc3_;
                  }
                  _loc6_.destroy();
               }
            }
            else
            {
               _loc3_.visible = false;
            }
            _loc2_++;
         }
         if(!this.currentItemUpgradeComponent.isUpgradable && this.currentItemLevelComponent.level == this.maxUpgrades && Boolean(_loc1_))
         {
            _loc1_.gotoAndStop(2);
         }
         _loc1_ = null;
      }
      
      private function setResearchStatus() : void
      {
         if(this.currentItemAvailComponent.hasToBeResearched && GalaxyModel.researchData.inProgressWodId == this.currentItemVO.wodId && GalaxyModel.researchData.inProgress)
         {
            this.cItem.icon_progress.visible = true;
            this.cItem.toolTipText = Constants_XML_Ids.RESEARCH_TT_SLOT_RESEARCH_ACTIVE + GalaxyToolTipManager.ID_PARAM_SEPERATOR + [0,this.currentItemLevelComponent.level].toString();
         }
         else if(GalaxyModel.researchData.inProgressWodId == this.currentItemUpgradeComponent.upgradeWodID && GalaxyModel.researchData.inProgress)
         {
            this.cItem.icon_progress.visible = true;
            this.cItem.toolTipText = Constants_XML_Ids.RESEARCH_TT_SLOT_RESEARCH_ACTIVE + GalaxyToolTipManager.ID_PARAM_SEPERATOR + [this.currentItemLevelComponent.level,this.currentItemLevelComponent.level + 1].toString();
         }
         else if(GalaxyModel.researchData.inProgressWodId != this.currentItemUpgradeComponent.upgradeWodID && GalaxyModel.researchData.inProgress || this.currentItemAvailComponent.hasToBeResearched && GalaxyModel.researchData.inProgressWodId != this.currentItemVO.wodId && GalaxyModel.researchData.inProgress)
         {
            this.cItem.toolTipText = Constants_XML_Ids.RESEARCH_TT_SLOT_RESEARCH_IMPOSSIBLE;
         }
      }
   }
}

