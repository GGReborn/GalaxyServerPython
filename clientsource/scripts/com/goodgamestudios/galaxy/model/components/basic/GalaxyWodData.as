package com.goodgamestudios.galaxy.model.components.basic
{
   import com.adobe.utils.DictionaryUtil;
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.VersionInformation;
   import com.goodgamestudios.basic.model.components.BasicWodData;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AvailabilityComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ResearchComponent;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.utils.Dictionary;
   
   public class GalaxyWodData extends BasicWodData
   {
      
      public static const TECHS:String = "techs";
      
      public static const MODULES:String = "modules";
      
      public static const UNITS:String = "units";
      
      public static const WODS:String = "wods";
      
      public static const DISTANCEWEAPONS:String = "distanceweapons";
      
      public static const BOOSTERS:String = "boosters";
      
      public static const CONSUMABLES:String = "consumables";
      
      public static const QUESTS:String = "quests";
      
      public static const ALLIANCE_EFFECTS:String = "allianceeffects";
      
      public static const EXPANSIONS:String = "expansions";
      
      public static const ONLINETIMES:String = "onlinetimes";
      
      public static const DAILYCHECKINS:String = "dailycheckins";
      
      public static const AMMOS:String = "ammunitions";
      
      protected var _wodXmlElements:Dictionary;
      
      protected var _wodXmlElementsByNode:Dictionary;
      
      protected var _worldObjectCreator:GalaxyWorldObjectCreator;
      
      private var versionXmlInfo:VersionInformation = VersionInformation.versionInstance;
      
      public function GalaxyWodData(param1:XML)
      {
         super(param1);
         this.versionXmlInfo.parseItemXML(param1);
         this.worldObjectCreator = new GalaxyWorldObjectCreator();
         this._wodXmlElements = new Dictionary();
         this._wodXmlElementsByNode = new Dictionary();
         this.parseVOFromWODXml(MODULES);
         this.parseVOFromWODXml(TECHS);
         this.parseVOFromWODXml(UNITS);
         this.parseVOFromWODXml(WODS);
         this.parseVOFromWODXml(DISTANCEWEAPONS);
         this.parseVOFromWODXml(BOOSTERS);
         this.parseVOFromWODXml(CONSUMABLES);
         this.parseVOFromWODXml(QUESTS);
         this.parseVOFromWODXml(ALLIANCE_EFFECTS);
         this.parseVOFromWODXml(EXPANSIONS);
         this.parseVOFromWODXml(EXPANSIONS);
         this.parseVOFromWODXml(ONLINETIMES);
         this.parseVOFromWODXml(DAILYCHECKINS);
         this.parseVOFromWODXml(AMMOS);
      }
      
      protected function parseVOFromWODXml(param1:String) : void
      {
         var wodXML:XMLList;
         var wodID:int = 0;
         var element:WodElementVO = null;
         var wodElement:XML = null;
         var node:String = param1;
         this._wodXmlElementsByNode[node] = [];
         wodXML = wodXML.child(node).elements();
         for each(wodElement in wodXML)
         {
            element = new WodElementVO();
            try
            {
               wodID = parseInt(wodElement.attribute("wodID"));
            }
            catch(e:Error)
            {
               continue;
            }
            element.wodID = wodID;
            element.name = wodElement.attribute("name");
            element.group = wodElement.attribute("group");
            element.type = wodElement.attribute("type");
            element.node = node;
            element.xmlElement = wodElement;
            this._wodXmlElements[wodID] = element;
            this._wodXmlElementsByNode[node][wodID] = element;
         }
      }
      
      public function createVObyWOD(param1:int) : VisualVO
      {
         var _loc2_:WodElementVO = this._wodXmlElements[param1];
         if(!_loc2_)
         {
            return null;
         }
         var _loc3_:VisualVO = this.worldObjectCreator.create(_loc2_);
         if(!_loc3_)
         {
            return null;
         }
         return _loc3_;
      }
      
      public function createVObyWodIdAndNode(param1:String, param2:int) : VisualVO
      {
         var _loc3_:Array = this._wodXmlElementsByNode[param1] as Array;
         if(_loc3_ == null)
         {
            return null;
         }
         var _loc4_:WodElementVO = _loc3_[param2];
         if(!_loc4_)
         {
            return null;
         }
         var _loc5_:VisualVO = this.worldObjectCreator.create(_loc4_);
         if(!_loc5_)
         {
            return null;
         }
         return _loc5_;
      }
      
      public function searchVOByWOD(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:WodElementVO = this._wodXmlElements[param1];
         return _loc3_ != null;
      }
      
      public function getWodListOffSameType(param1:int) : Vector.<int>
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:BaseDefinitionComponent = null;
         var _loc4_:Vector.<int> = new Vector.<int>();
         _loc2_ = this.createVObyWOD(param1) as GalaxyWorldObjectVO;
         _loc3_ = _loc2_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         _loc4_.push(_loc2_.wodId);
         while(DictionaryUtil.containsKey(this._wodXmlElements,_loc2_.wodId + 1))
         {
            _loc2_ = this.createVObyWOD(_loc2_.wodId + 1) as GalaxyWorldObjectVO;
            _loc3_ = _loc2_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            if(_loc3_.baseID == param1)
            {
               _loc4_.push(_loc2_.wodId);
            }
            _loc2_.destroy();
         }
         _loc2_.destroy();
         return _loc4_;
      }
      
      public function getWodofHighestExpansion(param1:int) : int
      {
         var _loc2_:Vector.<int> = this.getWodListOffSameType(param1);
         return _loc2_[_loc2_.length - 1];
      }
      
      public function getWodWithExpansionLevel(param1:int, param2:int) : int
      {
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc5_:int = 0;
         var _loc3_:Vector.<int> = this.getWodListOffSameType(param1);
         for each(_loc5_ in _loc3_)
         {
            _loc4_ = this.createVObyWOD(_loc5_) as GalaxyWorldObjectVO;
            if((_loc4_.getComponent(LevelComponent.TYPE) as LevelComponent).level == param2)
            {
               param2 = _loc5_;
               break;
            }
         }
         return param2;
      }
      
      public function getAvailableItems(param1:Vector.<GalaxyWorldObjectVO>, param2:Vector.<GalaxyWorldObjectVO>) : Vector.<GalaxyWorldObjectVO>
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc6_:BaseDefinitionComponent = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc8_:GalaxyWorldObjectVO = null;
         var _loc9_:int = 0;
         var _loc10_:ResearchComponent = null;
         var _loc11_:int = 0;
         var _loc12_:GalaxyWorldObjectVO = null;
         var _loc13_:BaseDefinitionComponent = null;
         var _loc14_:GalaxyWorldObjectVO = null;
         var _loc15_:AvailabilityComponent = null;
         var _loc4_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         var _loc5_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc3_ in param2)
         {
            _loc5_.push(this.createVObyWOD(_loc3_.wodId));
         }
         for each(_loc3_ in param2)
         {
            for each(_loc8_ in param1)
            {
               _loc10_ = _loc3_.getComponent(ResearchComponent.TYPE) as ResearchComponent;
               if(_loc10_)
               {
                  _loc9_ = _loc10_.unlocksWodID;
               }
               else
               {
                  _loc9_ = _loc3_.wodId;
               }
               if(_loc8_.wodId == _loc9_)
               {
                  _loc4_.push(_loc3_);
                  _loc6_ = _loc3_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
                  _loc11_ = 0;
                  while(_loc11_ < _loc5_.length)
                  {
                     _loc12_ = _loc5_[_loc11_];
                     if(_loc12_)
                     {
                        _loc13_ = _loc12_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
                        if(_loc6_.baseID == _loc13_.baseID)
                        {
                           _loc12_.destroy();
                           _loc5_[_loc11_] = null;
                        }
                     }
                     _loc11_++;
                  }
               }
            }
         }
         for each(_loc7_ in _loc5_)
         {
            if(_loc7_)
            {
               _loc6_ = _loc7_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
               if(_loc7_.wodId == _loc6_.baseID)
               {
                  _loc14_ = this.createVObyWOD(_loc7_.wodId) as GalaxyWorldObjectVO;
                  _loc15_ = _loc14_.getComponent(AvailabilityComponent.TYPE) as AvailabilityComponent;
                  _loc15_.hasToBeResearched = true;
                  _loc4_.push(_loc14_);
               }
            }
         }
         this.worldObjectCreator.disposeList(_loc5_);
         return _loc4_;
      }
      
      protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
      
      public function get worldObjectCreator() : GalaxyWorldObjectCreator
      {
         return this._worldObjectCreator;
      }
      
      public function set worldObjectCreator(param1:GalaxyWorldObjectCreator) : void
      {
         this._worldObjectCreator = param1;
      }
      
      public function get wodXmlElements() : Dictionary
      {
         return this._wodXmlElements;
      }
   }
}

