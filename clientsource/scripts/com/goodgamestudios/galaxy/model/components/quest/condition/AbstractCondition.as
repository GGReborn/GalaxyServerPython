package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   
   public class AbstractCondition
   {
      
      private var type:String;
      
      public var id:int;
      
      public var requiredValue:Number;
      
      public var isDone:Boolean = false;
      
      private var _progress:Number = 0;
      
      private var _isPossibleToSatisfy:Boolean = true;
      
      protected const SEPERATOR_COLON:String = ":";
      
      protected const TARGET_A:String = "targetA";
      
      protected const TARGET_B:String = "targetB";
      
      protected const TARGET_C:String = "targetC";
      
      protected const TARGET_D:String = "targetD";
      
      protected const TARGET_E:String = "targetE";
      
      protected const TARGET_F:String = "targetF";
      
      public function AbstractCondition()
      {
         super();
      }
      
      public function parseCondition(param1:Array) : void
      {
         var _loc2_:Array = (param1.shift() as String).split(this.SEPERATOR_COLON);
         this.id = _loc2_[0];
         this.type = _loc2_[1];
         var _loc3_:Array = (param1.shift() as String).split(this.SEPERATOR_COLON);
         this.requiredValue = _loc3_[1];
      }
      
      public function getConditionTextID() : String
      {
         return this.createTextIDbyParams([]);
      }
      
      public function getConditionTextParams() : Array
      {
         return null;
      }
      
      public function getNextKeyValuePair(param1:Array) : Array
      {
         return (param1.shift() as String).split(this.SEPERATOR_COLON);
      }
      
      public function set progress(param1:Number) : void
      {
         this._progress = param1;
         if(this._progress >= this.requiredValue)
         {
            this.isDone = true;
         }
      }
      
      public function get progress() : Number
      {
         return this._progress;
      }
      
      public function get symbol() : Class
      {
         return null;
      }
      
      protected function getFactionTextId(param1:String) : String
      {
         return param1 + Constants_XML_Ids.NAMES_FACTION;
      }
      
      protected function getResourceTextID(param1:String) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case Constants_Resources.ENERGY:
               _loc2_ = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
               break;
            case Constants_Resources.SILICON:
               _loc2_ = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
               break;
            case Constants_Resources.TITAN:
               _loc2_ = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
         }
         return _loc2_;
      }
      
      protected function getItemNamebyBaseID(param1:int) : String
      {
         var _loc2_:String = null;
         var _loc3_:WodElementVO = GalaxyModel.worldObjectData.wodXmlElements[param1] as WodElementVO;
         if(_loc3_.group == GalaxyWorldObjectCreator.GROUP_BUILDING)
         {
            _loc2_ = param1 + Constants_XML_Ids.BUILDING_NAME;
         }
         else if(_loc3_.group == GalaxyWorldObjectCreator.GROUP_UNIT)
         {
            _loc2_ = param1 + Constants_XML_Ids.UNIT_NAME;
         }
         return _loc2_;
      }
      
      protected function createTextIDbyParams(param1:Array) : String
      {
         var _loc5_:* = undefined;
         var _loc2_:String = "0";
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = param1[_loc4_];
            _loc3_++;
            if(!(_loc5_ == null || _loc5_ is Number && isNaN(_loc5_)))
            {
               _loc2_ = _loc2_.concat(String(_loc3_));
            }
            _loc4_++;
         }
         return _loc2_ + "_" + Constants_XML_Ids.CONDITION_BASE_TEXT_ID + this.type.toLocaleLowerCase();
      }
      
      public function getImpossibleToSatisfyTextId() : String
      {
         return null;
      }
      
      public function get isPossibleToSatisfy() : Boolean
      {
         this.checkAndSetPossibility();
         return this._isPossibleToSatisfy;
      }
      
      public function set isPossibleToSatisfy(param1:Boolean) : void
      {
         this._isPossibleToSatisfy = param1;
      }
      
      protected function checkAndSetPossibility() : void
      {
      }
   }
}

