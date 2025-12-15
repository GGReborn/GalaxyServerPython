package com.goodgamestudios.isocore.vo
{
   import com.goodgamestudios.isocore.signal.visualvo.IsoVisualVOSignal;
   import com.goodgamestudios.math.MathBase;
   import flash.utils.describeType;
   
   public class VisualVO
   {
      
      protected var _objectID:int = -2147483648;
      
      protected var _wodId:int = -1;
      
      protected var _name:String;
      
      protected var _group:String;
      
      protected var _type:String;
      
      protected var _x:int = -1;
      
      protected var _y:int = -1;
      
      public var updateValuesFromServerSignal:IsoVisualVOSignal = new IsoVisualVOSignal();
      
      public function VisualVO()
      {
         super();
      }
      
      public function fillFromParamXML(param1:XML) : void
      {
         this._wodId = param1.attribute("wodID");
         this._name = param1.attribute("name");
         this._group = param1.attribute("group");
         this._type = param1.attribute("type");
      }
      
      public function loadFromParamObject(param1:Object) : void
      {
         this._objectID = param1.OID;
         this._x = param1.X;
         this._y = param1.Y;
      }
      
      public function updateValues(param1:Object = null) : void
      {
         if(param1)
         {
            this.loadFromParamObject(param1);
            this.dispatchValueObjectChangeSignal(param1);
         }
      }
      
      public function dispatchValueObjectChangeSignal(param1:Object) : void
      {
         if(!param1)
         {
            param1 = [];
         }
         this.updateValuesFromServerSignal.signal(this);
      }
      
      public function toXML() : XML
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc5_:XML = null;
         var _loc4_:XML = new XML("<" + this.group + "/>");
         _loc4_.@wodId = this._wodId;
         for each(_loc5_ in describeType(this).variable)
         {
            _loc1_ = _loc5_.@name.toString();
            _loc2_ = _loc5_.@type.toString();
            switch(_loc2_)
            {
               case "Boolean":
                  _loc3_ = this[_loc1_] ? "true" : "false";
                  break;
               case "String":
                  _loc3_ = this[_loc1_];
                  break;
               case "Number":
                  _loc3_ = MathBase.toFloatString(Number(this[_loc1_]),6);
                  break;
               case "int":
                  _loc3_ = int(this[_loc1_]).toString();
                  break;
               case "uint":
                  _loc3_ = uint(this[_loc1_]).toString();
            }
            _loc4_[_loc1_] = _loc3_;
         }
         return _loc4_;
      }
      
      public function populateFromXML(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:XML = describeType(this);
         for each(_loc2_ in _loc3_.variable)
         {
            this.setAttributeFromXML(_loc2_,param1);
         }
         for each(_loc2_ in _loc3_.accessor)
         {
            this.setAttributeFromXML(_loc2_,param1);
         }
      }
      
      private function setAttributeFromXML(param1:XML, param2:XML) : void
      {
         var _loc6_:Object = null;
         var _loc3_:String = param1.@name.toString();
         var _loc4_:String = param1.@type.toString();
         var _loc5_:String = param2.attribute(_loc3_);
         if(_loc5_ == null || _loc5_ == "")
         {
            return;
         }
         switch(_loc4_)
         {
            case "Boolean":
               _loc6_ = Boolean(_loc5_.toLowerCase() == "true");
               break;
            case "String":
               _loc6_ = _loc5_.toString();
               break;
            case "Number":
               _loc6_ = Number(_loc5_);
               break;
            case "int":
               _loc6_ = int(_loc5_);
               break;
            case "uint":
               _loc6_ = uint(_loc5_);
         }
         this[_loc3_] = _loc6_;
      }
      
      public function get objectID() : Number
      {
         return this._objectID;
      }
      
      public function set objectID(param1:Number) : void
      {
         this._objectID = param1;
      }
      
      public function get wodId() : int
      {
         return this._wodId;
      }
      
      public function set wodId(param1:int) : void
      {
         this._wodId = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get group() : String
      {
         return this._group;
      }
      
      public function set group(param1:String) : void
      {
         this._group = param1;
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function set type(param1:String) : void
      {
         this._type = param1;
      }
      
      public function getVisClassName() : String
      {
         if(this.type == "-")
         {
            return this.name + "_" + this.group;
         }
         return this.name + "_" + this.group + "_" + this.type;
      }
      
      public function get x() : int
      {
         return this._x;
      }
      
      public function set x(param1:int) : void
      {
         this._x = param1;
      }
      
      public function get y() : int
      {
         return this._y;
      }
      
      public function set y(param1:int) : void
      {
         this._y = param1;
      }
      
      public function destroy() : void
      {
         if(this.updateValuesFromServerSignal)
         {
            this.updateValuesFromServerSignal.removeAll();
         }
         this.updateValuesFromServerSignal = null;
      }
   }
}

