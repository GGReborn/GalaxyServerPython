package com.goodgamestudios.galaxy.view.dialogs.worldobject.properties
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxyWorldObjectCancelDialogProperties extends GalaxyWorldObjectDialogProperties
   {
      
      public var title:String;
      
      public var copy:String;
      
      public var buttonLabel_yes:String;
      
      public var buttonTT_yes:String;
      
      public var buttonLabel_no:String;
      
      public var amount:int;
      
      public var closerSignal:NoneValueSignal;
      
      public function GalaxyWorldObjectCancelDialogProperties(param1:int, param2:GalaxyWorldObjectVO, param3:String, param4:String, param5:String, param6:String, param7:Function = null, param8:Function = null, param9:NoneValueSignal = null, param10:String = "generic_btn_cancel")
      {
         this.title = param3;
         this.copy = param4;
         this.buttonLabel_yes = param5;
         this.buttonTT_yes = param6;
         this.amount = param1;
         this.buttonLabel_no = param10;
         this.closerSignal = param9;
         super(param2,param7,param8);
      }
   }
}

