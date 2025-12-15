package com.pooling
{
   public interface IPoolable
   {
      
      function get destroyed() : Boolean;
      
      function renew(... rest) : void;
      
      function destroy() : void;
   }
}

