package com.goodgamestudios.galaxy.model.components.tutorial.substeps
{
   public class SubStepVO
   {
      
      public var id:int;
      
      public var name:String;
      
      public var visibleId:int;
      
      public var textParams:Array;
      
      public var requirements:Array;
      
      public var executive:Function;
      
      public var visible:Boolean = true;
      
      public var done:Boolean = false;
      
      public function SubStepVO()
      {
         super();
      }
   }
}

