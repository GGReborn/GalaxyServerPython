package com.goodgamestudios.net
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.Socket;
   import flash.utils.getTimer;
   
   public class PingTest
   {
      
      private var ip:String;
      
      private var port:uint;
      
      private var time_start:Number;
      
      private var time_stop:Number;
      
      private var callback:Function;
      
      private var socket:Socket;
      
      public function PingTest(param1:String, param2:uint, param3:Function)
      {
         super();
         this.ip = param1;
         this.port = param2;
         this.callback = param3;
         this.socket = new Socket();
         this.addListeners();
         this.ping();
      }
      
      private function ping() : void
      {
         this.time_start = getTimer();
         this.socket.connect(this.ip,this.port);
      }
      
      private function connectHandler(param1:Event) : void
      {
         this.time_stop = getTimer();
         var _loc2_:Number = this.time_stop - this.time_start;
         this.callback(_loc2_);
         this.disposeSocket();
      }
      
      private function closeHandler(param1:Event) : void
      {
         this.disposeSocket();
      }
      
      private function ioErrorHandler(param1:IOErrorEvent) : void
      {
         this.disposeSocket();
      }
      
      private function securityErrorHandler(param1:SecurityErrorEvent) : void
      {
         this.disposeSocket();
      }
      
      private function socketDataHandler(param1:ProgressEvent) : void
      {
         this.disposeSocket();
      }
      
      private function disposeSocket() : void
      {
         this.removeListeners();
         this.socket.close();
      }
      
      private function addListeners() : void
      {
         this.socket.addEventListener(Event.CLOSE,this.closeHandler);
         this.socket.addEventListener(Event.CONNECT,this.connectHandler);
         this.socket.addEventListener(IOErrorEvent.IO_ERROR,this.ioErrorHandler);
         this.socket.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.securityErrorHandler);
         this.socket.addEventListener(ProgressEvent.SOCKET_DATA,this.socketDataHandler);
      }
      
      private function removeListeners() : void
      {
         this.socket.removeEventListener(Event.CLOSE,this.closeHandler);
         this.socket.removeEventListener(Event.CONNECT,this.connectHandler);
         this.socket.removeEventListener(IOErrorEvent.IO_ERROR,this.ioErrorHandler);
         this.socket.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,this.securityErrorHandler);
         this.socket.removeEventListener(ProgressEvent.SOCKET_DATA,this.socketDataHandler);
      }
   }
}

