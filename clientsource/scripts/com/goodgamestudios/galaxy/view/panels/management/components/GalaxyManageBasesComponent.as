package com.goodgamestudios.galaxy.view.panels.management.components
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.management.C2SGetPlayerStationRepairtimesVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.DisplayObject;
   
   public class GalaxyManageBasesComponent extends GalaxyFlashUIComponent
   {
      
      public var baseScrollList:ItemScrollList;
      
      public function GalaxyManageBasesComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.baseScrollList = new ItemScrollList(this.component.baseList);
         this.baseScrollList.scrollItemClass = GalaxyStationListItem;
         textfieldManager.saveAndSetText(this.component.txt_actions_stations,Constants_XML_Ids.MANAGEMENTMENU_COPY_MANAGEMENT_BASE);
         super.init();
      }
      
      override public function show() : void
      {
         this.fillList();
         this.askForRepairTimes();
         super.show();
      }
      
      override public function addEventsOnShow() : void
      {
         GalaxyModel.userData.stationListChangeSignal.add(this.onChangeNameStation);
         GalaxyModel.userData.repairInfoSetSignal.add(this.fillList);
         super.addEventsOnShow();
      }
      
      override public function hide() : void
      {
         this.baseScrollList.clear();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.userData.stationListChangeSignal.remove(this.onChangeNameStation);
         GalaxyModel.userData.repairInfoSetSignal.remove(this.fillList);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.baseScrollList.remove();
         super.destroy();
      }
      
      private function askForRepairTimes() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetPlayerStationRepairtimesVO());
      }
      
      private function onChangeNameStation() : void
      {
         this.fillList();
      }
      
      private function fillList() : void
      {
         var _loc2_:GalaxyStationScrollItemVO = null;
         var _loc3_:IOuterSpaceObjectVO = null;
         this.baseScrollList.clear();
         var _loc1_:Vector.<IOuterSpaceObjectVO> = GalaxyModel.userData.stationList.list;
         for each(_loc3_ in _loc1_)
         {
            _loc2_ = new GalaxyStationScrollItemVO();
            _loc2_.stationVO = _loc3_;
            this.baseScrollList.pushContent(_loc2_);
         }
         this.baseScrollList.initList(0);
      }
      
      public function get component() : ManageBaseComponent
      {
         return disp as ManageBaseComponent;
      }
   }
}

