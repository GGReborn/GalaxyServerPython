package com.goodgamestudios.galaxy.outerspace.objects.sector
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.outerspace.map.GalaxyOuterSpaceSectorMap;
   import com.goodgamestudios.galaxy.outerspace.objects.BasicOuterSpaceObject;
   import com.goodgamestudios.galaxy.outerspace.objects.InteractiveOuterSpaceObject;
   import com.goodgamestudios.galaxy.outerspace.objects.VisualOuterSpaceElement;
   import com.goodgamestudios.galaxy.outerspace.vo.BasicOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.sector.BasicSectorVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.rendering.GoodgameBitmapEngine;
   import com.goodgamestudios.rendering.clip.GoodgameBitmapClipExternal;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   import com.goodgamestudios.rendering.container.BitmapClipContainer;
   import com.goodgamestudios.rendering.container.IClipContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.getDefinitionByName;
   
   public class BasicSector extends VisualOuterSpaceElement
   {
      
      private var _objectLayer:GoodgameMovieClip;
      
      private var _allObjectsVE:Array = [];
      
      public function BasicSector()
      {
         super();
      }
      
      public function getObjectVEByAbsolutXY(param1:Point) : InteractiveOuterSpaceObject
      {
         var _loc3_:InteractiveOuterSpaceObject = null;
         var _loc2_:int = 0;
         while(_loc2_ < this._allObjectsVE.length)
         {
            if(this._allObjectsVE[_loc2_] is InteractiveOuterSpaceObject)
            {
               _loc3_ = this._allObjectsVE[_loc2_];
               if(_loc3_)
               {
                  if(param1.x == _loc3_.interactiveOuterSpaceObjectVO.x && param1.y == _loc3_.interactiveOuterSpaceObjectVO.y)
                  {
                     return this._allObjectsVE[_loc2_];
                  }
               }
            }
            _loc2_++;
         }
         return null;
      }
      
      override protected function initVisualRep() : void
      {
         var _loc4_:int = 0;
         var _loc6_:IExternalClipSource = null;
         var _loc7_:IGoodgameClip = null;
         if(!disp)
         {
            disp = new Sprite();
         }
         var _loc1_:IClipContainer = new BitmapClipContainer();
         disp.addChild(_loc1_.asDisplayObject());
         this._objectLayer = new GoodgameMovieClip();
         disp.addChild(this._objectLayer);
         var _loc2_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("OuterSpaceSectorAssets");
         var _loc3_:String = "OuterSpaceSectorGrid";
         var _loc5_:int = 0;
         while(_loc5_ < 4)
         {
            _loc6_ = GoodgameBitmapEngine.clipFactory.getExternalClipSource(_loc3_,_loc2_);
            if(!_loc6_.isLoaded)
            {
               _loc6_.clipLoadedAndConverted.addOnce(this.objectBitmapClipIsLoaded);
            }
            else
            {
               this.objectBitmapClipIsLoaded(_loc6_);
            }
            _loc4_ = Math.floor(_loc5_ / 2);
            _loc7_ = new GoodgameBitmapClipExternal(_loc6_,1,true);
            _loc7_.x = _loc5_ % 2 * (Constants_Outerspace.SECTOR_SIZE_X / 2);
            _loc7_.y = _loc4_ * (Constants_Outerspace.SECTOR_SIZE_X / 2);
            _loc1_.addItem(_loc7_);
            _loc5_++;
         }
      }
      
      protected function objectBitmapClipIsLoaded(param1:IExternalClipSource) : void
      {
      }
      
      override public function initialize(param1:VisualVO, param2:GalaxyOuterSpaceSectorMap) : void
      {
         super.initialize(param1,param2);
         this.sectorVO.isVisibleOnMap = true;
         this.sectorVO.updateValuesFromServerSignal.add(this.onValueObjectChange);
         this.sectorVO.newObjectOnSectorSignal.add(this.onNewObjectOnSector);
         this.sectorVO.updateObjectOnSectorSignal.add(this.onUpdateObjectOnSector);
      }
      
      private function onValueObjectChange(param1:VisualVO) : void
      {
         if(!this.sectorVO.isVisibleOnMap)
         {
            disp.visible = false;
         }
         else
         {
            disp.visible = true;
            this.updateVisualPos();
         }
      }
      
      private function onNewObjectOnSector(param1:VisualVO) : void
      {
         this.drawObject(param1 as BasicOuterSpaceObjectVO);
      }
      
      private function onUpdateObjectOnSector(param1:VisualVO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:InteractiveOuterSpaceObject = null;
         for each(_loc3_ in this._allObjectsVE)
         {
            if(_loc3_.basicObjectVO.x == param1.x && _loc3_.basicObjectVO.y == param1.y)
            {
               _loc3_.basicObjectVO.updateValuesFromServerSignal.signal(param1);
               _loc2_ = true;
            }
         }
         if(!_loc2_)
         {
            this.onNewObjectOnSector(param1);
         }
      }
      
      private function updateVisualPos() : void
      {
         visualX = this.initialX;
         visualY = this.initialY;
      }
      
      private function drawObject(param1:BasicOuterSpaceObjectVO) : void
      {
         var _loc2_:VisualOuterSpaceElement = null;
         if(param1)
         {
            _loc2_ = this.addObjectToSector(param1);
         }
      }
      
      public function getObjectById(param1:int) : BasicOuterSpaceObject
      {
         var _loc2_:BasicOuterSpaceObject = null;
         for each(_loc2_ in this._allObjectsVE)
         {
            if(_loc2_.objectID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function addObjectToSector(param1:BasicOuterSpaceObjectVO) : VisualOuterSpaceElement
      {
         var _loc2_:VisualOuterSpaceElement = null;
         var _loc3_:Class = getDefinitionByName(this.objectClassPath + param1.group.toLowerCase() + "::" + param1.name + param1.group) as Class;
         _loc2_ = new _loc3_();
         _loc2_.initialize(param1,outerSpaceMap);
         this.addVisualElement(_loc2_);
         this._allObjectsVE.push(_loc2_);
         return _loc2_;
      }
      
      private function addVisualElement(param1:VisualOuterSpaceElement) : void
      {
         if(param1 is InteractiveOuterSpaceObject)
         {
            param1.addDispToLayer(this._objectLayer);
         }
      }
      
      public function get objectClassPath() : String
      {
         return Constants_Basic.WORLDMAP_OBJECT_CLASSPATH;
      }
      
      override public function get initialX() : Number
      {
         return vo.x;
      }
      
      override public function get initialY() : Number
      {
         return vo.y;
      }
      
      public function get sectorVO() : BasicSectorVO
      {
         return vo as BasicSectorVO;
      }
      
      override public function remove() : void
      {
         var _loc2_:InteractiveOuterSpaceObject = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._allObjectsVE.length)
         {
            _loc2_ = this._allObjectsVE[_loc1_] as InteractiveOuterSpaceObject;
            _loc2_.remove();
            _loc1_++;
         }
         this._objectLayer.clear();
         this.sectorVO.updateValuesFromServerSignal.remove(this.onValueObjectChange);
         this.sectorVO.newObjectOnSectorSignal.remove(this.onNewObjectOnSector);
         this.sectorVO.updateObjectOnSectorSignal.remove(this.onUpdateObjectOnSector);
         this.sectorVO.isVisibleOnMap = false;
         this._allObjectsVE = [];
         super.remove();
      }
   }
}

