package com.goodgamestudios.galaxy.model.components.owner
{
   import com.adobe.utils.DictionaryUtil;
   import com.goodgamestudios.galaxy.controller.commandVO.outerspace.C2SGetOwnerInfoVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerInfoVO;
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerStationListVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.utils.Dictionary;
   
   public class GalaxyOwnerData extends GalaxyBasicData
   {
      
      public var ownerInfoAddedSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _ownerInfo:Dictionary;
      
      public function GalaxyOwnerData()
      {
         super();
      }
      
      public function parseOwnerInfo(param1:Object) : OwnerInfoVO
      {
         var _loc3_:OwnerInfoVO = null;
         if(!param1)
         {
            return null;
         }
         var _loc2_:int = int(param1.OID);
         if(!this._ownerInfo[_loc2_])
         {
            _loc3_ = new OwnerInfoVO();
            _loc3_.fillFromParamObject(param1);
            this.addOwnerInfo(_loc3_);
            this.ownerInfoAddedSignal.signal();
            return _loc3_;
         }
         (this._ownerInfo[_loc2_] as OwnerInfoVO).fillFromParamObject(param1);
         this.ownerInfoAddedSignal.signal();
         return this._ownerInfo[_loc2_] as OwnerInfoVO;
      }
      
      public function parseOwnerList(param1:Array) : void
      {
         var _loc2_:OwnerInfoVO = null;
         var _loc3_:Object = null;
         for each(_loc3_ in param1)
         {
            _loc2_ = new OwnerInfoVO();
            _loc2_.fillFromParamObject(_loc3_);
            this.addOwnerInfo(_loc2_);
         }
      }
      
      public function addOwnerInfo(param1:OwnerInfoVO) : void
      {
         this._ownerInfo[param1.playerID] = param1;
      }
      
      public function getOwnerInfoVO(param1:int) : OwnerInfoVO
      {
         var _loc2_:OwnerInfoVO = null;
         if(param1 == GalaxyModel.userData.playerID)
         {
            _loc2_ = this.getOwnInfoVO();
         }
         else
         {
            _loc2_ = this._ownerInfo[param1] as OwnerInfoVO;
         }
         return _loc2_;
      }
      
      public function updateOwnerInfo(param1:int) : void
      {
         var _loc2_:Object = null;
         if(DictionaryUtil.containsKey(this._ownerInfo,param1))
         {
            _loc2_ = new Object();
            _loc2_.PID = param1;
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetOwnerInfoVO(_loc2_));
         }
      }
      
      public function getOwnerInfoVOByBaseId(param1:int) : OwnerInfoVO
      {
         var _loc2_:OwnerInfoVO = null;
         var _loc3_:OwnerStationListVO = null;
         for each(_loc2_ in this._ownerInfo)
         {
            for each(_loc3_ in _loc2_.stationsPosList)
            {
               if(_loc3_.id == param1)
               {
                  return _loc2_;
               }
            }
         }
         return _loc2_;
      }
      
      public function requestOwnerInfo(param1:int) : Boolean
      {
         if(this._ownerInfo[param1])
         {
            return false;
         }
         var _loc2_:Object = new Object();
         _loc2_.PID = param1;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetOwnerInfoVO(_loc2_));
         return true;
      }
      
      public function getOwnInfoVO() : OwnerInfoVO
      {
         var _loc1_:OwnerInfoVO = null;
         var _loc2_:Object = null;
         _loc1_ = this._ownerInfo[GalaxyModel.userData.playerID];
         if(_loc1_ == null)
         {
            _loc1_ = new OwnerInfoVO();
            _loc2_ = {
               "OID":GalaxyModel.userData.playerID,
               "N":GalaxyModel.userData.userName,
               "L":GalaxyModel.userData.userLevel
            };
            _loc1_.fillFromParamObject(_loc2_);
         }
         return _loc1_;
      }
      
      override public function destroy() : void
      {
         this._ownerInfo = new Dictionary();
         super.destroy();
      }
   }
}

