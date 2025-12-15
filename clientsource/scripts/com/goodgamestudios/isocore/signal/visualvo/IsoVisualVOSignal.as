package com.goodgamestudios.isocore.signal.visualvo
{
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.signal.GoodgameSignal;
   
   public class IsoVisualVOSignal extends GoodgameSignal
   {
      
      public function IsoVisualVOSignal()
      {
         super(VisualVO);
      }
      
      public function signal(param1:VisualVO) : void
      {
         super.dispatch(param1);
      }
   }
}

