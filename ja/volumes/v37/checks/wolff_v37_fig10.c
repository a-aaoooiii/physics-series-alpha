#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static unsigned long long s=0x9E3779B97F4A7C15ULL;
static double rnd(void){ s^=s<<13; s^=s>>7; s^=s<<17; return (s>>11)*(1.0/9007199254740992.0);}
/* usage: wolff L T nequil nmeas seed snapfile corrfile rmax nclusters（1回の測定のあいだに作るクラスターの数を決めておく） */
/* 図10.2：L = 128、nequil = 2000、nmeas = 20000、nclusters は 3.0J で 1424、2.5J で 271、2.35J で 54（どれも平均で約 128² 個をひっくり返す数）。
   以前の版は「ひっくり返した数が N に届くまで」クラスターを作ってから測ったため、測る時刻がクラスターの大きさに引きずられ、G(r) が高く偏った（第37巻の審査で見つけて直した）。 */
int NCL=100;
int main(int argc,char**argv){ NCL=atoi(argv[9]);
  int L=atoi(argv[1]); double T=atof(argv[2]); long neq=atol(argv[3]), nme=atol(argv[4]); s+=atoll(argv[5]);
  const char*snap=argv[6]; const char*corr=argv[7]; int rmax=atoi(argv[8]);
  int N=L*L; int*sp=malloc(sizeof(int)*N); int*stack=malloc(sizeof(int)*N); char*in=calloc(N,1);
  for(int i=0;i<N;i++) sp[i]=(rnd()<0.5)?1:-1;
  double padd=1.0-exp(-2.0/T);
  double *G=calloc(rmax+1,sizeof(double)); long cnt=0;
  long total=neq+nme;
  for(long t=0;t<total;t++){
    /* one "sweep" = clusters until ~N spins flipped */
    long flipped=0; int ncl=0;
    while(ncl<NCL){ ncl++;
      int i0=(int)(rnd()*N); int s0=sp[i0]; int top=0; stack[top++]=i0; sp[i0]=-s0; flipped++;
      while(top){
        int i=stack[--top]; int r=i/L,c=i%L;
        int nb[4]={((r+1)%L)*L+c,((r-1+L)%L)*L+c,r*L+(c+1)%L,r*L+(c-1+L)%L};
        for(int k=0;k<4;k++){int j=nb[k]; if(sp[j]==s0 && rnd()<padd){sp[j]=-s0; stack[top++]=j; flipped++;}}
      }
    }
    if(t>=neq){
      for(int r=0;r<=rmax;r++){
        double acc=0;
        for(int i=0;i<N;i++){int rr=i/L,cc=i%L; acc+=sp[i]*(sp[rr*L+(cc+r)%L]+sp[((rr+r)%L)*L+cc]);}
        G[r]+=acc/(2.0*N);
      }
      cnt++;
    }
  }
  FILE*f=fopen(snap,"w"); for(int r=0;r<L;r++){for(int c=0;c<L;c++) fputc(sp[r*L+c]>0?'1':'0',f); fputc('\n',f);} fclose(f);
  f=fopen(corr,"w"); for(int r=0;r<=rmax;r++) fprintf(f,"%d %.6f\n",r,G[r]/cnt); fclose(f);
  return 0;
}
