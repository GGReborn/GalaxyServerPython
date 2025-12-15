package com.goodgamestudios.galaxy.view.panels.outerspace.components
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.outerspace.OuterSpaceStationListScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.outerspace.SectorStationListVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.ObjectSignal;
   import com.goodgamestudios.ui.scrolllist.ScrollItemEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyOuterSpaceAbstractListComponent extends GalaxyFlashUIComponent
   {
      
      private static const REFRESHDELAY:int = 5000;
      
      protected var scrollList:OuterSpaceItemScrollList;
      
      public var closeSignal:NoneValueSignal = new NoneValueSignal();
      
      public var scrollItemClickSignal:ObjectSignal = new ObjectSignal();
      
      public function GalaxyOuterSpaceAbstractListComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.scrollList = new OuterSpaceItemScrollList(disp as MovieClip);
         this.scrollList.scrollInstanceName = "i";
         this.abstractLayer.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.abstractLayer.btn_slide.toolTipText = Constants_XML_Ids.SECTORMAP_TT_LIST_COLLAPSE;
         this.scrollList.componentDisp.btn_up.toolTipText = Constants_XML_Ids.SECTORMAP_TT_LIST_BACK;
         this.scrollList.componentDisp.btn_down.toolTipText = Constants_XML_Ids.SECTORMAP_TT_LIST_NEXT;
      }
      
      override public function addEventsOnShow() : void
      {
         this.scrollList.addEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
         this.scrollList.listUpdatedSignal.add(this.onListUpdated);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.scrollList.removeEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
         this.scrollList.listUpdatedSignal.remove(this.onListUpdated);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.scrollList.remove();
         super.destroy();
      }
      
      protected function onScrollItemClick(param1:ScrollItemEvent) : void
      {
         this.scrollList.setActiveItemVO(param1.scrollItem.scrollItemVO.id,true);
         this.scrollItemClickSignal.signal(param1.scrollItem.scrollItemVO);
      }
      
      private function onListUpdated() : void
      {
         var _loc1_:int = Math.ceil(this.scrollList.voList.length / this.scrollList.itemsVisibleAtOnce);
         var _loc2_:int = Math.ceil((this.scrollList.currentStartIndex + 1) / this.scrollList.itemsVisibleAtOnce);
         if(_loc1_ == 0)
         {
            _loc2_ = 0;
         }
         textfieldManager.saveAndSetText(this.abstractLayer.txt_index,Constants_XML_Ids.TERMS_COPY_PAGESWITCH,[_loc2_,_loc1_]);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.abstractLayer.btn_close:
            case this.abstractLayer.btn_slide:
               this.closeSignal.signal();
         }
      }
      
      public function initList(param1:Vector.<SectorStationListVO>) : void
      {
         var _loc3_:SectorStationListVO = null;
         var _loc4_:OuterSpaceStationListScrollItemVO = null;
         this.scrollList.clear();
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_];
            _loc4_ = new OuterSpaceStationListScrollItemVO();
            _loc4_.sectorStationListVO = _loc3_;
            this.scrollList.pushContent(_loc4_);
            _loc2_++;
         }
         this.scrollList.initList(0);
      }
      
      public function get abstractLayer() : MovieClip
      {
         return disp as MovieClip;
      }
      
      public function getListLength() : int
      {
         return this.scrollList.voList.length;
      }
   }
}

