package com.goodgamestudios.galaxy.view.panels.outerspace.layers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.panels.outerspace.GalaxyOuterSpaceMenuPanel;
   import com.goodgamestudios.galaxy.view.panels.outerspace.components.GalaxyOuterSpaceGridComponent;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyOuterSpaceGalaxyMapLayer extends AbstractGalaxyOuterSpaceLayer
   {
      
      private var gridComponent:GalaxyOuterSpaceGridComponent;
      
      public function GalaxyOuterSpaceGalaxyMapLayer(param1:DisplayObject)
      {
         super(param1);
         layerId = GalaxyOuterSpaceMenuPanel.OUTERSPACE_GALAXY_MAP_LAYER;
         this.gridComponent = new GalaxyOuterSpaceGridComponent(this.panel.holder);
      }
      
      override public function show() : void
      {
         super.show();
         this.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.gridComponent.displayInitEffect();
         this.gridComponent.setupData();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.gridComponent.addEvents();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.gridComponent.removeEvents();
         super.removeEventsOnHide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.panel.btn_close:
            case this.panel.btn_slide:
               closeSignal.signal(layerId);
         }
      }
      
      override public function set slideToolTip(param1:String) : void
      {
         this.panel.btn_slide.toolTipText = param1;
         if(param1 == Constants_XML_Ids.SECTORMAP_TT_LIST_EXPAND)
         {
            this.panel.btn_slide.icon_arrow.scaleY = -1;
         }
         else
         {
            this.panel.btn_slide.icon_arrow.scaleY = 1;
         }
      }
      
      private function get panel() : OuterSpaceGalaxyMapLayer
      {
         return disp as OuterSpaceGalaxyMapLayer;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.gridComponent.destroy();
      }
   }
}

