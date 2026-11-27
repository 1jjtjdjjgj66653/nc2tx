local bit32=bit32 or (function()
local M=4294967296
local function N(x) return x%M end
local function X2(a,b) local r,p=0,1 for _=1,32 do local x,y=a%2,b%2 if x~=y then r=r+p end a=(a-x)/2 b=(b-y)/2 p=p*2 end return r end
local function D2(a,b) local r,p=0,1 for _=1,32 do local x,y=a%2,b%2 if x==1 and y==1 then r=r+p end a=(a-x)/2 b=(b-y)/2 p=p*2 end return r end
local function O2(a,b) local r,p=0,1 for _=1,32 do local x,y=a%2,b%2 if x==1 or y==1 then r=r+p end a=(a-x)/2 b=(b-y)/2 p=p*2 end return r end
local function fold(fn,...) local r=N(select(1,...)) for i=2,select('#',...) do r=fn(r,N(select(i,...))) end return r end
local function LS(a,n) return (N(a)*(2^n))%M end
local function RS(a,n) return math.floor(N(a)/(2^n))%M end
local function AR(a,n) local s=N(a) if s>=2147483648 then s=s-M end return math.floor(s/(2^n))%M end
local function BN(a) return 4294967295-N(a) end
local function EX(a,f,w) w=w or 1 return RS(N(a),f)%(2^w) end
local function RP(a,v,f,w) w=w or 1 local m=LS(2^w-1,f) return O2(D2(N(a),X2(4294967295,m)),D2(LS(N(v),f),m)) end
local function LR(a,n) n=n%32 return O2(LS(N(a),n),RS(N(a),32-n)) end
local function RR(a,n) n=n%32 return O2(RS(N(a),n),LS(N(a),32-n)) end
local function BT(a,...) local r=N(a) for i=1,select('#',...) do r=D2(r,N(select(i,...))) end return r~=0 end
return {
  bxor=function(...) return fold(X2,...) end,
  band=function(...) return fold(D2,...) end,
  bor=function(...) return fold(O2,...) end,
  bnot=BN, rshift=RS, lshift=LS, arshift=AR,
  extract=EX, replace=RP, lrotate=LR, rrotate=RR, btest=BT,
}
end)()
local _v439g = getfenv and getfenv(0)
if _v439g then pcall(function() _v439g.bit32 = _v439g.bit32 or bit32 end) end
pcall(function() if _G then _G.bit32 = _G.bit32 or bit32 end end)
return(function(...)
local _v3=string.sub
local _vc=bit32.rshift
local _v0,_v9,_v7=string.byte,pcall,type
local _v4,_v2,_v6=string.char,(function(_f)
  if _f then return _f end
  return function(_,n) n=n%4294967296
    return string.char(
      math.floor(n/16777216)%256,
      math.floor(n/65536)%256,
      math.floor(n/256)%256,
      n%256) end
end)(string.pack),assert
local _v8=bit32.bxor
local _v1=string.gsub
local _v5= (loadstring or load)
local _vb,_va=bit32.band,table.concat
local _v1c={(242-3),(104-100),(527-523),(115-40),(176-110),(3*1+1),(143+40),(288-96),(34+190),(5*27+1),(45+39),(277-84),(296-104),(154+90),(11*22+0),(412-256),(162-100),(421-378),(371-120),(8*0+7),(18+68),(118-42),(237-118),(589-558),(726-538),(76-9),(122+0),(251-24),(9*14+8),(4*57+2),(353-179),(344-190),(5*62-93),(189-4),(512-357),(433-408),(88+146),(166-21),(371-224),(3*36+0)}
local _v1a={(410-264),(45-10),(158-116),(11*8+6),(5+56),(2*88+0),(201+27),(21+12),(177-57),(22+52),(57+17),(184-81),(341-278),(8*18+4),(5*29-45),(11*12+1),(199-33),(132-52),(8*28-118),(210-8),(198-90),(221-104),(8*30+0),(12*9+6),(4*48-66),(208+37),(264-166),(8*46-133),(64-3),(243-19),(3+10),(144-84),(3*65-28),(418-226),(159-21),(113+52),(126+19),(45+0),(10*15+6),(130-78),(2*35-1),(134+48),(4+12),(292-72),(3*62+1),(327-277),(654-591),(12*6+5),(175-88),(82-2),(4*60-32),(241-158),(21+83),(154-114),(4*47+1),(55-10),(4*54-22),(85-30),(622-462),(73-6),(326-81),(212-174),(367-151),(146-14),(15+63),(7*19-122),(2*12+0),(379-125),(349-96),(302-57),(3*22+2),(25+21),(3*54-24),(441-381),(600-426),(236-75),(243-84),(507-332),(31+16),(1+153),(8*19-103),(374-339),(9*15-75),(245-105),(526-417),(333-260),(224-12),(6*20+0),(252-108),(304-173),(9*35-72),(141-114),(19+139),(85+76),(165-56),(5*0+1),(301-130),(235-176),(44+204),(709-503),(35+29),(7*10+3),(759-532),(264-114),(400-210),(2*101+1),(6*16+4),(113-48),(371-168),(280-225),(7*21-34),(304-114),(8*46-117),(370-154),(11*1+0),(400-252),(113-16),(443-303),(108-30),(322-87),(28+97),(298-108),(224-57),(374-207),(194-116)}
local _v1f={(113-26),(101-50),(214+29),(470-447),(6*18-87)}
local function _vz(d)
local o={}
local a=131
for i=1,#d do o[i]=_v4(_v8(_v0(d,i),_vb(a,0xFF)));a=a+181 end
return _va(o)
end
local _v1b={(195-194),(121-12),(3*83+2),(133-92),(428-201),(346-96),(52+22),(189+10),(9*15-81),(251-6),(317-209),(12*8+2),(109-108),(47-3),(2*53+0),(4*4+2),(94+33),(132+39),(3*13-13),(389-292),(44+67),(113-15),(142-62),(342-91),(2*29+1),(672-579),(296-80),(371-250),(745-560),(354-277),(5*32+3),(443-275),(4-3),(127-75),(118-24),(50-48),(6*27-33),(271-120),(9*17-30),(309-102),(226-81),(67-66),(494-249),(263-70),(7*38-17),(312-114),(34+0),(332-214),(125-15),(218-57),(377-230),(35+31),(9*23-148),(9*19+5),(7*48-124),(119-42),(7*35+6),(539-415),(8*4+5),(34+51),(93-48),(6*1+5),(269-75),(190-21),(175-60),(8*43-120),(85-9),(281-81),(2*31-25),(160-69),(104+6),(3*92-25),(110+9),(214-76),(8*13-90),(92-92),(4*1+2),(5*56-57),(263-42),(387-327),(365-167),(6*21+2),(8*25-60),(56-4),(105-30),(12*18+1),(38-4),(192+12),(341-266),(455-264),(7*17-88)}
local _v1h={(148+71),(11*18+8),(43+82),(233-51)}
local function _v13(d)
local o={}
for i=1,#d do o[i]=_v8(_v0(d,i),_vb(i*2+153,0xFF)) end
return _va(o)
end
local function _v10(d)
local o={}
local a=140
for i=1,#d do o[i]=_v4(_v8(_v0(d,i),_vb(a,0xFF)));a=a+55 end
return _va(o)
end
local _v1i={(419-228),(3*47+1),(251-66),(247-20),(429-397),(321-72),(144-96),(158-57)}
local _v1g={(676-575),(57+42),(236-109),(56+17),(379-163),(260-133),(138-20),(592-410),(10+12),(176-62)}
local function _v12(d)
local o={}
local a=82
for i=1,#d do o[i]=_v4(_v8(_v0(d,i),_vb(a,0xFF)));a=a+152 end
return _va(o)
end
local function _v11(d)
local o={}
local a=191
for i=1,#d do o[i]=_v4(_v8(_v0(d,i),_vb(a,0xFF)));a=a+142 end
return _va(o)
end
local _v1e={(485-288),(45+3),(12*5+1)}
local _vh={}
local _v1j=0
for _0i=1,#_v1e do _v1j=_v1j+1 _vh[_v1j]=_v1e[_0i] end
for _0i=1,#_v1f do _v1j=_v1j+1 _vh[_v1j]=_v1f[_0i] end
for _0i=1,#_v1g do _v1j=_v1j+1 _vh[_v1j]=_v1g[_0i] end
for _0i=1,#_v1h do _v1j=_v1j+1 _vh[_v1j]=_v1h[_0i] end
for _0i=1,#_v1i do _v1j=_v1j+1 _vh[_v1j]=_v1i[_0i] end
local _vs=_vb(_v8((3773267730-4981-7770),(52991-25346-6805)),0xFF)
local _vt=_vb(_v8(_vc((3773283079-8406-19694),8),_vb((52259-2664-28755)*7,0xFF)),0xFF)
local _vu=_vb(_v8((3773313339-32881-25479),(314340-22019-21401)),0xFF)
local _vv=_vb(_v8(_vc((3773306847-36738-15130),16),(254543-11011-14292)),0xFF)
local _vi={}
local _v1d=0
for _0i=1,#_v1a do _v1d=_v1d+1 _vi[_v1d]=_v1a[_0i] end
for _0i=1,#_v1b do _v1d=_v1d+1 _vi[_v1d]=_v1b[_0i] end
for _0i=1,#_v1c do _v1d=_v1d+1 _vi[_v1d]=_v1c[_0i] end
local _v16=#_vh+52
local _v17=#_vh+58
local _v14=_v8(225,_vi[99])
local _vl={}
_vl[1]=_v8(_vi[1],_vu)
for _0i=2,256 do _vl[_0i]=_v8(_v8(_v8(_vi[_0i],_vu),_vb(_0i*_vv,0xFF)),_vl[_0i-1]) end
local _v15=_v8(176,_vi[12])
local _vk=#_vh
local _vj={}
_vj[1]=_v8(_vh[1],_vs)
for _0i=2,_vk do _vj[_0i]=_v8(_v8(_v8(_vh[_0i],_vs),_vb(_0i*_vt,0xFF)),_vj[_0i-1]) end
local _v19=_vb(_vh[29]+37,0xFF)
local _v18=_v8(129,_vi[1])
local function _ve(data)
local n=#data
local o={}
local prev=0
for i=1,n do
local enc=_v0(data,i)
local sub=_v8(_v8(enc,_vj[((i-1)%_vk)+1]),prev)
o[i]=_v4(_vl[sub+1])
prev=enc
end
return _va(o)
end
local function _vd(s)
s=_v1(s,"[%s]","")
local _z=_v4(33):rep(5)
s=_v1(s,"z",_z)
local o={}
for i=1,#s,5 do
local d,e,f,g,h=_v0(s,i,i+4)
d=d or 33 e=e or 33 f=f or 33 g=g or 33 h=h or 33
local v=(d-33)*52200625+(e-33)*614125+(f-33)*7225+(g-33)*85+(h-33)
o[#o+1]=_v2(">I4",v%4294967296)
end
return _v3(_va(o),1,20840)
end
local function _vf(data)
local h=(3773291521-3970-32572)
for i=1,#data do
h=_vb(_v8(h,_v0(data,i))*31+i,0xFFFFFFFF)
end
return h==(2988325269-1056-531)
end
local function _vg()
for _0i=1,256 do _vl[_0i]=_v8(_vl[_0i],0xAA) end
for _0i=1,_vk do _vj[_0i]=_vb(_vj[_0i]+_0i,0xFF) end
end
local _v1k=_vb(63,211)
local _v1l=_v8(63,211)
local _v1m=[=[^mVD&/[IKo6oV+`U\^;o0R,#CV!k+GJ(#FP4"]JT$\ist/P5?^f]O9$mU9N+!#A=<=4_Y20-kuZlhL`_[/Re#&_!4o+W1X1,%Z*!^NFI5bLqk8g<:tMZ>O`Qe/kF]a)IAAZSM,l_.#V2L_!p[C`L3T(kd+5H2@4U9+Z4''12m%`=paR"eaM@&:mXaj9.ZLg'nhKG(oR050\KXD=!<5fdVR:/+M:s#5/AtZX"S`&#]A-T:=k*VE:GCPT"q+9p8d1s-o&W_F1NsV1A3u%LS7>I1ng*5W)t:=AQOKXpCNIbkI)W67*,H5r1ec.*)Xe+HMEHX'AftX/28%[jFbnX%X2tABl%F>VTSnE7l`G8A>^4OmN'Xuf*u@$WEV&f]+"j9$!W]6FH$J$8';)b]Z)\0i[86ESrQsgo8di?gJE$#m.^LV7cPkC0d2\E*ahb.O8E7#f]l.d.n*1N.0.?+%.m)o0E,k+BHmaX!&Pn'=UU'*_^F^GhC8[;!!I-Y-YgW!9`8%,inV1t@+E;Io>sO";CY;I:#F#jRar4NCht#)>SkIu\6sQqou=L\9_cn;\;V>ACe2cmNdZ(`i'r\d/@$jTF=A1K5MdLNr4Ml`#:Kt9Z5UfW@F.;FmXi]$JjG%sSV%R0hHle6LQgBU&*`lG/MUTS-&e_#kCX+2cScQkjUSrRT.ufoo;kb6"(c'mqm%VSB_4g<MEXL?S_*o06ca/\8#,drS"X]A>qr>0ce0\<'8oq(21j=9f1#6S;"J6aD`YSMO/^q1-sHJm%)o(*?0hrTJk4%i-aVI[&ZPk4^E,.Td8j@ST+-5?*Q(HkBp=.ON"%2/N+S:_[eIosi.a?)Ss4A]16sY;\,C%>E.kQ$X,XtfMXGp.i)INM$.J7dTqS^@N;IL$#Tj)YBM.JG>dmT1@sP-W"o\"h*=tn7G<NH):(:*^]?9H8dqTibT&EGIq9Vm6fH3<@V9$\kD1<)1!CEt0ZRN=t[J2n(@+')[k2dKMm+l*^O*_'8(E$W/:fG`K]K8&P)&mRS)/Qriptdd$G:1^:.h3)pf.6uIQ`<]JP&PRK]HB,@N$eKCWZB3/(rlB.>;AaT-BBa[.,qG^Yff\13luSL"%f=tEBPf[otSA_n(Coj)`n>!]&;@67q!p=+<fl+VhX!85;kKZ-8khFPfW]!An-8$N/YQ+3^)'EW)7.Y'SMu@"A@73o;`@`>*a&YR@O#rlim-)L_C_B2D-,1E1Xj#r>R["i8Dr)&d"4VpaZY_E8=F!JT#!ejj'oOHMW^pd7=>4FYnhC<st7?-r$*(\]>NOPo>JTg/GQbH8)<"S'h$rPhs5F`glh<XB*Pel()Q:"f*Gn[T+0M$AV+'McVnq3Oa$&^An2:.YALLB:Cpk/XQG6h8^:G/L9Z[/KmUh)-R0l+/%J@8HUXd_iHes`LGt.B@CKN'SGnt.U\;6b'W=Ejl\btNTUE7ZlK!g'm[^Pjf\[5eS_"nkY/M"f*j6Jm/M%tpi[F0mH#jQ9e[e=Fqj7sS@oXD]=/J<>$P!1>W0(>6EDpK3N><p'I=[V'Q0Ub)Z3<@Nt6s,@HP,3n#Wg#:#9jVZVM?YC#r`7s*88t'"A)<+nmGg=1h^i`(K2ipJ_f9+R7k[,nUNM;'!.ODh;-)T;AOTF&dDT!+Ijg]8/?m)CMD8*JAY01jc>V-lMh,\[[f0XNH^oChOSVlJ]dUS6BEB2)^@Ba&:4%mHG@6RDagp_>GC2)M"Au7J9Lf\H"b8kU$W<[UNhs(hFtW/[<sPq&YH'*0o;_ULK+tL^o<?TN(^!FrVd4IEkT"i(&li"pV$tJ7_q"%5csuh.S;UEb2,^Ln[#a(dINY-*AsS3UhRkm#Vp/#RDlo]eQR5.W%oH<W=Cg9gu&l4^JqYHta&=GlLqKc838*A0A!]CBqL/WIWu>U'JSjj.mb,#Q61FiIQ:'^eaV5!4b&UG9*bF#DYC!;QJKpP>32*!ECa!oNtZf^]q>H#\%VcSX22m^NlDVcXkusX2<q##D'ISE8qIX'BBO,5:->C"ue!^h"M\tAYV6nYI?'oa%Xl1a6!6I+bJij4a2_MOZRLX^>=Fj:;3%<paX0)cd,a"%L/&>\c&3LlMHX_Ff&8E0#COpWA!`t;kJ4mcU,bcWZXS:_h[,78Ju9t/)h3N!9[F'WYM[I/g.k[]92%\`!9$Eh$t!rICaIXZ$UAR:+7X5b:EMAU7*l>&,c4%2?8T\^YpW'FMen7^a!DZ>pA7M0RK%k#6pL.VqutUHd7o"@lgT7S*V=G>L,'dfD6_BrArh-'lHc!OP3iZ7")hTTM7/^5PCd5.$hbc7$.Pda1$N*Sn#f';DCku/Li%A3>!q:_HQ)Glm%]p!]LN)Gff)pn)sgUM["-#(Oad`mVUu$-BnTUe$D4i$ns(elikWL7Br3r2:OJ\FWDB5%X(4bA?d;D)m$en1hFe7'"Tl42BhTGl[^>`lLK4Gbocn6Q*@A`7$H8kO6@t%cc$R:?96fh?#JNf*tg).MHH/!qhKKjP`a^Q<ZB]0Kr$iOi[+28Ti_C6?cTi_JrIeLWEj(TBYEQAHd")%Tuf*\!Z1;5mm0$h;di><nVSFdkllAH"gj0-b77s7m+e,UL$,osPN#MbL-`H[CWgu_>BtX]rM]efK8jq+nKXHK)ta`)\oF[kG;2"4,pghfOPis:[<qEH5'SO1YEge\jh(Zi>SjSj(_+J1`lRo#V6(hZ[C:4CIC7!<hE%AGd&7T(a/J*K,q7tW>F]pQqohln%aGaJqu'J_Y"7TGI]+esA3kS?5k.fdPKm#+3WHps:^K8igkDjpZEl+*i8"T4Sr[&ZMnr2F'&^Dj#An%hMX8^3a,bbp8)Ufd#,UJSh@;aoKX/?78u!6P)he#R5<+)e&)rGA#ND;bk>q$&qP.cWV2p/o)s*O!10%:qBY;:M5c#0s8g<-jb)V_J+44JtP&UP7KnQ.i9IWk7%g(OVa*sAd*-O/#-?:4%biTmD:2AaLSui2o=scZQ[lK8%<SYJ\f:g]6(<LI$;KRfsIUUgHmd'E%8NW5!XdMgbVmet/LuLu;pH8ler1-9Ldj='H]\3="2DC&iETG_F[GsDpk`MLZd5e=jITTXM8PQkr+N@E?E*Vq=Pk_KVPmkD.1!o94!NRrH6CCOU^tN<fI\1oV-3$'h>EW<gBji67&(?67^hA-GOV@3,HNb2*_nmj]O_.TfDJr5tTSdE$AoLH'.fqn9H@&[7_-7kk./,ZGTK,<C/s3XkXR1>fc/[uWMLj^!pFL=IGdPiXogn()l5r+mH+I]u`CZ*f1XTf)G12gkk=2IuH[,:0d>KO8,e&4-F8D'7p<3t"G"1^0fsc:h5XtBD_"0&SX'^Tqp%/9+O2ZED(5FFq<W8b@BtXZl-)cGoY2+>p$G@4$N7n$+&<sduCP0np*)h6<hGbtX%'(C'bf]hOS7`s+gFW\f4AB/l(".$0:6k**!;pPZLH;oG=*)T^l?_tQ;>?R_5*38T(]Y!%,-;[]FdZJ<CoU;\`cgHNfYV)*h]dO:-P-ftM[[>GaJ/NKRRs,*b*QjjB.UPNq)Q'u>ig-AmI)bKLiA2r.*"HGo1H]]SQ'?/SuGX&8t"HQ:0M'9+p85(O<.UU;r0$DY1$K<%WBu[1uaSTFnXe:+9@[98+?Z*T'2OgjU>P?;7I+ERYh5Q<fK0>o792[L@_bU(7cU9!QX(U24&pKHHVcSZ'N_]P.r=nY5bSk,.UOS@'U&4/s/4m\u.<]iq0\%X_c07)+]7QUU]0,1X.7%Y<n:NA;>4]ZNFLV@cIJ3=2;3^\8_h`ioc9*]`Y@W6\p@:E&5]9mJ\OkieB2!*QZ(%1@`!7?SHG,8Li%`90?SD-iPt6?"[tF$ZU\>5%(/V:KOJaIPUFJ!-Deu4fUaSjO6S[L]fSG`'9VdpZ-osg*q3\8KWPub)PUHlh-A:ks"P<:%_-"I1f8Yjl7qrrR&K/MqZo[Lpa$U9AGm)SB8M0cM*_c&sE?C>=3N2c&'U1JJh81#9Z)7XQj*%cf?!o#UZA+qrR:dqpkl)r9W#3SiTjA^ZZWOfH6"Keq`W9Pd0T6jF_L2A<eIGGRI1r(8!\^4t`a:cH>YmWd"aYpGCMt+4(\`n4beD`oY^J>rO:c^4n.f+N.[Z&KfTT_Pl6COS3D5mWqf.4%34pQTi/prOG3X&1]d=8-c!+ZQZB\@/4e5C;C<n1t81bYP:]:9M[A_OK*l4;J*Unq82e6hBe`!j\3_\n7NJj"4uu+8eo$u[tZ:k-DO`H7ktDeqUFEj)GU>Xe)WT%\rcS)Tbo?ik5i6HjIeo&5FjSl?iU2l2!4/Xhl)ED`-*)H+npqt]6'/j&rZ8<N0Z-2)VPG7,N!bOUDH4frfqe9i8B=0fc"BE!G>c;M2G@$5hFKcM.#T8m7F7mqpu*K]>hO!X/[/!qdIa(qomhChIp[dh#b<3q(Af7,k@>p5F/U[k6b%\"pPQ6$eK9C=pW(\O;cEK,c4R3C9^3-J4C@*,a%eF'7_qX'$IZ6ddl",Da#6*$aK`IQba=MohBGrg&JTXq)[Y+Sif/\d4is(3X(XP^^KI69qKn+78eA>KV)cR5;&AKgV)?'C<_FHZS'p[4Ri!ZZ"N@L7SI8H%[+CnADcr\ak3$9TU.>DI8gf*JJJ4X/#[;,"t]MjZRPi$s#^<`N+1k1#6+nPV+!_(81V(D9*ag=D,'!5cWAOC\HeXg"C]\9QlSrslgr61nGMRlOL+>hj9Bt>4CeiU(ScGCMWHu'\2`f:MdLLr%nk!\i4K6g,)_m>RN$a$R#0+Z*JUgj^,?34'P^o#R/r^"F7<O9Glc/S`Oo^oQ3#XCZW4A4pfKG*2m=%dHa*B)B7?:jH'*'7#pj=),S^)n)$:[[;;1=M+<ZaNTYt"G&eYq&ANsGeIJSd7Jum^oBHdV;/t'6n77cD-$CMb[<Z,MVq.sj[['N$&bfLoSZ4Wr1+).h$g2,H^FqQRo+K3%pK64L48K#%4X1aT<=')K_rTMu0UX$o)UcIX4B*X%<($Qb"VtSq5:AC$[UW:!V*#SCJ,p7T6e&a(PQgeCrPUE;Mr=!LkYZI>!FuH,uN,cNTf3SP&nqN\g:1fXd!H"(4'SPr,C^+1g;:Fa>#2mu'C"Y"q:*1iIPH!%)etV2SH?p5Ua<p=LVFkGr@5r>r"GEjEngQ"6)f\`:*(fS)O\s3-m1<U#:koX!k"Y:Zg_?Z$Y(L]Y@L^&-1hf=ZE4:k,Xl\(?*YA6d"6WCCK^Tfcj$Ri<H7QY]RGkpEUDOTHOlL4?g;HC$Nh`3R\cBW5DXI9\1'eP@!7F##2/CZ_oA*r^GY-EUO(*_#4VL5A8&tu?m54S4%?.p-4='&hkJn#:TX9A>W-)TPLs51:L6]<f61[(B#)eGolEps9XcQJK4Jr9*`a@I?)<lucBE:fA(X0@$OcIG*KP0,p4_.`,*j$d`)4=3$%j=F=?t$W[SD*tRqRA`J`!:&u'<OP<0.FYd%uQ&#!!B;#=P6(JOt70G['4D+Fo(VNVgsaLj]Pu`>!poaQQ.EK[C_^'/&_^5gH]XsdsJI6n)"9\$V73?7o(tm:1qA/Y`kJaT9n@*%u?S7Y3E6q(7W<CE7?b?TO4-<5GkE3`OV.S['`7UdAJ%7cO%#@5/\a?410"\6k7#B2q`A5<-C'sQ/@u(hjZoQCZ2f]O9u<T#r3jr'U]-_Id[:p1?Ehh_(GjgKYFi*lm&Na/G1,u&o/\o])S+PF\bp0p=g'ID2Dr`Am)rk2NkrmBNll8!@EQt0Z.;ZmPTIUOdrkPbk8jXBuS4"A`^@80:r76YdH%U7mKFn6("[G7e`hQCG+f6s(*8;f1URHS4.S#e3)qn5"u@kjK^">?DKAfD"9OLE:CVi";m9ClD\)/`pg7:K=>pS<RJVDJ"N].dA?dYpqs;\3E&_,]u9M_AW?[,!q74fmM#3lNH]<XW)a^J;(-'5/cU3LA1WX@N4"9_1g(;pMPHpVi,Da$L?B2p5o?LLl*l1TiBZ;lcrUnD_G8eId\<R!ZdkF03c-J/^qeQYM2knhA;nXO<V;2^B_@[9i5:,T<\o5bR?9WC<Km<3hq88f>R^dMD4%)';%%B<&.VUDT!jHB&t,]'Tn4k3Z-WFN%7T20<J.qIFfg73Kd^`U`L2Qfa1q&s<RY(-%mAK$s,5]T>OST,VH(mk16E^F];)`K`uc'Q]NPif^O':Lb.,.PIGSMA+TDW"T-gb)bdeGbR$8lA&+_sLs'urg1?d1`S0#!?4I1Sq72iF[hdHFNh&WMrFO8._i:8r@!X8kZ;LfNi\>\E+O+,"^)"#N-[J!X-9X/100?-P(lYI3MTGmt,7-J&c*43UH_]ud8cEiG9P=;r25uGcCMf-/*T*PIc5lSG8q9_$`g<2D'cI<-fiM)u.>%B`qNY@[(bq#V_7SMsX<-^$4J0UPP-n+2S4`P7HAacpkOJY5o:T&DZTW@FU9&+J0GfAf"oOj<@>Z]/72>b>UCiS^Sp`k;IQ*R0C?ff:Im,Srh.;1H8;"a3nl6Zl_HQ^Yt0_BC(c,appAddk#<kJa;#Sn/29rpM8ia+%mdr[+\orJ60&1>c$JDB/]%,=XW5(?8=>9l7A(q:)?E+kI@3JW1n@2RagjE:=:H\QE%oqI0@KW^b`6[:FOa,M(&4Q6[QG:5KX%rad(cAuhXdj-Zr>Iu6'.:=T^Q&85*>&`F&QQ5rX"D<,F,@AbP(pms[8fLD@PP:8LG4/3c:,FIQ*ds;:Ktl=!fT21M]+jG9?:DhbJW[n6j3,jE"lqBiaJ/R,=R)O2d90DMO\00pQ1d99Nm[=Y4Q!<75o7<nhG^<D&.O9s4O`t*7.)UmGLc1t)>RBo>4A_..30OMAath%JHTPt<en,^^J'tFodQZ($[GL*"7U)R`HISZ\i"&R[nLWW>\)o!(J!5DDR/)%>bsA&YA6(QO<")bb\@".<KN,$j_tF;P_g/p2o?hAYRR!u/j!:<Nt#ij266>JoLOdt^=J-U;ZcK/]=]
local _v1n=[[WRmGFK`JaHBfV`^nE-'3ctF>Cr0Gk%:f^*j\SkcP3[!#GO@5Su:\3n?^[`u<A5&E_qBnA_bmH-2e-*Tb6^?imdsgk2nVJCg$0#N/OF'a&H6Ab26DPTB70nMp*<3H^dqeQg?QOUb^aA72hQ6<H#%78X*pbU?k>)6A<Rs*Dq+DH&s//\3kn,aSo=*cm@V%-D,datT>lSb/Kr`sP.OrgmSQ]=i;tkMKB-1;;!CCOHI_gcGpB+?,5aAUuY"[UCf%Aqggo1BG-:0,r^<NeP,9L#;s767N.B%n!.tpdajN:;>B1o<pR4IJhM^G_"6TuX[=pD]B&XE`F4D/sSd>R<Rf!Fe'W_c0\^_EhQ!=N7cJbXi[*[4N=D*?VGAmRQ4FZI@3(?K4k%,*gZXX)s?-)p=NilBL.0gor:0^jPj$i$hlo+KY;,=/BRms+SX$607WDL\#X>J6fc-!#[2!V#[[:O#Y*H[E2Ynl-r+U.!H@?MZ_#P!;3jW3Q^I*YpDJCWnCoP&M@g&BT4'Bc3lj34IfD;<i[4W;es,&H=_<3D2L\//2<4F:fe#:Wd*>])fNB`ag?#C&g0$M%MfhZ#VY2JnCaif2DX/>"b`A]mQWRZM0dULlliUhrGNPbXBBeM??&kJ<^@Tc@`2`A:B5Z<SAcR[,KA*0jcJuSE7fDP,Z./qii(<id!oXKjT7@1^T4VZ0>Zib5'SQ>+k/%EKh\Cp!Kbq!5a?K,58b2cWpDMb%VTThcNDJ>hmI/J<r6Xa(,AOK6T3I+F^o7n5qS0U,p64>jfHL%a++)H2n.XMRu2:*PNDdg3k,p;%crI7Y4Mke>.u^g%NkPDJe#qgZ2OI43Ui_gC`"6ef?VPk-;sXl>Oc_#VM$e=h&84im(bT+oiP-:!rg8^H!XXbWiusd(0Ps4A`o'_in55nrtijEi\<E*kChY:rtV9!BX1W5T45;dDH^C)?cMe@$jh:6Gr;Wc(1%]4qpX`(9r&<K^B%31!i?+s,LI`6E)V2*2]'@V_%XLNRsaip$Y'@IS@kH)e?J0oYK[2Z&n)dMm%7PU6([bZGokS%rq+2o9P"Z$U#JY7:%*uW.5nr&?AiCI[Xs9hEfs5r^]8<*)XUR^En<U6aJ-VV!f>O\B)0os#XY<4l,klY?FPn*t-3b0ti"lW>s%l3WN-PgbDBoi#N[V[l'so&G+bl#=Y3N`CAAr:0d1@oZ!:IJk\UXf_$0_0WiB^"qh6<c",,CN)3YA\rG+.dBpS30m<INP8Bsa95X/]HMno`"fC'gN$?]B^(Rn]d*3F$L`+n>]*.9-_t^7I@V2Y3FUTj=@X6"NHI7J,'*`^b'4(pY:FX640-jCl$RGsla=]H<oZ*#s83Cm(5Q`56Qq-PX]0/I4oGf)l1^#jd*r%D;NYSAB)1GW]Xi3L_/n._:Z]R$?6_1&X>'rIu^05q6&$![)G>.[3Qiil!"K>I4V[i#.@;8F:eS=2sj-HoZ@o^jNB^2:G+JXVQGL!+#3gXT9P/JGPF!dr#_;*e>/.D&iP[%e_>R>)F$0"l]p_/T0*B+6m?*bC[U$RD-9/5^hH8ua(I0Gue$E7k@RU&ZR8a-tr#&)D`-N<J6YNeVud:L9H2GRED7us[#4VqPL3Pt&B&0>.FO1h],mEl.c'>m@:?%9^nV*c/^6)@K]#j86srt;,ZD9895U^(M;pO#,Op3fj)j]!ICI0_a%XW+6bZD_T!\\A_T!g1SN[tbVtR@auJ_?$q@UhfqdDIZ)fQ<6H4g[=<s,inR;Y]gO@F^O*W?*f*%MXRB-W*;AQ'+P^ULi;,GbI:)*,B\bK0H+g,(k@lg5kAm$;WpH]f7VX/N4puq9?^9:JNLnsjuf[\)-oJS22'q\k3VEHLEABH8p=2^"c[!igodmIX`R=rpdX>&^nmBi`9qp.=tRubK`*s*Ul(MtiH4B6=afI(?_BMO/cm9qDE%M")g+_"e&C$o%D9l"@2?E2Qg7I,9\grbo/V4r*?c51@9`(>\V;aa>G-PSjhBM$Fk=A9X])E+6\W![GtP@U32g=IAn`U*?2i\8iGqH2"Z'SXI;3;khC2N9G;/j<k[Mf9k_QW^Uq]YAOF><.rq&QCcSNe2\oR;g7O:NSHu40ZiH\kKI,Ag313_Q7U>m]";Y$&V6Z\k`K]$gQ9J\FG&Te^dZCf0\K0Or5F\FKq<%YOhh`GDR:u8oQ]c(p#%"?pR;3'FrKPl#cR1@(72kMJJ+\7TiXh,118g5c*5o@r^Z"5"o72>iZ5+#'^2mC>crT7$^Y'i9gET!jU+ebjkN5t)\dh!%1p<XAaN./K<!3L))=_bJ]pM7%N5nW<*k!)4<@)ue6OQKS[cC?trXu7HqMTsHuOOm3\`"Z8D2`d7D"dj'1OHmZ:/+A-OpqJ);'R:ndh>[-fJr13:;+;j7C__o-`n$`_#ot-*G5AEJHiAa[MGJioo6W@\>h][*=ejrpARg-BN*9m@!eUPA[eu6aKnl^-rtl9/,c7>BHu'ISIYOnm7eQ0(@[U?4G!P_!eBH3`m^=jnIU[G+^2PEaq6<P_(dA+/K[c&NO_rn^UJY&R,f2)!]^2,XMt9*X%eVmQ5KZp%;>"*[nKU8%XKYGJbnh:A,s]MJa:@qL8QJ)1`i1a:X*;l5R>]"WN[U;s<[Oeu"Bg_?]Pj'KB_bj4]JDtYg,&VeVY.B8R+/bI?T>rZLpFZ\R->H%hr1oL.<%-Dk`P[/(E<QY:GN-^LbB<uXb^XVn+7W1RuhHbs5V(bPNcCYgB<=1+Z*IL0WODa4`M@ZJ?a$)1k@qZ\rH]U:Q*XP&%Z<,qt[sO(-DN':k%dj-]P]GKrjj1Bi<Tg8&(<(??R<Bm"t8=R`h;u+++b'<f>^-9\!sUF%V]dcCYq2AISJN:e'<pVAuM,/mgOljrV8INpDUX'm1D5e%0q0?`^%Q]MU6tT$o^"YutM`4Q:!D-34*dcnWJ/.3DT3+q^M+bC2uhI+[E8pqU\s/P%k@a\qkIY&EX0R$j@\l/''aksMVVe<?3d0N4YmXo#VrfbCu"#SfqH48rFq!&OY/(NLoP3UDO.FLETDR`0!N1^dQ2AWX=N&"U@gi(ORZ7Ci?Mq8uHeOifoC5V_*s,J0^f*,+O@8>0TuU`d^2fJ3+'N"-PODc5Di>@aKTWYM\I_`"okG)M:aJIe.!^tF(4!XO--J5:b`k6.V+36N(PUf$)0C'(/oMjYmuZs"BUchkKn,S?`q7>+>!'DhgG4G>D6"=D)Jb#<\!]?IP!V+#8Mp[-0dEa*MN^`h0l@.3;!'Fi'O1[t]e,5c"W`L8/$VK7^j-EGc<f:T^@Z:T''T0AWho"nrofH_[/i;stN7g.N2H/m59kFuHZ8!3rV+Mp6Y1_CjoCl//cVc%FTfb=u4l1E`O*XG@eOV=*DDC@uP4H2\B77+\erGTY0X2*%n8`nF^"rPXN*WK9kf4c4kYcl+6GE(9#dQaW.fKg@Acg?Y#:pNCP9df@^%pk[g0P6*8=Thu6jBh/mNWcrFRhGY3?Zq[o,=?D@?V?kWKc8BEb5^]'ltq0/Q'YH`L)MU=DTTuq.>-$&e]<]?G#P0_d)2.3"e\.10S388W:AHfr$lF*ldY8K!fLHmpo\nRc,#5^dHQtQoiIpj7iU?_o;?@"^Yb%WGa<,IiEc[f3I8IQ@Sf9#Li9/9,<)j_hVO`8`dCQC*P^>:.#AO@r.W`TJ?j62CEX&8A<8\)KpW)X7asWeUb;`-T(1t6:n0$1R=!c!B$FG6;:TJ2Kk4U]bLil_c2De!'Zg&DYEM012.,m5ID$1tq-$CLLjJ8>HWj7qM$=i?k%g7#I%K8J+;@5>/TPkT'th;CXMd:e4f.Z/,VVD1CNqZ?q1>>m>aDn).sBh6`pl?t_&JF/Bq%./j80u%.8+9d\-B^_;Mt179^(JSQXA-An-]G4g`UCI&j=tiQbctp")d8"fu.!tX4.IGSj]A#-EPf@<!3$SQr'j&"F3"gMR?H-93A*/4k24"]SGLT-kn5tM7PlWJNAk8b6pt/`W'68kB3EH0+S%1#e:[H"u1XK35=_E_`5@$o`8&I'[%%8NnBhB_F2h9'gXlX*eHJpq*#&\-8OQ<URmWq58//L5(U;\Z8_B?#.#Pa79jn\BKiS?N3e_`oGu*TVW))A"WfC_'[=BN\>gJlUVZ6WFHn[!Dllg_j]=$($$KJEXPEoQZJ?o,"tq/<4BWTKOjiaEY?GrD/YY'MUr"sB0KFopD5)C>h8K91),>f_f!Zr7F.JF$IN#HL_eBJ<:c8BFM]GPnV*adc;O/\GSfo.M5+UL,.al-gFbs'cI/Yu;:_DNoh"j75nnMs<f"XFG+$SW'^'c,)gB3M9LlIZ;.r0XH!f8HXPTAc@Lam&c?:Bq'<0hrXdC$d;`V_GbI=6LVm*WLg<S:!GS<&1=Lb/q[WaF+'p<UOLlL4[+I:?Z*73s:f9mYDR]D((kdME7*9Jp18mnK>/>ESsZ@O\APkRD"PaPBCIXV=hCcIPZ:O&om=OW/m7o./ia`]8X)8`-(An<6-7Ydd.SQtHAg62b@NfL1S+RtfWQa`\8jbu1ig0L)dr%H1u[b6*JSB[9CadB8M3\[XK9qD*;JjN.4)]?bGq>t"Z!CL^\a6]AL=OJg'";`\3cN#;%u>*-UWdq"*8>pM4L4:6U@Rp%8I@N@B!T6E`dC:B:2&.Q2_#C\eNR\gIsjPnMo+38bk8>`*NjIf]V#uD;6d_MK:iV=]+O2Vaq$I[-YY>BkaI;@(Za.^h&<iXh$O<qbKk4$!p4qg:06s7T:qrOoP=#,B21O85+,o=0116>uJ=8`renL:.?pTrP8=:Ul`.??KFk.1:A7\NS5!gH9/"*\$$)@+Oi[EFGVR2d*LZ0/!kn'mdRKdm9$a/Q^79aV!LCqg(^.PSm'J5hGW/1Z\*)9%fJmBr+`Z[_uZr:[HMj3C*l+J?075EC8.NoL3e9JnA;pcsp0[P9elNS]h:j(g4^p'?/QHlEZ?Zmbt&WGqB.[,dA"_A/?ESA,R.b^jBfFD4f*3fOak@]HW#)k9[Iq]mH]8:aMWU<50pZ@[Y\@jIQVj1<:n!(\>9GF-/g2"#?Q(OfABY&X82iK28T5LSMF/ok<PJ]ba0PVBZ7@CuDVTKZF1$1H!fTR7a$/+%h/K:e781SSG2jKJ;1(Hrk/N]]
local _v1o=[=[IFFn.^IVKXPH^QSL&I1+Q@NN2&>R'6JhIu-V!/)$TLXtFDY&:r*Rfn<T1WKhG4W7T;P=KkTa!HN!ojk/BDM^f8$WFu7t:G\^B*>@K4#%-f%AAb%:'^#;RJRN9]E5Fas.k8[a.Ll?4"glJP"C!F$SXQ?k@)tW;AJ2D<^<(;>86l6P,b3_:lr/h+kX0gX1LBptoA2Mkedb'hlB9<iNr"HVnNhZ.Qi(lt+6.Y.`P1QCo$dKG(!<')+]9DHY38L&o!,-ld\<&:U\tirA]dd,RI#OhiCJmbeW,dDsBUHk-+tCBHFFqbWI2>P[WkPU.3H"X(_.Xk/Al8CSQa\Ghc\Uioit<+&DJ]tDuZ)W('=X9V@a#c@.?Rmo.>(fHJ88EQG-XK)BmK=%Ii[r.2+?E-ljSc57<#%D)sO1b$G+s]Ae':h.8m)&b8Fj2.4WN;9oKWhIJJY-50TVo:\2&.ob8j%%c^72IP"//.b/.K?`*#2i-.=KZ6Z,.$`CLFp_LZ-,T[Ub!ubiq1aW2))VfOAes*g6<Tj(2ub8ohD-h-1(Eqh0;]&I^Qrqf+P!77&5B`_,G34,<jjlif1^=-e^1+6;#)2$l9J@V<!$Umj3Yn7VB=]KS7[@"nZaT_Gp>ABlF&<\M8"/1(ngf$.oMW*PA<l:Rl_NcKRbO#(`QWp#XBc`.q"Y`C_3JSGie^57@fAq4cUP0SR-Td;@7cpOm(/?3OUf?nO:mToO<8iA\4I<+8\G!1C;<pD7n(OW_+/#&%S2Xu5@pjXT]e^,N^O)"^ad'p%Oj6O&CM=*60L&:Ti>$TPEPj6b3I4Gi&Lt,:U+Z\kpZYnoSDTeZn^g82I;E4&d=AS2PcLFE7>Ned0:X3E<0k.0R,W,FjJJcX<$;P1a[Eg[3cZeqebM>=C)mdMoZ&f$q/!p#Mq,oK&1U[Z0<r9tadHk;G$o^"U<1-?iM:jN,]LcMC0C+pf]u2l4K@D]Xn]@q:0\@@6H7,3qKlZ;s>MF$gYo`XNL"^=36)BWgqAsc(Hh_?J_\j@j0.CJmOb7Y]EMIBkK2TV$7Dr>[niGX8VBY@BT(U2n@92I1=JIa>#IAA%((>,#'.sf48tnYVW&Xdi[soqY$S6TTBP0_c?s'ImrBk9l!`b3Z;L#H6NM^<jLV.JZ.3g[jK4rom_UcM6.MoRUbFq+LjWRUE7F^9Qk.JTl^7c.GP^)ikdh]_*>RR33.J#2PMY=:T]kUQIap%cn9JX+b;\M-YK3a/!*9#.j>[IU5=ED%!&/nHLTKdIL-ElI?N=ZF33['T?ai>WgW6]Was2a&CjWL,;k[P7_Yg,Pl7:n'CM`o\A0bl'aY`%dg;AF%;e0m)Tl9jW7?ghDd8:6/*NJo@iduP%#.-;;%cJnVga`FR6Df7T+TlteC2gn86mau-+C\6Fe4;7nG/?*u\]L?Pl$A*DB;$(9r>Oj+)X_"-*5a;S4P1./3KpI3<*J_9?.\p>"`Lk3'CClV08$KV3nb_AUT6I?$Pf"*nE6/elFT(dmIIaZBW:*[@/.\@1\FSH?-u+m'?>tO#9Kc%$A3"jb(%A]cM;hEu)[$R-#mMP?]'X]gg.Wqd<L>/J(uTd<5[G+,-e,PtQ#P%18\NXmF5+QU8R(J'`9q8+Mp-.Z<AT\$b"a]bQ_r5eNW-D5bd-hq?tC?<F79_L`KIc9_^%WtfWr]\/IYjhiYQ>5Fo>s]0+#5O?XapoUbDQ#-coJd@"M$&h2\ijV\Eq]<JE"Z9q"X2e"hK7h-cMmH8_==XU<(Y3k`E/Bj&['lp2E]:'h`;'U89Q)ZFbpEg5OZ*(pG0f=okJQPVABn0%5/e=qRX=la!tjb]"gVXUldJI*aW<]?'_fuWfpXU5G;L'@$MhiU2e4oTBVS*V&h^;U/WEaK:=_(M7<p^]*ud8jUf:'BmDV!OBX7`/HH6#r`i)^T^\@YHc1iI,+]ae.?,"9-Gg7,qP+'&^P\UK0/QOsh-W8uB,-Pe,j;.HNeY]<8P\0,JB0;S#-@86V4tdr?gYVI<i*8&X\H*cGF&hV?H;P%Bg^!r];\AWQBRJS?-I@MioQg][&t\N*W=Y-,9]b,$>iG\'58D6X:Y*]`0Gp<Ne<4tCtfFCUOom6eTX3Tg$*'_,EM;nJi`o:p^RH(gpY#d56lE-J)c^lt^3;Pko4H%%)DJsFo:7q:9FpL9%ZF>ff-9KF1,c]9Nj6'7If-r!hBU)L43+=qp?RDTMSZUieuCPEN,UOQ@W7763X,(q-g27Mi/GNZ0c3%W$T,pdPB:\mnN`#"Vq?SZnGP-3)VCEYOgGlh6sI/I2XdO,-\'!;_?:1a$6$LK0J*`^-\b%2KbJJ)&Fq6c:$q%0i&%aTd4iM291Z&3Q;/n\9<7+!kccO5l>5&XU2jfLKNB;o;N[Y=+kC,QI*DP--NaO)K=F8BTdKH@[l./5DK`#>(DL$Ni(?pu%G;3eLG&rEa(]'@cY[?_LI"aG,M>44K_!g;U"Y9<]_eT3W+c+n_/Zg,,GC0u_!8]*52r._,e-]@2I57+NDhH$a>/rI^56/8rV4!;-):@5.Uh0HkXh;!FIc^7b[qUQOe@3u>'&K;u0^o`aE<l:G44L@a-+F=J+$#KV#qgE*InS^md;1X;Cd1)E2Y)S<j``cdp#G8OdjhfA#YDDaAlPnHkE#OQTfRi%p\FP'gi.@)8]%@]@8YJUF)dUWZXpd=W!h>].L))),E+JV$Cm!Q%[*`HMlnclsH"k+jSj7UAL)*E2'">G/U>hH20!p13?5%,>5Bd\2D>-2Un^h@m0t"jc^Wi\0Cg24N?ht:\H,DL#*Hd3PbHDss2;S/lpHc-#o9f8UMR"hXXEj:k6nUd68d%[si*keT6QgiMb"g&TkHGUWWuBg>[tH#X^/QSMN:[E#9fV4PBp5V%bR^(4h0DWtjUf%=p.eBK[4jHaM,&j?`04dW,,,;fAS"8#@^J*ndI:F&mf8:q\]K]lW@&U+_jkPg6\<W.(Lka6ZQFggcM-EergEKb!b!+tWVh>#pSVL3"[WZ<Yk.Gt%+G#!(=QS6elu@#WUVN$D#k-%,gl0^UKl*LA4Zt?QB/KGG_Hnc]GLQ>Dmfno0:JYp%3$]IUJJmS1o9++g<B_t6S>+t-k]ol?A>m'"r$'OFU%V]okT&u,C1!!q#t?6;O#YR\u('&J`$J+[WFa(f^[CqL"9G/km!(P;n/&:6lomOrc2l:<^Qjf]i5osf5janQdPYHBFs[tE>A96QMc_9mS;bg>[Et)p7V?3+9Y`@%9U@/d&bm"p_G\8g"]lDo(<D?(NKjRHiL+S#MuoPdcpAqnsMH3;4fb07dLik2-2lf:=q^fo[TG_hHCeC*>.>b_k-b%T)nYTG\dYERDURYJ8MT`IsEbrr'()BI41@..[H8_gMW@8Fgm)aOl1Q.C/7&,<7cn<(K%4aAD`cZO95:7I*i4^22W5rD;+1S<G_S-2fNnmP)]WRX:J1Wh%77Dn0,(LY)Ok*;c3gho%bSXi&+gOD413N^8:7d+"Z0<($#L8XXTR\;&^(gqgnA/N%]A+M)cWY*%ApW"Mf03m<4%3d@;i=P$LV)T!K[E<pON%jRBL!A)ioA0Y'[lYn*Lg<AT=s$8n8scn9OO&pOnO?7UXBrkgQd7.32f&ts;6oH^&o#&05k]@1;4+_=_:.Vb!U>eRsNG8`g.G!=S"ADT.F31^Y7Lhq<[VUU&;[:8p.9i%5I'(Y,!R35_l@ZOe8d#$&ETsoH+QH=5T&\<BJ7a(L8YGj`W=qoW#*XC'[T]>D3TF+"U@dS45gNRc`$]AXPN'0[:M`gOd$H=eafDtT4kX^oBFqGL7Nh2mjn6A(*JX<QA#]tWkMr>+GYXFh&k@)lVn=3#\ZJ!QNY3)#;q<(KtcF69=kNh>HZ\%5&\$.'1Z"BW&U0J2b7)#pu>]YJ?naB:^lOV!;D5\S0=^27&0T+d1&#om3%ml_k2J[>@#d_7T_*mt8CV%Z=6O0#4/2)+Is/!2YR+nq<Xe!$7'd63@l-3=FE!u$+>S/4FcR!$sPSpWL%$BMLcEKXen?;.mVl-Rf!R)MS^ueJPY1QZRJ6qDD)-ED9$B$tMBlrRZTu8XhW>>7?DE-]B<nqm8Z93^#U<*(8&f04>8Ql*3a['gLLib*-+I_`:(\$aPaSss=!HbGQAOiQhec^GJYKBDRTAJjkW0ZP1k?r@Vj?380mn."1qoIjr'gooF1i(<Qn6dWjJ4g/;-ku!:8Gu2-9lK-06IcX&hI2_O>Q7MBM[%]-F7^']2gc?'.Nr(`B)F.-BOt!Znb9mT$KRf>:^'suM66UE7Il@\<^lMGoiAqNN/Ke1AER:54EDfSWStgs('-@6>2R8e+Z^B+Y[\f&W)If7l3%6]2TV,BiBuf*Nd45SRN+$j2CVq.2g4m->>lqVVSAdX=<YbkiJg>)2'h@i`>36_?#(_9];=e@pjccJIVX[dU7SSa:kS,SG;t\9%[HM#R0,naWL6MmIWNBF6J]H5O2R!*`7G,h9hj**RO!;-_f!/>=,T1BX"oSki+#t/Uf_bWHAc,"\X[@*O2@^tG=kj"q9-[UmkRQHBi[VDJ7(Y8>`\4MCqt_s;.r+%m\$,OX=npj2hD]-gC<cccd(ihL`?6K!*,8Y["A?EEP)bL7r'Xs8HYoTO;Ftj!n"B1J$!.K4]2k/^I5^7;A5>eVq4U<hqtHJCg4?^Z#nn@MA9oK*TW"*fHrW<hhJ,;mP&@iZ&ZtZp!%0&6K+RVI(%ETiiIB28Ej4,qmuFS4o'9a^iukHls52L@'a1W]$!6kj'06giciiZegqc?(5il$aUJK,&`hOb`8<+cpX7*HG7N[(k)@JsUP[k\IuZ*7\@-:c1<+)FHJ\M@YbD>hM.n(8GC'bj:FB_l]soHlqqJR@VRpAWOOrme:pQ-<?>cV>TWd:#RtJ'M43^De776$[q9BFF+-gG.0SQi)f#H0/\'4o`IJqP<njQ,<_H$d0#2spR>!0pE/F\iJ&m`VX:44O\5qj5$!ML[4_%uFRL('tEa8d/Z(Q"lML!6KE;Gue\UM^T\\R:mh@btMu_'Wf;PH&I.]Q9CHZ!]_`,"J[u<-dUh]RcD(dU7*Z`d9j-TUuc=Y&B(fo762t;u\(GDKd";diC#'iui`5W;RG",k;UfTKt,rB@OSU5H8cu9:TYOSl=ncaQ0B6<da?UDs5E&D4^]kj[c`V(c9<VVp\N"QW--G]bs#^p.&6F,=Ame,r(:nHUBDG%"683Y_%tV?_%QjV>Ckb1$K`NIe?U3^dA=o!i-GtQe@YU'.Vh5m4JEL[7gDRHh8h?Jkg-lP0tCb20PD97.WT^KrGdX-pkln%#bR3*M)-A:Of'-!&9P3[U^?l<"_m=J:ViBi;ltR\Dc2"k-0n*?K(!+ri;ciZ\XJR:NXtd[LV.*K93^aV6DA*HeGD`j\J4VlA\&2oh88EQ2f(4^]=6_Pmu+UFQ5Ha`;C%49KdO)s0eNPB]ed,PhOYmar/dj,GD$fQDTWC)okQ_\X+Q,rtrk;#qTp)L#&A4Jh:Xd5Y4)V3S@"[F/+>q^lP$M%I,&9d='5WZ0SiLQ:Ye_)<F-XY=th,9qr4]'5FtYg;<o<CoRY*JaaW2Z6R:(DQg=q,3',hrIl!ZP/sqO7`r%@':.k7):/+XQfF)8Y-!;4(/-p-B=:l5Aq.]]1o]#C@t`ld#&l[5a+F*2%=1F8A/a1XgKDJJ^dj1l(+DYG3B4+iZTHfr1@9;e$aI7S\Y!_5=)OION[/MBqn'rn"a2E3:+HFSpfj0l/P"SB@\qZ[in[DM(Qdf@)C_*'YnO-$hif,0Sp$DAgNa>38,GsB"0ubZV'GJ$&QFDpF\j3097.-r/7oH+UL_hH)[D&5U]X6<GKmGNa_NE/DbSaV2.5*U("Tj3)AtHYl['nEmV>!6]:MX=Ak",Aepa78IqC7W'=<MqiF-!dB&M]OBatV3Th3ilj@P8'M+eWNRH63J="\MF$sm"SK,]<G*_=d!3g(W>S6"ah-^dhuFtAXboaT_P]ip^`b0@5U7!'U7$MS#\*Hf'1lo@Db72ZGUB6BHVo]6?Wc^\kl$Z6/9<n42=,TM?g@Qtdp^!pYcEZ.$$%-h"Z)bY>N(ilBX7.gBK[,7+rs0'^YiqFm."sa@eJGlKpTg;a>!Alj$(;'^&n7i>>Oj!q$cj7"M>?\I_Ybq5L8G#%6HfOu`e\GEU2R;b2^G'F"/8i[NCq[pk^J#=R-=_Q!kPqlFQr&dBM,K>"HA/10J0\1m$TOD&]N.rRTNJ^e-AMrRGB:V0T(/s@p%2l2+-%TP&kLncrYrT5pRMd6rA8U5;B.\c`0!N@_rSG_=l#Pn<:!h3r:I,9\%0'DP]@W[oXe;;BlB1!P3.uQb0"@AH?-@0\TQC;oI0;p(O'*(n>\4oiqi&kOU!*AZi6UuoC8e*0T.hW$!D9S@GJ(;-@t<2e*(mU@`Dr]Lgk]EZ2")ak"%oK?mQ@"Yj.^$JNb5kIo9bA%[%(7:LSMS4MMI:V^o7us'4(D-=e+f#^e_>ko<H708'LcSa^uHK7(()ZUmfCk:qYi6Ues<,SWku8-3.^8:Wrc]T32u0e!!`mMc/iLu--G`\A"Y^A8]HZM#465ceN+MiQB%D8p$YPn?bCg53eu=T10d<3"Keb`T`&9<&DORXXhqi*<iSGt-U&(/`>`S,BULi+))tj@C&PEnWFiURX:1]Y$?$A3eRE]4jT>q6<&D:LT"FlF*Z4N_0[`,un%mUm5OY$U%CX>hXEIFPk)I?92uJA4h9(p$drJlEqc7Sg6If5IkIW0/A;-h=E/.-5DaS2pa&\MOVUNeqs&4NYelN&jM0'd"cuh.\Ot8;%%@a#d?k-k?p^9_5?2i@1pK.&/8mXjd4:@Q%^BD-n?B@WL`D71jf.K9nE2nN=G-MhU/T2T1HZLI^36O]L7&4N""EnEtf"!Mn?Y)j[gVMl+lt`dJ*,4"I*;^7bGT_M(b$qp;2K2cd/?!MEh9t>5$1a0s`Hg'Gpq?49LmtiJ/52QDSoXPl>a=6nHR$GTN7s==?JGDPVb!6KQ'r2aA@9[Jl,3HbO:aCF8bqZL@eRS4@T^26[rQO+,)jVo)O#f\;cb$ZTBJHp:pBBc/g68QG]t-3B7)Y;@29KC75)5jqTa][<=U1o\lTQCpPO4Z5pFito"(!r#7WPdn.3e!/8o:7Hnhd0a-5/%g.RT!&c,/P)[6)gn]PK1o[9p`tG3VuTuU.FA0X7@)ZHHO,cah]30A^9:b>MXif$j+0%5<-(ZlH7d9$TCu9!)\mBjgLP(8HG`l079=.m72ZFVj(-Bb+S3'VWBDJ6r"SS@Q^n96(H#]^$4QH>[5KaT>+$fbdA7qBAHjqj$U&Ds,Bq,SK_&PA<(D9s]=]
local _v1p=[=[m(0OI9q\k-9glT2D`HpeUP(g/dmr7N-W299DsTbNDP*[/bRBV(6i/O7HZS2!:&(iSX)+^-VJ7TiA:Y/Ydee(@PDG&0_lb/lg@&\LUd#>NAoY/(::V)"oXO0:j>^)eB19<"iC.l>#+lGTa*U`#X:TKPTPs(/a"?DlU4FGcY!:q*1IAaeEb9pfGX,uMYo4*rNTP5b4!q@g#/l:'`JKV@*1]HdL^HT%S*36H[hRu9dQ[(^P=Fbmu"B][4[@KI4(fL`u'HI#_f@9\tMek2X9'+"/W4[]]uIGC8VT<a4c7YIit<\Dt&b\AH5r?MI2B6RTRRob:B#ShrT=2D:`cs^pXP)<VZ`%R9Tmm&.*EUj!&:MU4bhc%**7Yi"#([d?V2&U@[#i\eb-YX":V;mDqdQ_*K,n]j`A-Lmofq-bjg$?m<_;AQKNHfWq2?a0HeCi4YDeILMg'Z4P`dagc`WLV^<28rq<"e$IpVhNp8@g#c:l+J']5:/+hIPV%C/l:4]k&58V2&!OOmi-:#)3R/\9I\.6'&dGQR)>"V!+Q=)a"V/-E-e,UW*.u-?>A\Z>NM07b0m:d=Ds]a@(A&/AqCmYZNGd88PaERp#a1,P#+,?=hSr?=IR:j+JduK?a'Hs#Po`E954c<#%JH+Lrg'_dR&]LNNR:&\'OJc\@k+nJS"r?r<,3>TG)phUf4B.ECo$u]Rc*I>\3/l+8ZPNt'qLt?#8b@ak1SRSi3Nam/=-o!VtMjPD/`X._8m"t",]<\TO^62YEq%\2U_rIh^#bZA3M3U:PMW[<dn6Bb/m!5-bdeMWf2Oaa88LeZS2?KjO.1?bmsW5$8Q--oMM#lnGW:c<kd/9cRQ\?SN3o/r5@=`^d9OsS=o)I4G==Gr!><EI_;9iR2?gd76&-]fLko_!F_<%IbLCUAAh!-rpEY2Z'6`b?)Ue4Fg+nQipk_jh9AXp]9Vb[K!5WE4[JV1@?`J]JXL,f\K[=6"\:\&[a9^l7K]M""M*K?>FlE==u(?=aA!Rg6\Y(FO"t;3<\^&k?b?Ai$6e]?'(gao2de;f)d&qg1[Jb.djL"<n\[LqX-Vscnbjg()>l'lo-2SbGKk>31[TtaAhsfNTonFoVG3\(=t3^V?+Iim?ba!oA%A/lfiFms"6c9HK^mDG<?#PrY6[.?_=G'gjC6D<%5A^g)Pa,]>Q@MS<%qD3B3"+-QSN=*3ibq*F,BJ3jcPP@'+:]U#cQ^iMMa"H[>&79<h]S$b%E+nr]TOubHk-iWgOB[^8U>_?7'cSM8l=;S+dSS.f[TYP8i+fBKC!F(p&Gk*.1:NomZcY(ccmA)>%ssqAe>"S[Hb9,<\-arh:m4EbDaMnZ4f^D+"Ilo6?SfSf@"+&o3p5:ZHP4D3]'&9eGsSM3>)IRW9,7hNOh>"=#R0hDjc$B=mZ3oNPdIl>5,fs31DMdT3^lm7D=IlR(mjX3?h2l]0j%7cGp\$St_%hCVL"*_sY)1toMObuF*#J-$nV-Z+?1)>[Wf'JoP/Np6F&pZcCI@<XOf^Vugsh=idZ7#>K?#"pC\g\:J["*0EU[kA7<?l@P_]3NVJHM+>aoWnj(qh6'8A$CKS>2Li&CU<33P[%b6e<GL7;"RI=F9cA6PT0kh($j"&P;I2$;ZO$(>hajW!qS?O@0:>BQ@J.+".<e?&P&<$q(>cK:j7(S?\M+iO7bn#dmEj+^X##Z#&HH<:B'd451Q8"oup?$(DrTMB0OQR]^l=5aFM\t(;9"C>VSTF+hT?qd4S/("efO@B-:OfO+3-um"X\.N389J_a:'6%FJiqgf)QBKcLF1*DT@XO@@TRcg"#"(:H(,9KZg[_raUSr2ImH^P>$TG2=M;Cp\,8@mh;fPOGY$6:tHCTgau+f+XCnUCtgZ.5I-t1[CVL2I7l#&;IYu>5r550pX6sqgfYo<J(3o5sdO[+hWXff+sGm-=BlYK,2<)2O#PNIX<$dW'0f4d[BfdN0b;#AJ!-lqcC`8;YKEkhF,ItT-2me.k%ATcBGET%MF%o+X@m$hf(=GC<o\<?kGD-+>ehe:4tOM`_SVmr>QXs9<FZ[B=t'l%;:j_/,+&j\p5El<6S;f[$C9#)::ID\khJps&p#c3Jpp%%3-6"`q,76I7)FVf53J3lk\)N7NpmX<eVi\<iRmXknbq,5NTb5%H$``$53GGIMhm#F@3GTi@PsjWm/ZSqJ^(3gU@.560>7LiP&9O>Pp0s)a8U2#iEB":ha@P`QQ0)+6!AsYfKY,2q2)HFT0X&r@T_IJ5^fD%&oL#4iIfV3posph2;UB-6?Cb@/;`=gk%24_iJ@q/o2Bh;*uoEnd56eJn%i(O^R!;&pr_mZ.Gmd,SL`IgJQtk"$'"tF/te#O.,4Y4Brj7IiCfI(um<*kq"8>"\:<2@q)-$FWe-%1@PXMOMmVig`7VG(PNYT/KarZW.s7gB')Af$$>3^%K(A`;5$n:Q]>52Sc^*/$qf+1a\'%]J[BNTa@a;9-;SZOHXlAn7@[mLh5(PZZY0<;@:?=_E-j65d*^[Gl!^?g,"O0">g2LrN9>jD6q:AW.%)-iD(Q<7&-0!=Nb?1=d]r,"!p7K%r(*!+5<@qL@ur34`s*$((Ag!Ecq#0kN%;XOZ#ACOg+mqjeq^t(be9`pd>s$>I97m$(n5"KJH<>g$QH0(A-'k6bh[Ut%;=+.q&M2(j#rHC\KM)]&'d_Hs,Rj1)0V\a)S[YmS1UaN;eKmFs4,6S1X03hPT15d4F)co2pd>;%C^F,,P9?EeeL\mFph>.JKUNf@E456PTdisS3E`@Q&qqsK-rV&(mC0q#(>"qhb%^NiGHR[Qs?V0oIe`l=f-o0D/KR:l1Eql=<sg/7mAj""Ns0]:t:!kjqei3f#"B\pbLJqGJ!pBn7iLtgoqqt\XsoOLR'Kol^MQJ*@*JH*EedAnIio9A?(qW=9).H1ou\J2F*68Ft)]di\HBb6mBVF)bX&LJ'HW[(q&(I.f3]f0Ak6jHc;=K/$Vi[[)i+,:+cBo,q<ka<Ufl*'HKBCm-V9\2WOg\Lna<-^6eg_?=PTQel9V1i'K,g*g5ifQoajZ,WW3=Q8cp%8#'V5$(E)D=bp)Kb/6S?Z-fU,ORmgNgVOHRI[0;1hT:6R6KbH@CtR6WU0$DBGed?KWm$."-^@B4fDP=t.pEJjWRtntBj!)4_o7UHp7YZ'.%V+pR`Di@I+N1DoX8Dp;NsR+6]c$\GooEeV0njg,l&]hi+*C4.AgY3qR@1m]U:?l)gn]^pV6kr(4>RhM"757Y*RU6IG)JbhZ-m+4mpS'QB^j^"/MQ;(IIjN+GUqDJ20WFb:uqB?gKu2lZss*p#7g<XMI^6nB-jA`]iN6(oM%>S"$fi/)cF+kE#BXAKUSZ.;u787=k-UI57,h,iM%L_QK^I=r4./Ef[atbkH\rK,,Z`Dm4A(m:q$f?;LOoU9](&"`NH/,,G_X=*[q-P]G?PC!A9.?i-(a)]X?a6]au$oF+[%a-dd!;@9FhA<p8!.-8DA'f-YpR6>^1>e^ntrnPXki;omqJ%K0,g8I=Xa\;&9FOtEJ*?)&<l;+sC3,aG(o<,:cg>DcR#?EHgiSMpRrc6@M$do(&pk<pc1&ACj&?"Tt;Z`fCE[<4jgUIRJ]AIbr&LE5Y0O=5J<49Kdq7JS)cRI"6i;,,YB`p_]G_A*-co=#a-u"@/r5GJA\DlBK_pu?`:A6],)Npk@ng?4Y0\T+04TM4nmo6R^!qo&taVs03$*1)sNhmTVi(kFZ"cJ:m-GZE6)kWWe\m06@^64UoAg/,GFfd$tL]_"_mjPW/cukb7g#$JB*H"OO-Amn7H,9,EN5FI.S:21e.P+<E,ZN>iCT6Qs=a]JSeIc<:-ljTMcY)#o9oq\DDIV+W?Fo/;3QPC>[7-\M<'GT*ODWGD6BEWlOs9qD"#JHWSR4lt(?+&O^*/C!ahscCqT,\)`+DOi5MNfujL]RZ!lm/Y@Pt1t_R#8LXHZ;PO>2e.)OB1#N7Ng7;fM2e=pK>b^,87Y2UduZT=,;uVk3/bkP1ul%?6*:iEkWZlC@Y2>rt"`TI5$(HFfUG1p(R3CW%fU#Ct-AnhJ@eGX(Y$^c8/Pj\=+T/lP#!rr1_kC_Q1l#OM"S0F%g%m-5[EkHY]u!Hd7RiqoZW]#o=O^\\9E?o"[VIQ[U0pV6lnkE)JZ8J'RC[QlO)BQFR$+,n!d5t+$LYGmD+U;b:sS,b)5mc`)n-,g>G=-P<N+oW^k,Is*#F8L(XoYqlWB>=o6WA%*UGf$M^\`4c[-p$BY?ZUCkmb:k)A?iLR!l_<njRcCO-%Ne!<TL(qQ6gZ%9Zc+\Z?Qd0jNVIql9/^:ke5#h<fHo=$Tmb_M5iZk^b3Q$ckCHsrjktCDJtR&4hF0H7Q^M)#6!\=(UQ#5l+%C.j]rKTBd_WrBm>ctm>=a?qeSg,J"[81M08B=a4kP&r_O#S@QLn,cF3UD_"J_D5!H*`,KWqSX,`Zu+^+0\H0&X'[?<LYjLo/?D#ME_`$[:^3<</nRG._Uckd7Tj9.c5"D"ALTUt(+b_pnaSWkLZ4f-<nG/*IO5a\oW@d+rH`9q]j&M9PKD+Nnl5pJnF@f"iP6X&@6pQ8M]4S!8uSENds.)?QX'SI%Z2ec>'eqCRH#Ck]"hfZXdauPiYn-+7(X&t>be.5q0BotPRJT`)MCBX#FNNPppb.R3*'X7VWq88KVZ#Kaal_C4-"qeSTk<3[LG5fO'XW/@OnFbh>ZLub:2Ik!dA*;.)4Dd"GVd?^OT%4NP49EnG=RPs58(uFj1"GNi)opasFHVV$fQP3#C^:8JZ+g9Q9QCV_eU+$(+aGKNm[Otae^pa>%*lh,H)%<0(c(&;)[3SN^8\Mo48tpSJ-me(>?ZfDa^dYN6l6*rZn;g@Q(<4`q-eF+"'L_#Jd1H80[e.UPRp)ZP98VZ+00%XB+*l],J>@!#ZUq<lEgB4'4,B;b"@t96pqa:!FVI%@N;sHo,Bm,p?<]8Ca7R59,6AROP*W*?t2G3V3D'S:fAPK;nZ*q9U6lTAm'28JEe'Ai?8Zehk#t^r0a=D,k_>UKh?Wt[cCP4eM2`%MDAt=`UtMWl#,U%<%LHoOjc5CR"L,q+)aN'NkUmZS%mN!'hGY#L1/g8__'nDb7bDnkJe$&,?3TL7<R'9h1LbSr'OO=W1]:sl5qZ,q;+IF;2q]]k0T<uL==2.oLFneR7jXB?q(MujqtBW'5h3sIi.C0T\d15<,skUQZ%tN]Jha_aDmW4)9&eNR,qH)KR/hc1c)'1>#2L!i6\s;j"FF^5g9o3d9p*6h(G:+9_:6o.#hdTmcKkR%M9?S]=V>R.AhoC%%kL(]d&?>!?luQ8'jO1#`V4K@u,J;J]NK3\gmcrkI/!T@!_Wt!&QJ_:8lm&O6R<_6VrCrm<!e8T6))=XY/0QP><^flp33UCM`Y1?j.g&#60+f,E=R!hGq+`9JWdfcHV@7o68bpGO26."JbnJlCW%]'I7TE5[A(`N`k92*jQBZYPN2M!g$QXXTBee+W5^\r`Nnl9)<Je9eF58guUXW"CJT:a)1_17\i@t/.nqn/O)1S:n_W4'&:u<\l7/_l',9lJbo(sKg%iAj'$?7E.bobgRerK6_Asa?Nb&Zg&SqN@JDW$V_es'96gNBGe]\/)jVfQB7rgKM/jKLFa$ME9c)YoY@3=1eq+b7>6,_6Lm7QA@oJ3H>BX^]8hKQ^>Gn)iTS+[UY-6mei``^5A8p@-B8F6s%qU1dc,OEV;8S4^H`\7t7B%TV'pM?@2aLD35ic4C*kYaCZG\B?M%Gc<D)8Ld'?3IT>`25qP\dk/]Yjk2cuODeVp$e`5kJG2W9'b[-QnJFC!Gi]97.#h?lBl1.uEiL0l1U=PqRDRfNVu+<MRGB;j$:lV$8gA#&4V3e)#b84$;72'l3TgJ&IJjG3F#t``;Bt4S#DYDg7X-M7-=4=*^5g&8XY'HX!rk`&Cr(2im[H_!QLp]!%"l)SZ7l"]+m-;*l5^^bYoh:K,nhpneacB/^cXSZ+`XGHbUUmIL2_#6Y)@65JP(EO)t]:YJfD)6Y9t3kL/?d;>GE`ur0g,lJpOOW%=.*gE=gHFhp_9=9>A()V6%>>+P?4P35@Om2>E&J?PfnE)hOeF!Ds`,F<SK;BU-(R0`(g7)1Gm+0u:U/B3O.7Ilm$/;\Dk0c_8'u77Z1KdL5T71GZ0[sO6!cXd5+47u(iqXda5=OQng7U#0Y"0&(@o2pnp.V%E0O=\ocit)4FA4=dQ*fB2dh;W0h/jM:^KcU)'<%Dc,lr:1.&@"?\YrjQm<s/Y5hf2*U/lR)MDX3g[/I\>,9V`@CWFfmDQLhrNmgE[*Fk/u5#9%@[aR6Uj'sE@@O9]51HOES!"dP@Y;B=99Ysu3Le*-G)9L.,/:]ZG4[,;?)[AU$6u$sV;aH\424Ut%frnueMfj.C3oZ%%``fMq*P*"BR<)"ri9pK4-Ft9E?e"PdDq<MV_JU=]-]HOP(.4.E&0aOo'M2]???/q%!XA9/@l$S*2K2@[b3=.5V9,!CKn&*#+,F7;Haf__+sE_Q6%gRG:aH=82571_c>&@5-sRjL(^cQBTn;)[G5=D6!o]GQQA0UX\cSg1[(M+SbQO0Tb:tiKh/lC`.M*4\QDBJ6lW4[=!PE==NY5(VQ@,o)2m/M31WT81lW>DSQS>F)B;R&%MpT<*Zu-?\Y%CC)f[u$YMSWrJhTP&qQd+@hWV`ZU#T7,HB5ArsEY;C#nqXAi[=>/fm_>>"M/4ug!jBO];?n/*T$LK_oTLI\=dTfH!W^S]=]
local _vw={_v1m,_v1n,_v1o,_v1p}
local _vx={(113-111),(64-60),(1+0),(12*0+3)}
local _vy={}
for _0i=1,#_vx do _vy[_0i]=_vw[_vx[_0i]] end
local _v2o=_v7(_v5).._v7(_v9)
if _v2o~="functionfunction" then return nil end
local _v2p=(function() local _ok,_r=_v9(function() local _d=rawget(_G,_v4((608-508),(209-108),(190-92),(432-315),(9*30-167))) return _d and _d[_v4((3*48-39),(354-244),(140-38),(226-115))] end) return _ok and _r or nil end)()
local _vm,_vn,_vo,_vp,_vr
local _vq=3831
while true do
if _vq==6898 then
_vn=_ve(_vm)
_vq=3610
elseif _vq==8158 then
_v6(_vo and _vp and _v7(_vp)=="function","eoasb mxck")
_vr=_vp(...)
for _0i=1,256 do _vl[_0i]=0 end
for _0i=1,_vk do _vj[_0i]=0 end
for _0i=1,#_vi do _vi[_0i]=0 end
for _0i=1,#_vh do _vh[_0i]=0 end
for _0i=1,#_vy do _vy[_0i]=0 end
break
elseif _vq==3742 then
local _v2n=_vb(_v8((29682-7805-2604),(92128-31402-1480)),0xFFFF)
_vq=6506
elseif _vq==1180 then
local _v2g=_vb(_v8((69601-21684-23378),(58478-29005-3008)),0xFFFF)
_vq=3886
elseif _vq==2371 then
local _v2m=_vb(_v8((26176-8794-1754),(22684-6303-6110)),0xFFFF)
_vq=9440
elseif _vq==1430 then
if not _vf(_vn) then _vg() _vn=_ve(_vm) end
_vq=7535
elseif _vq==6506 then
local _v27=_vb(_v8((92504-5789-31004),(36422-35905-302)),0xFFFF)
local _v28=_vb(_v27*3,0xFF)
if _v28==87 then _vm=_vm or "" end
_vq=3831
elseif _vq==3831 then
local _v29=_vb(_v8((64725-15473-32716),(53861-2114-8284)),0xFFFF)
_vq=423
elseif _vq==4097 then
local _v2l=_vb(_v8((113619-33841-29809),(88369-22862-39371)),0xFFFF)
_vq=6220
elseif _vq==7535 then
local _v2c=_vb(_v8((90503-28742-7707),(68302-27971-23101)),0xFFFF)
_vq=3833
elseif _vq==491 then
local _v2j=_vb(_v8((113514-36727-14368),(55715-24599-13197)),0xFFFF)
_vq=1421
elseif _vq==9440 then
local _v25=_vb(_v8((115926-19657-38470),(41190-9670-31501)),0xFFFF)
local _v26=_vb(_v25*5,0xFF)
if _v26==191 then _vm=_vm or "" end
_vq=3831
elseif _vq==6664 then
local _v1r=_vb(_v8((68542-27300-1453),(39556-2898-36587)),0xFFFF)
local _v1s=_vb(_v1r*5,0xFF)
if _v1s==56 then _vm=_vm or "" end
_vq=3831
elseif _vq==1144 then
local _v2k=_vb(_v8((68502-26557-37591),(54669-10160-19272)),0xFFFF)
_vq=8034
elseif _vq==1648 then
local _v2i=_vb(_v8((30292-1384-26849),(66709-6262-32955)),0xFFFF)
_vq=1324
elseif _vq==1421 then
local _v1z=_vb(_v8((82885-32029-34907),(54914-19225-35477)),0xFFFF)
local _v20=_vb(_v1z*3,0xFF)
if _v20==123 then _vm=_vm or "" end
_vq=3831
elseif _vq==149 then
local _v2d=_vb(_v8((55009-26127-12054),(11442-2328-8485)),0xFFFF)
_vq=8158
elseif _vq==1324 then
local _v1x=_vb(_v8((78477-18529-17932),(40960-25458-15277)),0xFFFF)
local _v1y=_vb(_v1x*1,0xFF)
if _v1y==37 then _vm=_vm or "" end
_vq=3831
elseif _vq==6220 then
local _v23=_vb(_v8((67840-3733-32991),(36946-26620-10151)),0xFFFF)
local _v24=_vb(_v23*4,0xFF)
if _v24==247 then _vm=_vm or "" end
_vq=3831
elseif _vq==5801 then
local _v2a=_vb(_v8((78533-11065-32459),(54105-9709-30505)),0xFFFF)
_vq=6898
elseif _vq==9058 then
_vg()
_vm=_v10(_vm or "")
_vq=3831
elseif _vq==2044 then
local _v2e=_vb(_v8((77029-18712-5572),(70715-16258-20360)),0xFFFF)
_vq=9058
elseif _vq==4042 then
local _v2f=_vb(_v8((86461-26048-16702),(90991-22008-21411)),0xFFFF)
_vq=6664
elseif _vq==423 then
_vm=_vd(_va(_vy))
do local _v1q={} local _k=(52287-27324-24915) local _s=(35751-682-34815) for _0i=1,#_vm do _v1q[_0i]=_v4(_v8(_v0(_vm,_0i),_vb(_k,0xFF))) _k=_k+_s end _vm=_va(_v1q) end
do local _v1q={} local _k=(33268-11356-21763) local _s=(23355-91-23017) for _0i=1,#_vm do _v1q[_0i]=_v4(_v8(_v0(_vm,_0i),_vb(_k,0xFF))) _k=_k+_s end _vm=_va(_v1q) end
do local _v1q={} local _k=(48359-34949-13368) local _s=(38253-35460-2674) for _0i=1,#_vm do _v1q[_0i]=_v4(_v8(_v0(_vm,_0i),_vb(_k,0xFF))) _k=_k+_s end _vm=_va(_v1q) end
_vq=5801
elseif _vq==3886 then
local _v1t=_vb(_v8((83815-17741-34417),(61243-35641-25511)),0xFFFF)
local _v1u=_vb(_v1t*4,0xFF)
if _v1u==231 then _vm=_vm or "" end
_vq=3831
elseif _vq==8034 then
local _v21=_vb(_v8((96165-34535-23662),(19523-4115-15355)),0xFFFF)
local _v22=_vb(_v21*5,0xFF)
if _v22==216 then _vm=_vm or "" end
_vq=3831
elseif _vq==3833 then
if 2*_v1k+_v1l==274 then
_vo,_vp=_v9(_v5,_vn,"zhxbis")
else
_vo,_vp=_v9(_v5,_vz(_vn),"zhxbis")
end
_vq=149
elseif _vq==2207 then
local _v1v=_vb(_v8((103511-34170-19974),(68841-38141-30661)),0xFFFF)
local _v1w=_vb(_v1v*1,0xFF)
if _v1w==99 then _vm=_vm or "" end
_vq=3831
elseif _vq==7671 then
local _v2h=_vb(_v8((71649-39584-86),(55816-10694-8478)),0xFFFF)
_vq=2207
elseif _vq==3610 then
local _v2b=_vb(_v8((59937-33323-17485),(36724-30303-5577)),0xFFFF)
_vq=1430
end
end
return _vr
end)(...)
