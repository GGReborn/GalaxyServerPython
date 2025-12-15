package com.goodgamestudios.galaxy.constants.enums.bools
{
   import com.goodgamestudios.galaxy.constants.enums.basic.BooleanEnum;
   import com.goodgamestudios.galaxy.constants.enums.basic.DoNotInstantiate;
   
   public class TutorialArrowUseBoundsEnum extends BooleanEnum
   {
      
      private static var _use:TutorialArrowUseBoundsEnum;
      
      private static var _dontUse:TutorialArrowUseBoundsEnum;
      
      public function TutorialArrowUseBoundsEnum(param1:String, param2:int, param3:DoNotInstantiate)
      {
         super(param1,param2);
         if(param3 == null)
         {
            throwInstantiationError();
         }
      }
      
      public static function get Use() : TutorialArrowUseBoundsEnum
      {
         if(_use == null)
         {
            _use = new TutorialArrowUseBoundsEnum("Use",1,new DoNotInstantiate());
         }
         return _use;
      }
      
      public static function get DontUse() : TutorialArrowUseBoundsEnum
      {
         if(_dontUse == null)
         {
            _dontUse = new TutorialArrowUseBoundsEnum("DontUse",0,new DoNotInstantiate());
         }
         return _dontUse;
      }
   }
}

