package com.goodgamestudios.galaxy.constants.enums.bools
{
   import com.goodgamestudios.galaxy.constants.enums.basic.BooleanEnum;
   import com.goodgamestudios.galaxy.constants.enums.basic.DoNotInstantiate;
   
   public class TutorialArrowFlipEnum extends BooleanEnum
   {
      
      private static var _use:TutorialArrowFlipEnum;
      
      private static var _dontUse:TutorialArrowFlipEnum;
      
      public function TutorialArrowFlipEnum(param1:String, param2:int, param3:DoNotInstantiate)
      {
         super(param1,param2);
         if(param3 == null)
         {
            throwInstantiationError();
         }
      }
      
      public static function get Use() : TutorialArrowFlipEnum
      {
         if(_use == null)
         {
            _use = new TutorialArrowFlipEnum("Use",1,new DoNotInstantiate());
         }
         return _use;
      }
      
      public static function get DontUse() : TutorialArrowFlipEnum
      {
         if(_dontUse == null)
         {
            _dontUse = new TutorialArrowFlipEnum("DontUse",0,new DoNotInstantiate());
         }
         return _dontUse;
      }
   }
}

