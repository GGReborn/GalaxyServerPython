package com.goodgamestudios.galaxy.view.panels.globalinventory
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.GalaxyIsoMouse;
   import com.goodgamestudios.galaxy.world.GalaxyIsoWorld;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.InventoryComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class GalaxyInventoryIsoObjectDragManager
   {
      
      private const NORMAL_MODE:int = 1;
      
      private const PLACE_BUILDING_MODE:int = 2;
      
      private var _disp:DisplayObject;
      
      private var isoObjectVO:GalaxyWorldObjectVO;
      
      private var selectedItemMc:MovieClip;
      
      public function GalaxyInventoryIsoObjectDragManager(param1:DisplayObject)
      {
         super();
         this._disp = param1;
         this.panel.abortLayer.rollOutLayer.mouseChildren = false;
         GoodgameTextFieldManager.getInstance().saveAndSetText(this.panel.abortLayer.rollOutLayer.txt_abort,Constants_XML_Ids.BUILDMENU_COPY_CANCEL);
      }
      
      public function startDrag(param1:GalaxyWorldObjectVO) : void
      {
         this.isoObjectVO = param1;
         this.setPanelMode(this.PLACE_BUILDING_MODE);
         this.panel.abortLayer.rollOutLayer.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverAbort);
         this.panel.abortLayer.rollOutLayer.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutAbort);
         this.panel.abortLayer.rollOutLayer.addEventListener(MouseEvent.CLICK,this.onClickAbort);
         this.panel.abortLayer.rollOutLayer.addEventListener(MouseEvent.MOUSE_MOVE,this.onMoveDragItem);
         this.layoutManager.isoScreen.isoWorld.changeWorldState(GalaxyIsoWorld.WORLDSTATE_DECOMODE);
         this.layoutManager.isoScreen.isoWorld.isoWorldMouseUpSignal.add(this.onWorldMouseUpLeave);
         this.layoutManager.isoScreen.isoWorld.isoObjectNewObjectOnMapSignal.add(this.onNewObjectIsOnMap);
         this.addIsoObjectOnIsoWorld();
      }
      
      private function onWorldMouseUpLeave() : void
      {
         this.destroy();
      }
      
      private function onNewObjectIsOnMap(param1:IsoObject) : void
      {
         this.removeDragItem();
      }
      
      protected function onClickAbort(param1:Event) : void
      {
         this.destroy();
      }
      
      private function onRollOverAbort(param1:MouseEvent) : void
      {
         this.removeIsoObjectFromIsoWorld();
         this.addDragItem();
      }
      
      protected function onRollOutAbort(param1:Event) : void
      {
         this.removeDragItem();
         this.addIsoObjectOnIsoWorld();
      }
      
      private function addDragItem() : void
      {
         this.selectedItemMc = new MovieClip();
         var _loc1_:StringComponent = this.isoObjectVO.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc1_.getPreviewClipClassName,this.selectedItemMc,0,0,0.5);
         this.layoutManager.dragLayer.addChild(this.selectedItemMc);
         this.selectedItemMc.mouseEnabled = false;
         this.selectedItemMc.mouseChildren = false;
      }
      
      protected function onMoveDragItem(param1:Event) : void
      {
         if(this.selectedItemMc)
         {
            this.selectedItemMc.x = this.layoutManager.dragLayer.mouseX - 50;
            this.selectedItemMc.y = this.layoutManager.dragLayer.mouseY - 50;
         }
      }
      
      private function removeDragItem() : void
      {
         if(this.selectedItemMc)
         {
            this.selectedItemMc.stopDrag();
            this.layoutManager.dragLayer.removeChild(this.selectedItemMc);
            this.selectedItemMc = null;
         }
      }
      
      private function addIsoObjectOnIsoWorld() : void
      {
         var _loc1_:InventoryComponent = this.isoObjectVO.getComponent(InventoryComponent.TYPE) as InventoryComponent;
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,this.isoObjectVO.wodId) as GalaxyWorldObjectVO;
         var _loc3_:InventoryComponent = _loc2_.getComponent(InventoryComponent.TYPE) as InventoryComponent;
         _loc3_.amount = _loc1_.amount;
         _loc3_.slotIndex = _loc1_.slotIndex;
         this.layoutManager.isoScreen.isoWorld.addDragIsoObject(_loc2_);
      }
      
      private function removeIsoObjectFromIsoWorld() : void
      {
         this.isoMouse.hideIsoCursor();
         if(this.isoMouse.iDragObjectIsLocked)
         {
            return;
         }
         if(this.isoMouse.isWorldDragging)
         {
            this.isoMouse.onMouseUp(null);
         }
         if(this.isoMouse.iDragObject)
         {
            if(!this.isoMouse.iDragObject.wasOnMap)
            {
               this.isoMouse.removeIDragObject();
            }
            else
            {
               this.isoMouse.resetDragObject();
            }
         }
      }
      
      private function get panel() : GlobalInventoryPanel
      {
         return this._disp as GlobalInventoryPanel;
      }
      
      private function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      public function destroy() : void
      {
         this.setPanelMode(this.NORMAL_MODE);
         this.removeDragItem();
         this.removeIsoObjectFromIsoWorld();
         this.panel.abortLayer.rollOutLayer.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverAbort);
         this.panel.abortLayer.rollOutLayer.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutAbort);
         this.panel.abortLayer.rollOutLayer.removeEventListener(MouseEvent.CLICK,this.onClickAbort);
         this.panel.abortLayer.rollOutLayer.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMoveDragItem);
         this.layoutManager.isoScreen.isoWorld.isoWorldMouseUpSignal.remove(this.onWorldMouseUpLeave);
         this.layoutManager.isoScreen.isoWorld.isoObjectNewObjectOnMapSignal.remove(this.onNewObjectIsOnMap);
         this.layoutManager.isoScreen.isoWorld.changeWorldState(GalaxyIsoWorld.WORLDSTATE_RUN);
      }
      
      private function setPanelMode(param1:int) : void
      {
         switch(param1)
         {
            case this.NORMAL_MODE:
               this.panel.abortLayer.visible = false;
               this.panel.panelLayer.visible = true;
               break;
            case this.PLACE_BUILDING_MODE:
               this.panel.abortLayer.visible = true;
               this.panel.panelLayer.visible = false;
         }
      }
      
      private function get isoMouse() : GalaxyIsoMouse
      {
         return this.layoutManager.isoScreen.isoWorld.mouse as GalaxyIsoMouse;
      }
   }
}

