package com.goodgamestudios.galaxy.view.ingameuicomponents.outerspace
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.SpyAndBattleAttackTutorialStep;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.spaceport.GalaxySpacePortPanel;
   import com.goodgamestudios.galaxy.view.panels.spaceport.GalaxySpacePortPanelProperties;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class OuterSpaceSectorObjectInfoMenu extends OuterSpaceSectorObjectRingMenu
   {
      
      public static const NAME:String = "OuterSpaceSectorObjectInfoMenu";
      
      public static var isActive:Boolean = false;
      
      private var objectID:int;
      
      public function OuterSpaceSectorObjectInfoMenu(param1:MovieClip)
      {
         super(param1);
      }
      
      public static function onTutorialOpen() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorialOpen);
      }
      
      public static function onTutorialHide() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorialHide);
      }
      
      override protected function initComponent() : void
      {
         super.initComponent();
         this.hideInfoTexts();
         this.ringMenu.btn_visit.icon_spy.visible = false;
         this.ringMenu.btn_visit.icon_own_base.visible = false;
         this.ringMenu.btn_visit.visible = worldMapTarget.interactiveOuterSpaceObjectVO.canBeVisited;
         if(worldMapTarget.interactiveOuterSpaceObjectVO.isOwnMapobject)
         {
            this.ringMenu.btn_visit.icon_own_base.visible = true;
         }
         else
         {
            this.ringMenu.btn_visit.icon_spy.visible = true;
         }
         if(GalaxyModel.tutorialData.active && !worldMapTarget.interactiveOuterSpaceObjectVO.isOwnMapobject && GalaxyModel.tutorialData.currentStep is SpyAndBattleAttackTutorialStep)
         {
            layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.ringMenu.btn_visit);
            layoutManager.tutorialLayoutElementsManager.spotOnElement(this.ringMenu.btn_visit);
            this.ringMenu.btn_transport.enableButton = false;
            onTutorialOpen();
         }
         else
         {
            this.ringMenu.btn_transport.enableButton = true;
         }
         this.setSpacePortBtn();
         this.ringMenu.btn_playerinfo.visible = worldMapTarget.interactiveOuterSpaceObjectVO.ownerInfo != null && !worldMapTarget.interactiveOuterSpaceObjectVO.isOwnMapobject && worldMapTarget.interactiveOuterSpaceObjectVO.objectType != BaseType.PVE;
      }
      
      private function setSpacePortBtn() : void
      {
         this.ringMenu.btn_transport.visible = worldMapTarget.interactiveOuterSpaceObjectVO.objectType == BaseType.PVP && !worldMapTarget.interactiveOuterSpaceObjectVO.isOwnMapobject && GalaxyModel.spacePortData.playerHasSpaceport;
         this.ringMenu.btn_transport.toolTipText = Constants_XML_Ids.TERMS_TRANSPORT;
      }
      
      override public function hide() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
            onTutorialHide();
         }
         super.hide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(Boolean(param1.target) && !param1.target.enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.ringMenu.btn_visit:
               this.onVisit();
               this.hide();
               break;
            case this.ringMenu.btn_playerinfo:
               this.onShowPlayerInfo();
               break;
            case this.ringMenu.btn_transport:
               this.onTransport();
         }
      }
      
      private function onTransport() : void
      {
         layoutManager.showPanel(GalaxySpacePortPanel.NAME,new GalaxySpacePortPanelProperties(worldMapTarget.interactiveOuterSpaceObjectVO.ownerInfo.playerName,worldMapTarget.interactiveOuterSpaceObjectVO.objectID));
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
         this.hideInfoTexts();
         switch(param1.target)
         {
            case this.ringMenu.btn_visit:
               if(worldMapTarget.interactiveOuterSpaceObjectVO.isOwnMapobject)
               {
                  this.showInfoText(Constants_XML_Ids.RINGMENU_TERMS_GOTO_BASE);
                  break;
               }
               this.showInfoText(Constants_XML_Ids.TERMS_SPY);
               break;
            case this.ringMenu.btn_playerinfo:
               this.showInfoText(Constants_XML_Ids.RINGMENU_TERMS_USER_INFO);
               break;
            case this.ringMenu.btn_transport:
               this.showInfoText(Constants_XML_Ids.TERMS_TRANSPORT);
         }
      }
      
      private function onShowPlayerInfo() : void
      {
         var _loc1_:IOuterSpaceObjectVO = worldMapTarget.interactiveOuterSpaceObjectVO;
         layoutManager.ingameUIComponentManager.hideAllIngameUIComponents();
         layoutManager.showDialog(GalaxyPlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties(_loc1_.ownerInfo.playerID));
      }
      
      private function onVisit() : void
      {
         var _loc1_:int = 0;
         if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStepId <= Constants_Tutorial.STEP_SPY_AND_BATTLE_ATTACK && worldMapTarget.interactiveOuterSpaceObjectVO.objectType == BaseType.PVE)
         {
            _loc1_ = SharedConstants.TUTORIAL_PVE_BASE;
         }
         else
         {
            _loc1_ = worldMapTarget.objectID;
         }
         GalaxyModel.outerSpaceSectorData.joinStationAndSaveCurrentPosition(_loc1_);
      }
      
      private function showInfoText(param1:String) : void
      {
         textfieldManager.saveAndSetText(this.ringMenu.mc_infoText.txt_info,param1);
         this.ringMenu.mc_infoText.visible = true;
      }
      
      protected function hideInfoTexts() : void
      {
         this.ringMenu.mc_infoText.visible = false;
      }
      
      override protected function updateMenuPosition() : void
      {
         if(!worldLayer)
         {
            return;
         }
         var _loc1_:Point = new Point(worldMapTarget.basicObjectVO.parentSector.x,worldMapTarget.basicObjectVO.parentSector.y);
         var _loc2_:Point = new Point(worldMapTarget.disp.x + Constants_Outerspace.POSITION_TILE_SIZE_X / 2 + _loc1_.x,worldMapTarget.disp.y + Constants_Outerspace.POSITION_TILE_SIZE_Y / 2 + _loc1_.y);
         var _loc3_:Point = worldLayer.localToGlobal(_loc2_);
         disp.x = _loc3_.x;
         disp.y = _loc3_.y;
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         this.hideInfoTexts();
      }
      
      protected function get ringMenu() : InfoMenu_SectorObject
      {
         return disp as InfoMenu_SectorObject;
      }
   }
}

