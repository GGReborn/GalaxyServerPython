package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.alliance.C2SAllianceListChronicVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.proxy.IAllianceChronicProxy;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceChronicEntryScrollItemVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.DisplayObject;
   
   public class ChronicComponent extends GalaxyFlashUIComponent
   {
      
      private var chronicList:ItemScrollList;
      
      public function ChronicComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.chronicList = new ItemScrollList(this.component.list);
         this.component.list.btn_up.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_CHRONICLE_UP;
         this.component.list.btn_down.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_CHRONICLE_DOWN;
         this.chronicList.scrollItemClass = GalaxyAllianceChronicListItem;
         this.chronicList.hideButtons = false;
         textfieldManager.saveAndSetText(this.component.txt_title,Constants_XML_Ids.ALLIANCEMENU_TITLE_CHRONICLE);
         textfieldManager.saveAndSetText(this.component.txt_date_title,GenericTextIds.COMMON_DATE);
         textfieldManager.saveAndSetText(this.component.txt_name_title,GenericTextIds.COMMON_NAME);
         textfieldManager.saveAndSetText(this.component.txt_event_title,Constants_XML_Ids.ALLIANCEMENU_COPY_EVENT);
         super.init();
      }
      
      override public function show() : void
      {
         super.show();
         this.fillChronicList();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.ownAllianceData.allianceChronicUpdateSignal.add(this.onChronicUpdate);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.ownAllianceData.allianceChronicUpdateSignal.remove(this.onChronicUpdate);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.chronicList.remove();
         super.destroy();
      }
      
      private function onChronicUpdate() : void
      {
         this.fillChronicList();
      }
      
      private function fillChronicList() : void
      {
         var _loc2_:AllianceChronicEntryScrollItemVO = null;
         var _loc3_:IAllianceChronicProxy = null;
         var _loc1_:Vector.<IAllianceChronicProxy> = GalaxyModel.ownAllianceData.chronicList;
         if(_loc1_ == null)
         {
            this.sendListRequest();
            return;
         }
         this.chronicList.clear();
         for each(_loc3_ in _loc1_)
         {
            _loc2_ = new AllianceChronicEntryScrollItemVO();
            _loc2_.allianceChronicProxy = _loc3_;
            this.chronicList.pushContent(_loc2_);
         }
         this.chronicList.initList(0);
      }
      
      private function sendListRequest() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAllianceListChronicVO({"AID":GalaxyModel.ownAllianceData.allianceId}));
      }
      
      public function get component() : AllianceChronicComponent
      {
         return disp as AllianceChronicComponent;
      }
   }
}

