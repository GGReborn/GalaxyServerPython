package com.goodgamestudios.galaxy.constants.enums
{
   import com.goodgamestudios.galaxy.constants.enums.basic.BasicEnum;
   import com.goodgamestudios.galaxy.constants.enums.basic.DoNotInstantiate;
   import com.goodgamestudios.galaxy.constants.shared.Faction;
   
   public class FactionType extends BasicEnum
   {
      
      private static var _servana:FactionType;
      
      private static var _luckyStarSystem:FactionType;
      
      private static var _protosyn:FactionType;
      
      public function FactionType(param1:String, param2:uint, param3:DoNotInstantiate)
      {
         super(param1,param2);
         if(param3 == null)
         {
            throwInstantiationError();
         }
      }
      
      public static function get Servana() : FactionType
      {
         if(_servana == null)
         {
            _servana = new FactionType("Servana",Faction.A,new DoNotInstantiate());
         }
         return _servana;
      }
      
      public static function get LuckyStarSystem() : FactionType
      {
         if(_luckyStarSystem == null)
         {
            _luckyStarSystem = new FactionType("LuckyStarSystem",Faction.B,new DoNotInstantiate());
         }
         return _luckyStarSystem;
      }
      
      public static function get Protosyn() : FactionType
      {
         if(_protosyn == null)
         {
            _protosyn = new FactionType("Protosyn",Faction.C,new DoNotInstantiate());
         }
         return _protosyn;
      }
   }
}

