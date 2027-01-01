/* 読み物 第37巻 図5.3 の右（三角格子）の配置を作る。ウォルフのクラスター法。
   格子点 (r, c) の隣は (r, c±1)、(r±1, c)、(r+1, c−1)、(r−1, c+1) の6つ（L×L、周りをつなぐ）。
   使い方: tri L T nequil nclusters seed snapfile （nequil 回ならしたあとの配置を書き出し、隣どうしの相関の平均も出す）
   図5.3 は tri 128 3.7706 3000 60 3 snap.txt（隣どうしの相関の平均 0.5863、近似なしの値 0.5865）。
   書き出した行 i（0〜54）の、列 (−⌊i/2⌋ + j) mod 128（j = 0〜47）を取り出したものが figs.typ の snapT。
   点の位置は横 j + (i の奇偶)/2、縦 0.866 i（間隔1の三角格子になる）。 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static unsigned long long s=0x9E3779B97F4A7C15ULL;
static double rnd(void){ s^=s<<13; s^=s>>7; s^=s<<17; return (s>>11)*(1.0/9007199254740992.0);}
int main(int argc,char**argv){
  int L=atoi(argv[1]); double T=atof(argv[2]); long neq=atol(argv[3]); int ncl=atoi(argv[4]); s+=atoll(argv[5]);
  int N=L*L; int*sp=malloc(sizeof(int)*N),*st=malloc(sizeof(int)*N);
  for(int i=0;i<N;i++) sp[i]=(rnd()<0.5)?1:-1;
  double p=1.0-exp(-2.0/T), acc=0; long cnt=0;
  for(long t=0;t<neq;t++){
    for(int q=0;q<ncl;q++){
      int i0=(int)(rnd()*N),s0=sp[i0],top=0; st[top++]=i0; sp[i0]=-s0;
      while(top){int i=st[--top],r=i/L,c=i%L,u=(r+1)%L,d=(r-1+L)%L,e=(c+1)%L,w=(c-1+L)%L;
        int nb[6]={r*L+e,r*L+w,u*L+c,d*L+c,u*L+w,d*L+e};
        for(int k=0;k<6;k++){int j=nb[k]; if(sp[j]==s0&&rnd()<p){sp[j]=-s0; st[top++]=j;}}}
    }
    if(t>=neq/5){double a=0; for(int i=0;i<N;i++){int r=i/L,c=i%L,u=(r+1)%L; a+=sp[i]*(sp[r*L+(c+1)%L]+sp[u*L+c]+sp[u*L+(c-1+L)%L]);} acc+=a/(3.0*N); cnt++;}
  }
  printf("G1 = %.5f\n",acc/cnt);
  FILE*f=fopen(argv[6],"w"); for(int r=0;r<L;r++){for(int c=0;c<L;c++)fputc(sp[r*L+c]>0?'1':'0',f);fputc('\n',f);} fclose(f); return 0;}
