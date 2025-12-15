package com.goodgamestudios.galaxy.constants.enums.bools
{
   import com.goodgamestudios.galaxy.constants.enums.basic.BooleanEnum;
   import com.goodgamestudios.galaxy.constants.enums.basic.DoNotInstantiate;
   
   public class UseInstantEnum extends BooleanEnum
   {
      
      private static var _use:UseInstantEnum;
      
      private static var _dontUse:UseInstantEnum;
      
      public function UseInstantEnum(param1:String, param2:int, param3:DoNotInstantiate)
      {
         super(param1,param2);
         if(param3 == null)
         {
            throwInstantiationError();
         }
      }
      
      public static function get Use() : UseInstantEnum
      {
         if(_use == null)
         {
            _use = new UseInstantEnum("Use",1,new DoNotInstantiate());
         }
         return _use;
      }
      
      public static function get DontUse() : UseInstantEnum
      {
         if(_dontUse == null)
         {
            _dontUse = new UseInstantEnum("DontUse",0,new DoNotInstantiate());
         }
         return _dontUse;
      }
   }
}

