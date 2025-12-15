package com.goodgamestudios.galaxy.model.components.portalwarp
{
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxyPortalWarpData extends GalaxyBasicData
   {
      
      public static const NUM_WARPS:int = 3;
      
      private var _warpList:Vector.<PortalWarpVO>;
      
      public var warpStatusChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var warpsProgressedSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyPortalWarpData()
      {
         super();
         updateInterval = 500;
      }
      
      public function parseWPD(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:PortalWarpVO = null;
         this.destroy();
         for each(_loc2_ in param1.PW)
         {
            _loc3_ = new PortalWarpVO();
            _loc3_.id = _loc2_.ID;
            _loc3_.setProgress(_loc2_.PIS,_loc2_.RIS);
            this._warpList.push(_loc3_);
         }
         this._warpList.sort(this.sortByProgress);
         this.warpStatusChangedSignal.signal();
      }
      
      public function get portalWarpEmpty() : Boolean
      {
         var _loc2_:PortalWarpVO = null;
         var _loc1_:Boolean = true;
         for each(_loc2_ in this._warpList)
         {
            if(_loc2_.isLoaded)
            {
               _loc1_ = false;
            }
         }
         return _loc1_;
      }
      
      private function getWarpById(param1:int) : PortalWarpVO
      {
         var _loc2_:PortalWarpVO = null;
         for each(_loc2_ in this._warpList)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function sortByProgress(param1:PortalWarpVO, param2:PortalWarpVO) : Number
      {
         if(param1.progress > param2.progress)
         {
            return -1;
         }
         if(param1.progress < param2.progress)
         {
            return 1;
         }
         return 0;
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         var _loc2_:PortalWarpVO = null;
         var _loc3_:Boolean = false;
         for each(_loc2_ in this._warpList)
         {
            _loc3_ = _loc2_.isLoaded;
            _loc2_.updateProgress(param1);
            if(_loc3_ != _loc2_.isLoaded)
            {
               this.warpStatusChangedSignal.signal();
            }
         }
         this.warpsProgressedSignal.signal();
      }
      
      public function get hasLoadedWarp() : Boolean
      {
         var _loc1_:PortalWarpVO = null;
         for each(_loc1_ in this._warpList)
         {
            if(_loc1_.isLoaded)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get warpList() : Vector.<PortalWarpVO>
      {
         return this._warpList;
      }
      
      override public function destroy() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PortalWarpVO = null;
         if(this._warpList)
         {
            _loc1_ = int(this._warpList.length - 1);
            while(_loc1_ >= 0)
            {
               _loc2_ = this._warpList.splice(_loc1_,1)[0];
               _loc2_ = null;
               _loc1_--;
            }
         }
         this._warpList = new Vector.<PortalWarpVO>();
         super.destroy();
      }
   }
}

