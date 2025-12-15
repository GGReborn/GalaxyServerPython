package com.goodgamestudios.galaxy.model.components.honor.time
{
   import com.goodgamestudios.basic.model.components.BasicData;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.controller.commandVO.honor.C2SHonorCycleRestTimeVO;
   import com.goodgamestudios.galaxy.controller.commandVO.honor.C2SHonorPastCyclesVO;
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.honor.C2SHonorCycleAllianceRankingListVO;
   import com.goodgamestudios.galaxy.controller.commandVO.ranking.honor.C2SHonorCyclePlayerRankingListVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.signal.NumberSignal;
   import flash.utils.getTimer;
   
   public class GalaxyHonorCycleTimeData extends BasicData
   {
      
      private var _honorRestTimeSignal:NumberSignal = new NumberSignal();
      
      private var _restTimeInMilliSeconds:Number;
      
      public function GalaxyHonorCycleTimeData()
      {
         super();
         updateInterval = 500;
         this.destroy();
      }
      
      public function parseHCR(param1:Object) : void
      {
         this._restTimeInMilliSeconds = param1.S * Constants_Time.SEC2MILLISEC;
         this._restTimeInMilliSeconds = Math.abs(this._restTimeInMilliSeconds);
         this._restTimeInMilliSeconds += getTimer();
         this._restTimeInMilliSeconds += int(Math.random() * 2000);
      }
      
      override public function executeUpdate(param1:Number) : void
      {
         super.executeUpdate(param1);
         if(this._restTimeInMilliSeconds > 0)
         {
            this._honorRestTimeSignal.signal(this.restTimeInMilliSeconds);
            if(param1 >= this._restTimeInMilliSeconds)
            {
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorCycleAllianceRankingListVO(1));
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorCyclePlayerRankingListVO(1));
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorPastCyclesVO());
               this.askForRestTime();
               this._restTimeInMilliSeconds = param1 + 2000;
            }
         }
      }
      
      public function get honorRestTimeSignal() : NumberSignal
      {
         if(!this._restTimeInMilliSeconds)
         {
            this.askForRestTime();
         }
         return this._honorRestTimeSignal;
      }
      
      private function askForRestTime() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SHonorCycleRestTimeVO());
      }
      
      public function get restTimeInMilliSeconds() : Number
      {
         return this._restTimeInMilliSeconds - getTimer();
      }
      
      override public function destroy() : void
      {
         this._restTimeInMilliSeconds = 0;
         super.destroy();
      }
   }
}

