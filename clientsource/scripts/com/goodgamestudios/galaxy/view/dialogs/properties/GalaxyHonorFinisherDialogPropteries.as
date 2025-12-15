package com.goodgamestudios.galaxy.view.dialogs.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.model.components.honor.finisher.HonorFinisherVO;
   
   public class GalaxyHonorFinisherDialogPropteries extends BasicProperties
   {
      
      public var honorFinisherVO:HonorFinisherVO;
      
      public function GalaxyHonorFinisherDialogPropteries(param1:HonorFinisherVO)
      {
         this.honorFinisherVO = param1;
         super();
      }
   }
}

