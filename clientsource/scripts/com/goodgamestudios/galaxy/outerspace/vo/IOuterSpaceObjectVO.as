package com.goodgamestudios.galaxy.outerspace.vo
{
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerInfoVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.signal.StringSignal;
   
   public interface IOuterSpaceObjectVO
   {
      
      function parseObjectInfo(param1:Object, param2:int) : void;
      
      function parseShieldInfo(param1:Object) : void;
      
      function parseRepairInfo(param1:Number) : void;
      
      function set stationNameString(param1:String) : void;
      
      function get stationNameString() : String;
      
      function get objectID() : Number;
      
      function get x() : int;
      
      function set x(param1:int) : void;
      
      function get y() : int;
      
      function set y(param1:int) : void;
      
      function get ownerInfo() : OwnerInfoVO;
      
      function set ownerInfo(param1:OwnerInfoVO) : void;
      
      function get objectType() : int;
      
      function get isOwnMapobject() : Boolean;
      
      function get canBeVisited() : Boolean;
      
      function get isShieldProtected() : Boolean;
      
      function get formattedShieldTime() : String;
      
      function update(param1:Number) : void;
      
      function get remainingShieldTimeSignal() : StringSignal;
      
      function get shieldLapsedSignal() : NoneValueSignal;
      
      function get isRepairingBuildings() : Boolean;
      
      function get formattedRemainingRepairTime() : String;
      
      function get remaingRepairTimeSignal() : StringSignal;
   }
}

