package com.goodgamestudios.galaxy.view.components.buildlist
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.buildlist.ISlotVO;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.MovieClip;
   
   public class BasicBuildListItem
   {
      
      public var ITEM_SIZE:int = 60;
      
      public var ITEM_SPACE:int = 10;
      
      public var ITEM_SLOTSIZE:int = this.ITEM_SIZE + this.ITEM_SPACE;
      
      public var TARGET_MC_SIZE:int = this.ITEM_SIZE * 0.8;
      
      protected var _disp:MovieClip;
      
      protected var _pos:int;
      
      private var _oldPos:int;
      
      protected var _slotVO:ISlotVO;
      
      protected var _isSelected:Boolean = false;
      
      public function BasicBuildListItem(param1:MovieClip)
      {
         super();
         this._disp = param1;
         this._disp.bItem = this;
         this.isSelected = false;
      }
      
      public function initItem() : void
      {
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         this._isSelected = param1;
         if(this._disp.mc_selected)
         {
            this._disp.mc_selected.visible = this._isSelected;
         }
      }
      
      public function get isSelected() : Boolean
      {
         return this._isSelected;
      }
      
      public function addWodPic(param1:GoodgameMovieClip, param2:int) : void
      {
         param1.clear();
         if(param2 < 1)
         {
            return;
         }
         var _loc3_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,param2) as GalaxyWorldObjectVO;
         var _loc4_:StringComponent = _loc3_.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc4_.getPreviewClipClassName,param1,0,0,0.2);
      }
      
      protected function getClipSourceClass() : Class
      {
         return null;
      }
      
      protected function getAssetFileURL(param1:StringComponent) : String
      {
         return param1.assetFileURL;
      }
      
      protected function getClipClassName(param1:StringComponent) : String
      {
         return param1.objectClipClassName;
      }
      
      public function remove() : void
      {
      }
      
      public function setIcons() : void
      {
      }
      
      public function get hasItem() : Boolean
      {
         return false;
      }
      
      public function get isFree() : Boolean
      {
         return this.slotVO.isFree;
      }
      
      public function get isLocked() : Boolean
      {
         return this.slotVO.isLocked;
      }
      
      protected function get isFirst() : Boolean
      {
         return this._pos == 0;
      }
      
      public function get pos() : int
      {
         return this._pos;
      }
      
      public function set pos(param1:int) : void
      {
         this._pos = param1;
      }
      
      public function get disp() : MovieClip
      {
         return this._disp;
      }
      
      public function get slotVO() : ISlotVO
      {
         return this._slotVO;
      }
      
      public function set slotVO(param1:ISlotVO) : void
      {
         this._slotVO = param1;
      }
      
      public function get oldPos() : int
      {
         return this._oldPos;
      }
      
      public function set oldPos(param1:int) : void
      {
         this._oldPos = param1;
      }
      
      public function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

