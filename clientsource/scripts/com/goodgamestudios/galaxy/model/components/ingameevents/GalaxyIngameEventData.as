package com.goodgamestudios.galaxy.model.components.ingameevents
{
   import com.goodgamestudios.basic.model.components.BasicData;
   import com.goodgamestudios.galaxy.constants.shared.IngameEventType;
   import com.goodgamestudios.galaxy.model.components.ingameevents.helper.IsoEventPosCalculator;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IBaseIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IIsoIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.ISectorMapIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.BaseIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.GoroxExpansionIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.PrimeActionIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.PrimeTimeIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.WreckedCargoshipIngameEventProxy;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.signal.IntSignal;
   import flash.utils.Dictionary;
   
   public class GalaxyIngameEventData extends BasicData
   {
      
      public var eventStartedSignal:IntSignal = new IntSignal();
      
      public var eventActivatedSignal:IntSignal = new IntSignal();
      
      public var eventFinishedSignal:IntSignal = new IntSignal();
      
      private var _startedEvents:Dictionary;
      
      public var isoPosCalculator:IsoEventPosCalculator = new IsoEventPosCalculator();
      
      private var eventClassList:Dictionary = new Dictionary();
      
      public function GalaxyIngameEventData()
      {
         super();
         this.createEventList();
         updateInterval = 500;
      }
      
      public function createEventList() : void
      {
         this.eventClassList[IngameEventType.GOROXEXPANSION] = GoroxExpansionIngameEventProxy;
         this.eventClassList[IngameEventType.WRACKEDCARRIER] = WreckedCargoshipIngameEventProxy;
         this.eventClassList[IngameEventType.SPACECASHPRIMEACTION] = PrimeActionIngameEventProxy;
         this.eventClassList[IngameEventType.PRIMETIME] = PrimeTimeIngameEventProxy;
      }
      
      public function parseIES(param1:Object) : void
      {
         var _loc3_:IBaseIngameEventProxy = null;
         var _loc4_:int = 0;
         var _loc5_:Class = null;
         var _loc2_:int = int(param1.EI);
         if(this._startedEvents[_loc2_])
         {
            _loc3_ = this._startedEvents[_loc2_];
         }
         else
         {
            _loc4_ = int(param1.ET);
            _loc5_ = this.eventClassList[_loc4_];
            _loc3_ = new _loc5_();
            this._startedEvents[_loc2_] = _loc3_;
            _loc3_.setup();
         }
         _loc3_.parseBaseEventData(param1);
         _loc3_.parseSpecificEventData(param1);
         this.eventStartedSignal.signal(_loc2_);
         _loc3_.activateEvent();
      }
      
      public function parseIEF(param1:Object) : void
      {
         var _loc2_:int = int(param1.EI);
         var _loc3_:IBaseIngameEventProxy = this.getIngameEventbyID(_loc2_);
         if(_loc3_)
         {
            _loc3_.finishEvent();
            delete this._startedEvents[_loc3_.eventID];
            this.eventFinishedSignal.signal(_loc2_);
         }
      }
      
      public function parseIEP(param1:Object) : void
      {
         for each(param1 in param1.E)
         {
            this.parseIES(param1);
         }
      }
      
      public function getIngameEventbyID(param1:int) : IBaseIngameEventProxy
      {
         var _loc2_:IBaseIngameEventProxy = null;
         for each(_loc2_ in this._startedEvents)
         {
            if(_loc2_.eventID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getIsoEvents() : Vector.<IIsoIngameEventProxy>
      {
         var _loc2_:BaseIngameEventProxy = null;
         var _loc1_:Vector.<IIsoIngameEventProxy> = new Vector.<IIsoIngameEventProxy>();
         this.isoPosCalculator.init();
         for each(_loc2_ in this._startedEvents)
         {
            if(_loc2_ is IIsoIngameEventProxy)
            {
               _loc1_.push(_loc2_ as IIsoIngameEventProxy);
            }
         }
         return _loc1_;
      }
      
      public function getIsoEventVos() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc2_:BaseIngameEventProxy = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         this.isoPosCalculator.init();
         for each(_loc2_ in this._startedEvents)
         {
            if(_loc2_ is IIsoIngameEventProxy && (_loc2_ as IIsoIngameEventProxy).isStaticObject)
            {
               _loc1_.push((_loc2_ as IIsoIngameEventProxy).eventObjectVO);
            }
         }
         return _loc1_;
      }
      
      public function getEventProxyByVO(param1:GalaxyWorldObjectVO) : IBaseIngameEventProxy
      {
         var _loc2_:IBaseIngameEventProxy = null;
         for each(_loc2_ in this._startedEvents)
         {
            if(_loc2_ is IIsoIngameEventProxy && (_loc2_ as IIsoIngameEventProxy).eventObjectVO == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getSectorMapEvents() : Vector.<ISectorMapIngameEventProxy>
      {
         var _loc2_:BaseIngameEventProxy = null;
         var _loc1_:Vector.<ISectorMapIngameEventProxy> = new Vector.<ISectorMapIngameEventProxy>();
         for each(_loc2_ in this._startedEvents)
         {
            if(_loc2_ is ISectorMapIngameEventProxy)
            {
               _loc1_.push(_loc2_ as ISectorMapIngameEventProxy);
            }
         }
         return _loc1_;
      }
      
      public function getEventProxyByBaseID(param1:int) : ISectorMapIngameEventProxy
      {
         var _loc2_:BaseIngameEventProxy = null;
         for each(_loc2_ in this._startedEvents)
         {
            if(_loc2_ is ISectorMapIngameEventProxy && (_loc2_ as ISectorMapIngameEventProxy).baseID == param1)
            {
               return _loc2_ as ISectorMapIngameEventProxy;
            }
         }
         return null;
      }
      
      public function get activ() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:BaseIngameEventProxy = null;
         for each(_loc2_ in this._startedEvents)
         {
            _loc1_++;
         }
         return _loc1_ > 0;
      }
      
      public function get startedEvents() : Dictionary
      {
         return this._startedEvents;
      }
      
      public function showEventPanels() : void
      {
         var _loc1_:IBaseIngameEventProxy = null;
         for each(_loc1_ in this._startedEvents)
         {
            _loc1_.showEventPanel();
         }
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         var _loc2_:IBaseIngameEventProxy = null;
         for each(_loc2_ in this._startedEvents)
         {
            _loc2_.update(param1);
         }
      }
      
      override public function destroy() : void
      {
         var _loc1_:IBaseIngameEventProxy = null;
         for each(_loc1_ in this._startedEvents)
         {
            _loc1_.finishEvent();
            delete this._startedEvents[_loc1_.eventID];
            _loc1_ = null;
         }
         this._startedEvents = new Dictionary();
      }
   }
}

