package com.goodgamestudios.galaxy.constants.enums.bools
{
   import com.goodgamestudios.galaxy.constants.enums.basic.BooleanEnum;
   import com.goodgamestudios.galaxy.constants.enums.basic.DoNotInstantiate;
   
   public class TutorialArrowMirrowEnum extends BooleanEnum
   {
      
      private static var _use:TutorialArrowMirrowEnum;
      
      private static var _dontUse:TutorialArrowMirrowEnum;
      
      public function TutorialArrowMirrowEnum(param1:String, param2:int, param3:DoNotInstantiate)
      {
         super(param1,param2);
         if(param3 == null)
         {
            throwInstantiationError();
         }
      }
      
      public static function get Use() : TutorialArrowMirrowEnum
      {
         if(_use == null)
         {
            _use = new TutorialArrowMirrowEnum("Use",1,new DoNotInstantiate());
         }
         return _use;
      }
      
      public static function get DontUse() : TutorialArrowMirrowEnum
      {
         if(_dontUse == null)
         {
            _dontUse = new TutorialArrowMirrowEnum("DontUse",0,new DoNotInstantiate());
         }
         return _dontUse;
      }
   }
}

