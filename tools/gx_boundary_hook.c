#include <stdint.h>
#include <string.h>
static uint8_t *ram, sig[16], capture[65536];
static uint32_t count, pcs[8192], opcodes[8192], captured;
__declspec(dllexport) void configure(void *p,const void *s){ram=p;memcpy(sig,s,16);}
__declspec(dllexport) void hook(int type,int width,unsigned addr,unsigned value){
 if(type==1 && (addr==0xff0064 || addr==0xff0308 || addr==0xff053a) && ram && !memcmp(ram+0x2a,sig,16)) {
  if(!captured){memcpy(capture,ram,65536);captured=1;}
  if(count<8192) { pcs[count]=addr; unsigned o=addr&0xffff; opcodes[count]=((unsigned)ram[o+1]<<8)|ram[o]; count++; }
 }
}
__declspec(dllexport) unsigned hits(void){return count;}
__declspec(dllexport) unsigned pc(unsigned i){return i<count?pcs[i]:0;}
__declspec(dllexport) unsigned opcode(unsigned i){return i<count?opcodes[i]:0;}
__declspec(dllexport) void *snapshot(void){return captured?capture:0;}
