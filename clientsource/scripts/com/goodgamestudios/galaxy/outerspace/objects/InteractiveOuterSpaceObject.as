package com.goodgamestudios.galaxy.outerspace.objects
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.map.GalaxyOuterSpaceSectorMap;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.InteractiveOuterSpaceObjectVO;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class InteractiveOuterSpaceObject extends BasicOuterSpaceObject
   {
      
      private var _hasRingMenu:Boolean = false;
      
      public function InteractiveOuterSpaceObject()
      {
         super();
      }
      
      public function get interactiveOuterSpaceObjectVO() : IOuterSpaceObjectVO
      {
         return vo as IOuterSpaceObjectVO;
      }
      
      override public function remove() : void
      {
         this.removeMouseListener();
         (this.interactiveOuterSpaceObjectVO as InteractiveOuterSpaceObjectVO).visibilitySignal.remove(this.onChangeVisibility);
         super.remove();
      }
      
      protected function onChangeVisibility(param1:Boolean) : void
      {
         disp.visible = param1;
      }
      
      protected function get isOwnMapobject() : Boolean
      {
         return Boolean(this.interactiveOuterSpaceObjectVO.ownerInfo) && this.interactiveOuterSpaceObjectVO.ownerInfo.playerID == GalaxyModel.userData.playerID;
      }
      
      public function addMouseListener() : void
      {
         if(disp)
         {
            disp.mouseChildren = true;
            disp.mouseEnabled = true;
            objectLayer.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
            objectLayer.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
            objectLayer.addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
            objectLayer.addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
            objectLayer.doubleClickEnabled = true;
            objectLayer.mouseEnabled = true;
            objectLayer.buttonMode = true;
         }
      }
      
      public function removeMouseListener() : void
      {
         objectLayer.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         objectLayer.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         objectLayer.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         objectLayer.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
      }
      
      protected function showOwnerLines() : void
      {
         var _loc1_:Point = null;
         if(this.interactiveOuterSpaceObjectVO.ownerInfo && this.interactiveOuterSpaceObjectVO.ownerInfo.stationsPosList && this.interactiveOuterSpaceObjectVO.ownerInfo.stationsPosList.length > 0)
         {
            _loc1_ = new Point(this.interactiveOuterSpaceObjectVO.ownerInfo.stationsPosList[0].x,this.interactiveOuterSpaceObjectVO.ownerInfo.stationsPosList[0].y);
            (outerSpaceMap as GalaxyOuterSpaceSectorMap).showLines(_loc1_,this.interactiveOuterSpaceObjectVO.ownerInfo.stationsPosList,this.getOwnerLineColor());
         }
      }
      
      protected function getOwnerLineColor() : uint
      {
         return 5551034;
      }
      
      public function onMouseDown(param1:MouseEvent) : void
      {
      }
      
      public function onMouseUp(param1:MouseEvent) : void
      {
         this.showRingMenu();
      }
      
      public function showRingMenu() : void
      {
         outerSpaceMap.showRingMenuSignal.signal([this,this.interactiveOuterSpaceObjectVO.objectType]);
      }
      
      public function onRollOut(param1:MouseEvent) : void
      {
         outerSpaceMap.mouse.objectUnderMouse = null;
      }
      
      public function onRollOver(param1:MouseEvent) : void
      {
         outerSpaceMap.mouse.objectUnderMouse = this;
      }
      
      override public function get hasRingMenu() : Boolean
      {
         return this._hasRingMenu;
      }
      
      override public function set hasRingMenu(param1:Boolean) : void
      {
         this._hasRingMenu = param1;
      }
      
      public function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

