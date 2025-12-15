package com.goodgamestudios.galaxy.view.panels.buildinglist
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.buildlist.BasicBuildListComponent;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   public class GalaxyBuildingListPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyBuildingListPanel";
      
      private static const SLIDE_X:int = 67;
      
      private var _isFolded:Boolean;
      
      private var _buildListComponent:GalaxyBuildingListComponent;
      
      public function GalaxyBuildingListPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_BUILDLIST;
      }
      
      override protected function init() : void
      {
         super.init();
         this._buildListComponent = new GalaxyBuildingListComponent(this.buildingListPanel.mc_content,BasicBuildListComponent.ALIGN_VERTICAL);
         this._isFolded = false;
         this.buildingListPanel.mc_content.x = 0;
         this.buildingListPanel.mc_content.btn_open.arrow.gotoAndStop(2);
         this.buildingListPanel.mc_content.btn_open.toolTipText = Constants_XML_Ids.BUILDPROGRESS_TT_COLLAPSE;
      }
      
      override public function show() : void
      {
         super.show();
         this.onChangeConstructionList();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.buildConstructionList.changeConstructionListSignal.add(this.onChangeConstructionList);
         GalaxyModel.buildConstructionList.openListSignal.add(this.foldIn);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.buildConstructionList.changeConstructionListSignal.remove(this.onChangeConstructionList);
         GalaxyModel.buildConstructionList.openListSignal.remove(this.foldIn);
         super.removeEventsOnHide();
      }
      
      private function onChangeConstructionList() : void
      {
         this._buildListComponent.fillItems(GalaxyModel.buildConstructionList);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(isLocked)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.buildingListPanel.mc_content.btn_open:
               this.toggleFolding();
         }
      }
      
      private function toggleFolding() : void
      {
         if(!this._isFolded)
         {
            this.foldOut();
         }
         else
         {
            this.foldIn();
         }
         this._isFolded = !this._isFolded;
         layoutManager.tooltipManager.hide();
      }
      
      private function foldIn() : void
      {
         if(this.buildingListPanel.mc_content.x != 0)
         {
            this.buildingListPanel.mc_content.x = SLIDE_X;
            GTweener.to(this.buildingListPanel.mc_content,0.3,{"x":0});
            this.buildingListPanel.mc_content.btn_open.arrow.gotoAndStop(2);
            this.buildingListPanel.mc_content.btn_open.toolTipText = Constants_XML_Ids.BUILDPROGRESS_TT_COLLAPSE;
         }
      }
      
      private function foldOut() : void
      {
         if(this.buildingListPanel.mc_content.x != SLIDE_X)
         {
            this.buildingListPanel.mc_content.x = 0;
            GTweener.to(this.buildingListPanel.mc_content,0.3,{"x":SLIDE_X});
            this.buildingListPanel.mc_content.btn_open.arrow.gotoAndStop(1);
            this.buildingListPanel.mc_content.btn_open.toolTipText = Constants_XML_Ids.BUILDPROGRESS_TT_EXPAND;
         }
      }
      
      override public function updatePosition() : void
      {
         var _loc1_:Rectangle = null;
         if(Boolean(disp) && Boolean(disp.stage))
         {
            _loc1_ = disp.getBounds(null);
            disp.x = disp.stage.stageWidth;
            disp.y = 65;
         }
      }
      
      protected function get buildingListPanel() : GalaxyBuildlist
      {
         return disp as GalaxyBuildlist;
      }
   }
}

