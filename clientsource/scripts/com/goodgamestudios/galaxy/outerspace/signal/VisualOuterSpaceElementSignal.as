package com.goodgamestudios.galaxy.outerspace.signal
{
   import com.goodgamestudios.galaxy.outerspace.objects.VisualOuterSpaceElement;
   import org.osflash.signals.Signal;
   
   public class VisualOuterSpaceElementSignal extends Signal
   {
      
      public function VisualOuterSpaceElementSignal()
      {
         super(VisualOuterSpaceElement);
      }
      
      public function signal(param1:VisualOuterSpaceElement) : void
      {
         super.dispatch(param1);
      }
   }
}

