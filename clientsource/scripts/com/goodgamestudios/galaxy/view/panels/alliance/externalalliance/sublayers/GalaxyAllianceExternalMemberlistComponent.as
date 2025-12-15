package com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.sublayers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceExternalMemberVO;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceExternalMemberlistScrollItemVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.GalaxyExternalAllianceMemberlistListItem;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceExternalMemberlistComponent extends GalaxyFlashUIComponent
   {
      
      private var scrollComponent:ItemScrollList;
      
      private var SCROLLSTEP:int = 1;
      
      public function GalaxyAllianceExternalMemberlistComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function show() : void
      {
         super.show();
         this.component.allianzrangang.toolTipText = Constants_XML_Ids.TERMS_USER_ALLIANCE_STATUS;
         this.component.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.component.level.toolTipText = Constants_XML_Ids.TERMS_LEVEL;
         this.component.sektor.toolTipText = Constants_XML_Ids.TERMS_SECTOR;
         this.component.rang.toolTipText = Constants_XML_Ids.TERMS_USER_RANK;
      }
      
      override protected function init() : void
      {
         super.init();
         this.scrollComponent = new GalaxyAllianceMemberScrollList(this.component.mc_itemContainer,this.component);
         this.scrollComponent.scrollItemClass = GalaxyExternalAllianceMemberlistListItem;
         this.scrollComponent.clear();
         this.scrollComponent.scrollStep = this.SCROLLSTEP;
         textfieldManager.saveAndSetText(this.component.txt_title_membername,GenericTextIds.COMMON_NAME);
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.externalAllianceData.externalInfoLoadedSignal.add(this.onExternalInfoLoaded);
      }
      
      override public function destroy() : void
      {
         this.scrollComponent.remove();
         super.destroy();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         GalaxyModel.externalAllianceData.externalInfoLoadedSignal.remove(this.onExternalInfoLoaded);
         super.removeEventsOnDestroy();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         var _loc2_:* = param1.target;
         switch(0)
         {
         }
      }
      
      private function onExternalInfoLoaded() : void
      {
         var _loc1_:AllianceExternalMemberVO = null;
         var _loc2_:AllianceExternalMemberlistScrollItemVO = null;
         this.scrollComponent.clear();
         for each(_loc1_ in GalaxyModel.externalAllianceData.memberList)
         {
            _loc2_ = new AllianceExternalMemberlistScrollItemVO();
            _loc2_.memberVO = _loc1_;
            this.scrollComponent.pushContent(_loc2_);
         }
         this.scrollComponent.initList(0);
      }
      
      private function get component() : AllianceExternalMemberlistComponent
      {
         return disp as AllianceExternalMemberlistComponent;
      }
   }
}

