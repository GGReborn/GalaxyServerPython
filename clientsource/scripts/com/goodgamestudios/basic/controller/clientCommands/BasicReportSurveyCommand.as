package com.goodgamestudios.basic.controller.clientCommands
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.commanding.SimpleCommand;
   
   public class BasicReportSurveyCommand extends SimpleCommand
   {
      
      public function BasicReportSurveyCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:uint = uint(param1[0]);
         var _loc3_:int = int(param1[1]);
         var _loc4_:int = int(param1[2]);
         var _loc5_:int = int(param1[3]);
         var _loc6_:int = int(param1[4]);
         var _loc7_:Boolean = Boolean(param1[5]);
         var _loc8_:Boolean = Boolean(param1[6]);
         var _loc9_:Array = param1[7];
         BasicModel.smartfoxClient.sendMessage(BasicSmartfoxConstants.C2S_REPORT_SURVEY,[_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_ ? 1 : 0,_loc8_ ? 1 : 0,com.adobe.serialization.json.JSON.encode(_loc9_)]);
      }
   }
}

