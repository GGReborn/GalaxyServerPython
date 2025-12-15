package com.goodgamestudios.galaxy.constants.enums.bools
{
   import com.goodgamestudios.galaxy.constants.enums.basic.BooleanEnum;
   import com.goodgamestudios.galaxy.constants.enums.basic.DoNotInstantiate;
   
   public class UseAdditionalPremiumEnum extends BooleanEnum
   {
      
      private static var _use:UseAdditionalPremiumEnum;
      
      private static var _dontUse:UseAdditionalPremiumEnum;
      
      public function UseAdditionalPremiumEnum(param1:String, param2:int, param3:DoNotInstantiate)
      {
         super(param1,param2);
         if(param3 == null)
         {
            throwInstantiationError();
         }
      }
      
      public static function get Use() : UseAdditionalPremiumEnum
      {
         if(_use == null)
         {
            _use = new UseAdditionalPremiumEnum("Use",1,new DoNotInstantiate());
         }
         return _use;
      }
      
      public static function get DontUse() : UseAdditionalPremiumEnum
      {
         if(_dontUse == null)
         {
            _dontUse = new UseAdditionalPremiumEnum("DontUse",0,new DoNotInstantiate());
         }
         return _dontUse;
      }
      
      public static function getEnumFor(param1:Boolean) : UseAdditionalPremiumEnum
      {
         if(param1)
         {
            return Use;
         }
         return DontUse;
      }
   }
}

