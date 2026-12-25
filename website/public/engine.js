(function dartProgram(){function copyProperties(a,b){var s=Object.keys(a)
for(var r=0;r<s.length;r++){var q=s[r]
b[q]=a[q]}}function mixinPropertiesHard(a,b){var s=Object.keys(a)
for(var r=0;r<s.length;r++){var q=s[r]
if(!b.hasOwnProperty(q)){b[q]=a[q]}}}function mixinPropertiesEasy(a,b){Object.assign(b,a)}var z=function(){var s=function(){}
s.prototype={p:{}}
var r=new s()
if(!(Object.getPrototypeOf(r)&&Object.getPrototypeOf(r).p===s.prototype.p))return false
try{if(typeof navigator!="undefined"&&typeof navigator.userAgent=="string"&&navigator.userAgent.indexOf("Chrome/")>=0)return true
if(typeof version=="function"&&version.length==0){var q=version()
if(/^\d+\.\d+\.\d+\.\d+$/.test(q))return true}}catch(p){}return false}()
function inherit(a,b){a.prototype.constructor=a
a.prototype["$i"+a.name]=a
if(b!=null){if(z){Object.setPrototypeOf(a.prototype,b.prototype)
return}var s=Object.create(b.prototype)
copyProperties(a.prototype,s)
a.prototype=s}}function inheritMany(a,b){for(var s=0;s<b.length;s++){inherit(b[s],a)}}function mixinEasy(a,b){mixinPropertiesEasy(b.prototype,a.prototype)
a.prototype.constructor=a}function mixinHard(a,b){mixinPropertiesHard(b.prototype,a.prototype)
a.prototype.constructor=a}function lazy(a,b,c,d){var s=a
a[b]=s
a[c]=function(){if(a[b]===s){a[b]=d()}a[c]=function(){return this[b]}
return a[b]}}function lazyFinal(a,b,c,d){var s=a
a[b]=s
a[c]=function(){if(a[b]===s){var r=d()
if(a[b]!==s){A.ij(b)}a[b]=r}var q=a[b]
a[c]=function(){return q}
return q}}function makeConstList(a,b){if(b!=null)A.u(a,b)
a.$flags=7
return a}function convertToFastObject(a){function t(){}t.prototype=a
new t()
return a}function convertAllToFastObject(a){for(var s=0;s<a.length;++s){convertToFastObject(a[s])}}var y=0
function instanceTearOffGetter(a,b){var s=null
return a?function(c){if(s===null)s=A.dM(b)
return new s(c,this)}:function(){if(s===null)s=A.dM(b)
return new s(this,null)}}function staticTearOffGetter(a){var s=null
return function(){if(s===null)s=A.dM(a).prototype
return s}}var x=0
function tearOffParameters(a,b,c,d,e,f,g,h,i,j){if(typeof h=="number"){h+=x}return{co:a,iS:b,iI:c,rC:d,dV:e,cs:f,fs:g,fT:h,aI:i||0,nDA:j}}function installStaticTearOff(a,b,c,d,e,f,g,h){var s=tearOffParameters(a,true,false,c,d,e,f,g,h,false)
var r=staticTearOffGetter(s)
a[b]=r}function installInstanceTearOff(a,b,c,d,e,f,g,h,i,j){c=!!c
var s=tearOffParameters(a,false,c,d,e,f,g,h,i,!!j)
var r=instanceTearOffGetter(c,s)
a[b]=r}function setOrUpdateInterceptorsByTag(a){var s=v.interceptorsByTag
if(!s){v.interceptorsByTag=a
return}copyProperties(a,s)}function setOrUpdateLeafTags(a){var s=v.leafTags
if(!s){v.leafTags=a
return}copyProperties(a,s)}function updateTypes(a){var s=v.types
var r=s.length
s.push.apply(s,a)
return r}function updateHolder(a,b){copyProperties(b,a)
return a}var hunkHelpers=function(){var s=function(a,b,c,d,e){return function(f,g,h,i){return installInstanceTearOff(f,g,a,b,c,d,[h],i,e,false)}},r=function(a,b,c,d){return function(e,f,g,h){return installStaticTearOff(e,f,a,b,c,[g],h,d)}}
return{inherit:inherit,inheritMany:inheritMany,mixin:mixinEasy,mixinHard:mixinHard,installStaticTearOff:installStaticTearOff,installInstanceTearOff:installInstanceTearOff,_instance_0u:s(0,0,null,["$0"],0),_instance_1u:s(0,1,null,["$1"],0),_instance_2u:s(0,2,null,["$2"],0),_instance_0i:s(1,0,null,["$0"],0),_instance_1i:s(1,1,null,["$1"],0),_instance_2i:s(1,2,null,["$2"],0),_static_0:r(0,null,["$0"],0),_static_1:r(1,null,["$1"],0),_static_2:r(2,null,["$2"],0),makeConstList:makeConstList,lazy:lazy,lazyFinal:lazyFinal,updateHolder:updateHolder,convertToFastObject:convertToFastObject,updateTypes:updateTypes,setOrUpdateInterceptorsByTag:setOrUpdateInterceptorsByTag,setOrUpdateLeafTags:setOrUpdateLeafTags}}()
function initializeDeferredHunk(a){x=v.types.length
a(hunkHelpers,v,w,$)}var J={
dS(a,b,c,d){return{i:a,p:b,e:c,x:d}},
dP(a){var s,r,q,p,o,n="_$dart_js",m=a[v.dispatchPropertyName]
if(m==null)if($.dQ==null){A.i6()
m=a[v.dispatchPropertyName]}if(m!=null){s=m.p
if(!1===s)return m.i
if(!0===s)return a
r=Object.getPrototypeOf(a)
if(s===r)return m.i
if(m.e===r)throw A.f(A.eh("Return interceptor for "+A.p(s(a,m))))}q=a.constructor
if(q==null)p=null
else{o=$.cY
if(o==null)o=$.cY=A.da(n)
p=q[o]}if(p!=null)return p
p=A.ib(a)
if(p!=null)return p
if(typeof a=="function")return B.L
s=Object.getPrototypeOf(a)
if(s==null)return B.B
if(s===Object.prototype)return B.B
if(typeof q=="function"){o=$.cY
if(o==null)o=$.cY=A.da(n)
Object.defineProperty(q,o,{value:B.u,enumerable:false,writable:true,configurable:true})
return B.u}return B.u},
e5(a){if(a<256)switch(a){case 9:case 10:case 11:case 12:case 13:case 32:case 133:case 160:return!0
default:return!1}switch(a){case 5760:case 8192:case 8193:case 8194:case 8195:case 8196:case 8197:case 8198:case 8199:case 8200:case 8201:case 8202:case 8232:case 8233:case 8239:case 8287:case 12288:case 65279:return!0
default:return!1}},
fs(a,b){var s,r
for(s=a.length;b<s;){r=a.charCodeAt(b)
if(r!==32&&r!==13&&!J.e5(r))break;++b}return b},
ft(a,b){var s,r,q
for(s=a.length;b>0;b=r){r=b-1
if(!(r<s))return A.m(a,r)
q=a.charCodeAt(r)
if(q!==32&&q!==13&&!J.e5(q))break}return b},
an(a){if(typeof a=="number"){if(Math.floor(a)==a)return J.aQ.prototype
return J.bK.prototype}if(typeof a=="string")return J.ae.prototype
if(a==null)return J.aR.prototype
if(typeof a=="boolean")return J.bJ.prototype
if(Array.isArray(a))return J.r.prototype
if(typeof a!="object"){if(typeof a=="function")return J.M.prototype
if(typeof a=="symbol")return J.as.prototype
if(typeof a=="bigint")return J.ar.prototype
return a}if(a instanceof A.h)return a
return J.dP(a)},
dN(a){if(typeof a=="string")return J.ae.prototype
if(a==null)return a
if(Array.isArray(a))return J.r.prototype
if(typeof a!="object"){if(typeof a=="function")return J.M.prototype
if(typeof a=="symbol")return J.as.prototype
if(typeof a=="bigint")return J.ar.prototype
return a}if(a instanceof A.h)return a
return J.dP(a)},
dO(a){if(a==null)return a
if(Array.isArray(a))return J.r.prototype
if(typeof a!="object"){if(typeof a=="function")return J.M.prototype
if(typeof a=="symbol")return J.as.prototype
if(typeof a=="bigint")return J.ar.prototype
return a}if(a instanceof A.h)return a
return J.dP(a)},
i2(a){if(typeof a=="string")return J.ae.prototype
if(a==null)return a
if(!(a instanceof A.h))return J.aw.prototype
return a},
aa(a,b){if(a==null)return b==null
if(typeof a!="object")return b!=null&&a===b
return J.an(a).D(a,b)},
f5(a,b){if(typeof b==="number")if(Array.isArray(a)||typeof a=="string"||A.i9(a,a[v.dispatchPropertyName]))if(b>>>0===b&&b<a.length)return a[b]
return J.dN(a).l(a,b)},
f6(a,b){return J.i2(a).aB(a,b)},
f7(a,b){return J.dO(a).H(a,b)},
f8(a,b){return J.dO(a).C(a,b)},
V(a){return J.an(a).gp(a)},
ab(a){return J.dO(a).gq(a)},
dq(a){return J.dN(a).gm(a)},
f9(a){return J.an(a).gt(a)},
aH(a){return J.an(a).i(a)},
j:function j(){},
bJ:function bJ(){},
aR:function aR(){},
t:function t(){},
a2:function a2(){},
bY:function bY(){},
aw:function aw(){},
M:function M(){},
ar:function ar(){},
as:function as(){},
r:function r(a){this.$ti=a},
bI:function bI(){},
cq:function cq(a){this.$ti=a},
aI:function aI(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
aS:function aS(){},
aQ:function aQ(){},
bK:function bK(){},
ae:function ae(){}},A={dw:function dw(){},
a4(a,b){a=a+b&536870911
a=a+((a&524287)<<10)&536870911
return a^a>>>6},
dA(a){a=a+((a&67108863)<<3)&536870911
a^=a>>>11
return a+((a&16383)<<15)&536870911},
dL(a,b,c){return a},
dR(a){var s,r
for(s=$.L.length,r=0;r<s;++r)if(a===$.L[r])return!0
return!1},
du(){return new A.ba("No element")},
ax:function ax(){},
aJ:function aJ(a,b){this.a=a
this.$ti=b},
bc:function bc(){},
aK:function aK(a,b){this.a=a
this.$ti=b},
bN:function bN(a){this.a=a},
cx:function cx(){},
aO:function aO(){},
aY:function aY(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
R:function R(a,b,c){this.a=a
this.b=b
this.$ti=c},
a0:function a0(a,b,c){this.a=a
this.b=b
this.$ti=c},
E:function E(){},
bs:function bs(){},
fh(){throw A.f(A.ei("Cannot modify constant Set"))},
eS(a){var s=A.eR(a)
if(s!=null)return s
return"minified:"+a},
i9(a,b){var s
if(b!=null){s=b.x
if(s!=null)return s}return t.p.b(a)},
p(a){var s
if(typeof a=="string")return a
if(typeof a=="number"){if(a!==0)return""+a}else if(!0===a)return"true"
else if(!1===a)return"false"
else if(a==null)return"null"
s=J.aH(a)
return s},
b5(a){var s,r=$.e8
if(r==null)r=$.e8=Symbol("identityHashCode")
s=a[r]
if(s==null){s=Math.random()*0x3fffffff|0
a[r]=s}return s},
fy(a,b){var s,r=/^\s*[+-]?((0x[a-f0-9]+)|(\d+)|([a-z0-9]+))\s*$/i.exec(a)
if(r==null)return null
if(3>=r.length)return A.m(r,3)
s=r[3]
if(s!=null)return parseInt(a,10)
if(r[2]!=null)return parseInt(a,16)
return null},
bZ(a){var s,r,q,p
if(a instanceof A.h)return A.K(A.aF(a),null)
s=J.an(a)
if(s===B.J||s===B.M||t.D.b(a)){r=B.w(a)
if(r!=="Object"&&r!=="")return r
q=a.constructor
if(typeof q=="function"){p=q.name
if(typeof p=="string"&&p!=="Object"&&p!=="")return p}}return A.K(A.aF(a),null)},
e9(a){var s,r,q
if(a==null||typeof a=="number"||A.dI(a))return J.aH(a)
if(typeof a=="string")return JSON.stringify(a)
if(a instanceof A.a1)return a.i(0)
if(a instanceof A.a5)return a.aA(!0)
s=$.f4()
for(r=0;r<1;++r){q=s[r].bc(a)
if(q!=null)return q}return"Instance of '"+A.bZ(a)+"'"},
fx(a){var s=a.$thrownJsError
if(s==null)return null
return A.aE(s)},
m(a,b){if(a==null)J.dq(a)
throw A.f(A.d8(a,b))},
d8(a,b){var s,r="index"
if(!A.eD(b))return new A.W(!0,b,r,null)
s=J.dq(a)
if(b<0||b>=s)return A.fn(b,s,a,r)
return new A.b6(null,null,!0,b,r,"Value not in range")},
f(a){return A.A(a,new Error())},
A(a,b){var s
if(a==null)a=new A.Z()
b.dartException=a
s=A.ik
if("defineProperty" in Object){Object.defineProperty(b,"message",{get:s})
b.name=""}else b.toString=s
return b},
ik(){return J.aH(this.dartException)},
dV(a,b){throw A.A(a,b==null?new Error():b)},
dW(a,b,c){var s
if(b==null)b=0
if(c==null)c=0
s=Error()
A.dV(A.hn(a,b,c),s)},
hn(a,b,c){var s,r,q,p,o,n,m,l,k
if(typeof b=="string")s=b
else{r="[]=;add;removeWhere;retainWhere;removeRange;setRange;setInt8;setInt16;setInt32;setUint8;setUint16;setUint32;setFloat32;setFloat64".split(";")
q=r.length
p=b
if(p>q){c=p/q|0
p%=q}s=r[p]}o=typeof c=="string"?c:"modify;remove from;add to".split(";")[c]
n=t.j.b(a)?"list":"ByteData"
m=a.$flags|0
l="a "
if((m&4)!==0)k="constant "
else if((m&2)!==0){k="unmodifiable "
l="an "}else k=(m&1)!==0?"fixed-length ":""
return new A.bb("'"+s+"': Cannot "+o+" "+l+k+n)},
cj(a){throw A.f(A.X(a))},
a_(a){var s,r,q,p,o,n
a=A.eQ(a.replace(String({}),"$receiver$"))
s=a.match(/\\\$[a-zA-Z]+\\\$/g)
if(s==null)s=A.u([],t.s)
r=s.indexOf("\\$arguments\\$")
q=s.indexOf("\\$argumentsExpr\\$")
p=s.indexOf("\\$expr\\$")
o=s.indexOf("\\$method\\$")
n=s.indexOf("\\$receiver\\$")
return new A.cE(a.replace(new RegExp("\\\\\\$arguments\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$argumentsExpr\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$expr\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$method\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$receiver\\\\\\$","g"),"((?:x|[^x])*)"),r,q,p,o,n)},
cF(a){return function($expr$){var $argumentsExpr$="$arguments$"
try{$expr$.$method$($argumentsExpr$)}catch(s){return s.message}}(a)},
eg(a){return function($expr$){try{$expr$.$method$}catch(s){return s.message}}(a)},
dx(a,b){var s=b==null,r=s?null:b.method
return new A.bL(a,r,s?null:b.receiver)},
bA(a){var s
if(a==null)return new A.cv(a)
if(a instanceof A.aP){s=a.a
return A.a9(a,s==null?A.aA(s):s)}if(typeof a!=="object")return a
if("dartException" in a)return A.a9(a,a.dartException)
return A.hT(a)},
a9(a,b){if(t.Q.b(b))if(b.$thrownJsError==null)b.$thrownJsError=a
return b},
hT(a){var s,r,q,p,o,n,m,l,k,j,i,h,g
if(!("message" in a))return a
s=a.message
if("number" in a&&typeof a.number=="number"){r=a.number
q=r&65535
if((B.c.b_(r,16)&8191)===10)switch(q){case 438:return A.a9(a,A.dx(A.p(s)+" (Error "+q+")",null))
case 445:case 5007:A.p(s)
return A.a9(a,new A.b4())}}if(a instanceof TypeError){p=$.eU()
o=$.eV()
n=$.eW()
m=$.eX()
l=$.f_()
k=$.f0()
j=$.eZ()
$.eY()
i=$.f2()
h=$.f1()
g=p.B(s)
if(g!=null)return A.a9(a,A.dx(A.z(s),g))
else{g=o.B(s)
if(g!=null){g.method="call"
return A.a9(a,A.dx(A.z(s),g))}else if(n.B(s)!=null||m.B(s)!=null||l.B(s)!=null||k.B(s)!=null||j.B(s)!=null||m.B(s)!=null||i.B(s)!=null||h.B(s)!=null){A.z(s)
return A.a9(a,new A.b4())}}return A.a9(a,new A.c6(typeof s=="string"?s:""))}if(a instanceof RangeError){if(typeof s=="string"&&s.indexOf("call stack")!==-1)return new A.b9()
s=function(b){try{return String(b)}catch(f){}return null}(a)
return A.a9(a,new A.W(!1,null,null,typeof s=="string"?s.replace(/^RangeError:\s*/,""):s))}if(typeof InternalError=="function"&&a instanceof InternalError)if(typeof s=="string"&&s==="too much recursion")return new A.b9()
return a},
aE(a){var s
if(a instanceof A.aP)return a.b
if(a==null)return new A.bm(a)
s=a.$cachedTrace
if(s!=null)return s
s=new A.bm(a)
if(typeof a==="object")a.$cachedTrace=s
return s},
dT(a){if(a==null)return J.V(a)
if(typeof a=="object")return A.b5(a)
return J.V(a)},
hY(a){if(typeof a=="number")return B.K.gp(a)
if(a instanceof A.ci)return A.b5(a)
if(a instanceof A.a5)return a.gp(a)
return A.dT(a)},
i1(a,b){var s,r,q,p=a.length
for(s=0;s<p;s=q){r=s+1
q=r+1
b.I(0,a[s],a[r])}return b},
hv(a,b,c,d,e,f){t.Z.a(a)
switch(A.aj(b)){case 0:return a.$0()
case 1:return a.$1(c)
case 2:return a.$2(c,d)
case 3:return a.$3(c,d,e)
case 4:return a.$4(c,d,e,f)}throw A.f(new A.cN("Unsupported number of arguments for wrapped closure"))},
d7(a,b){var s=a.$identity
if(!!s)return s
s=A.hZ(a,b)
a.$identity=s
return s},
hZ(a,b){var s
switch(b){case 0:s=a.$0
break
case 1:s=a.$1
break
case 2:s=a.$2
break
case 3:s=a.$3
break
case 4:s=a.$4
break
default:s=null}if(s!=null)return s.bind(a)
return function(c,d,e){return function(f,g,h,i){return e(c,d,f,g,h,i)}}(a,b,A.hv)},
fg(a2){var s,r,q,p,o,n,m,l,k,j,i=a2.co,h=a2.iS,g=a2.iI,f=a2.nDA,e=a2.aI,d=a2.fs,c=a2.cs,b=d[0],a=c[0],a0=i[b],a1=a2.fT
a1.toString
s=h?Object.create(new A.c1().constructor.prototype):Object.create(new A.aq(null,null).constructor.prototype)
s.$initialize=s.constructor
r=h?function static_tear_off(){this.$initialize()}:function tear_off(a3,a4){this.$initialize(a3,a4)}
s.constructor=r
r.prototype=s
s.$_name=b
s.$_target=a0
q=!h
if(q)p=A.e2(b,a0,g,f)
else{s.$static_name=b
p=a0}s.$S=A.fc(a1,h,g)
s[a]=p
for(o=p,n=1;n<d.length;++n){m=d[n]
if(typeof m=="string"){l=i[m]
k=m
m=l}else k=""
j=c[n]
if(j!=null){if(q)m=A.e2(k,m,g,f)
s[j]=m}if(n===e)o=m}s.$C=o
s.$R=a2.rC
s.$D=a2.dV
return r},
fc(a,b,c){if(typeof a=="number")return a
if(typeof a=="string"){if(b)throw A.f("Cannot compute signature for static tearoff.")
return function(d,e){return function(){return e(this,d)}}(a,A.fa)}throw A.f("Error in functionType of tearoff")},
fd(a,b,c,d){var s=A.e1
switch(b?-1:a){case 0:return function(e,f){return function(){return f(this)[e]()}}(c,s)
case 1:return function(e,f){return function(g){return f(this)[e](g)}}(c,s)
case 2:return function(e,f){return function(g,h){return f(this)[e](g,h)}}(c,s)
case 3:return function(e,f){return function(g,h,i){return f(this)[e](g,h,i)}}(c,s)
case 4:return function(e,f){return function(g,h,i,j){return f(this)[e](g,h,i,j)}}(c,s)
case 5:return function(e,f){return function(g,h,i,j,k){return f(this)[e](g,h,i,j,k)}}(c,s)
default:return function(e,f){return function(){return e.apply(f(this),arguments)}}(d,s)}},
e2(a,b,c,d){if(c)return A.ff(a,b,d)
return A.fd(b.length,d,a,b)},
fe(a,b,c,d){var s=A.e1,r=A.fb
switch(b?-1:a){case 0:throw A.f(new A.c0("Intercepted function with no arguments."))
case 1:return function(e,f,g){return function(){return f(this)[e](g(this))}}(c,r,s)
case 2:return function(e,f,g){return function(h){return f(this)[e](g(this),h)}}(c,r,s)
case 3:return function(e,f,g){return function(h,i){return f(this)[e](g(this),h,i)}}(c,r,s)
case 4:return function(e,f,g){return function(h,i,j){return f(this)[e](g(this),h,i,j)}}(c,r,s)
case 5:return function(e,f,g){return function(h,i,j,k){return f(this)[e](g(this),h,i,j,k)}}(c,r,s)
case 6:return function(e,f,g){return function(h,i,j,k,l){return f(this)[e](g(this),h,i,j,k,l)}}(c,r,s)
default:return function(e,f,g){return function(){var q=[g(this)]
Array.prototype.push.apply(q,arguments)
return e.apply(f(this),q)}}(d,r,s)}},
ff(a,b,c){var s,r
if($.e_==null)$.e_=A.dZ("interceptor")
if($.e0==null)$.e0=A.dZ("receiver")
s=b.length
r=A.fe(s,c,a,b)
return r},
dM(a){return A.fg(a)},
fa(a,b){return A.br(v.typeUniverse,A.aF(a.a),b)},
e1(a){return a.a},
fb(a){return a.b},
dZ(a){var s,r,q,p=new A.aq("receiver","interceptor"),o=Object.getOwnPropertyNames(p)
o.$flags=1
s=o
for(o=s.length,r=0;r<o;++r){q=s[r]
if(p[q]===a)return q}throw A.f(A.bB("Field name "+a+" not found.",null))},
da(a){return v.getIsolateTag(a)},
ib(a){var s,r,q,p,o,n=A.z($.eM.$1(a)),m=$.d9[n]
if(m!=null){Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}s=$.de[n]
if(s!=null)return s
r=v.interceptorsByTag[n]
if(r==null){q=A.ey($.eI.$2(a,n))
if(q!=null){m=$.d9[q]
if(m!=null){Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}s=$.de[q]
if(s!=null)return s
r=v.interceptorsByTag[q]
n=q}}if(r==null)return null
s=r.prototype
p=n[0]
if(p==="!"){m=A.dm(s)
$.d9[n]=m
Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}if(p==="~"){$.de[n]=s
return s}if(p==="-"){o=A.dm(s)
Object.defineProperty(Object.getPrototypeOf(a),v.dispatchPropertyName,{value:o,enumerable:false,writable:true,configurable:true})
return o.i}if(p==="+")return A.eO(a,s)
if(p==="*")throw A.f(A.eh(n))
if(v.leafTags[n]===true){o=A.dm(s)
Object.defineProperty(Object.getPrototypeOf(a),v.dispatchPropertyName,{value:o,enumerable:false,writable:true,configurable:true})
return o.i}else return A.eO(a,s)},
eO(a,b){var s=Object.getPrototypeOf(a)
Object.defineProperty(s,v.dispatchPropertyName,{value:J.dS(b,s,null,null),enumerable:false,writable:true,configurable:true})
return b},
dm(a){return J.dS(a,!1,null,!!a.$iH)},
id(a,b,c){var s=b.prototype
if(v.leafTags[a]===true)return A.dm(s)
else return J.dS(s,c,null,null)},
i6(){if(!0===$.dQ)return
$.dQ=!0
A.i7()},
i7(){var s,r,q,p,o,n,m,l
$.d9=Object.create(null)
$.de=Object.create(null)
A.i5()
s=v.interceptorsByTag
r=Object.getOwnPropertyNames(s)
if(typeof window!="undefined"){window
q=function(){}
for(p=0;p<r.length;++p){o=r[p]
n=$.eP.$1(o)
if(n!=null){m=A.id(o,s[o],n)
if(m!=null){Object.defineProperty(n,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
q.prototype=n}}}}for(p=0;p<r.length;++p){o=r[p]
if(/^[A-Za-z_]/.test(o)){l=s[o]
s["!"+o]=l
s["~"+o]=l
s["-"+o]=l
s["+"+o]=l
s["*"+o]=l}}},
i5(){var s,r,q,p,o,n,m=B.C()
m=A.aD(B.D,A.aD(B.E,A.aD(B.v,A.aD(B.v,A.aD(B.F,A.aD(B.G,A.aD(B.H(B.w),m)))))))
if(typeof dartNativeDispatchHooksTransformer!="undefined"){s=dartNativeDispatchHooksTransformer
if(typeof s=="function")s=[s]
if(Array.isArray(s))for(r=0;r<s.length;++r){q=s[r]
if(typeof q=="function")m=q(m)||m}}p=m.getTag
o=m.getUnknownTag
n=m.prototypeForTag
$.eM=new A.db(p)
$.eI=new A.dc(o)
$.eP=new A.dd(n)},
aD(a,b){return a(b)||b},
i_(a,b){var s=b.length,r=v.rttc[""+s+";"+a]
if(r==null)return null
if(s===0)return r
if(s===r.length)return r.apply(null,b)
return r(b)},
e6(a,b,c,d,e,f){var s=b?"m":"",r=c?"":"i",q=d?"u":"",p=e?"s":"",o=function(g,h){try{return new RegExp(g,h)}catch(n){return n}}(a,s+r+q+p+f)
if(o instanceof RegExp)return o
throw A.f(new A.cm("Illegal RegExp pattern ("+String(o)+")",a))},
ie(a,b,c){var s=a.indexOf(b,c)
return s>=0},
eL(a){if(a.indexOf("$",0)>=0)return a.replace(/\$/g,"$$$$")
return a},
ig(a,b,c,d){var s=b.am(a,d)
if(s==null)return a
return A.ii(a,s.b.index,s.gO(),c)},
eQ(a){if(/[[\]{}()*+?.\\^$|]/.test(a))return a.replace(/[[\]{}()*+?.\\^$|]/g,"\\$&")
return a},
dU(a,b,c){var s,r=b.gaq()
r.lastIndex=0
s=a.replace(r,A.eL(c))
return s},
ih(a,b,c,d){return d===0?a.replace(b.b,A.eL(c)):A.ig(a,b,c,d)},
ii(a,b,c,d){return a.substring(0,b)+d+a.substring(c)},
b:function b(a,b){this.a=a
this.b=b},
aL:function aL(){},
ac:function ac(a,b,c){this.a=a
this.b=b
this.$ti=c},
bd:function bd(a,b){this.a=a
this.$ti=b},
ag:function ag(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
Y:function Y(a,b){this.a=a
this.$ti=b},
aM:function aM(){},
aN:function aN(a,b,c){this.a=a
this.b=b
this.$ti=c},
b8:function b8(){},
cE:function cE(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
b4:function b4(){},
bL:function bL(a,b,c){this.a=a
this.b=b
this.c=c},
c6:function c6(a){this.a=a},
cv:function cv(a){this.a=a},
aP:function aP(a,b){this.a=a
this.b=b},
bm:function bm(a){this.a=a
this.b=null},
a1:function a1(){},
bE:function bE(){},
bF:function bF(){},
c4:function c4(){},
c1:function c1(){},
aq:function aq(a,b){this.a=a
this.b=b},
c0:function c0(a){this.a=a},
aV:function aV(){},
ct:function ct(a,b){this.a=a
this.b=b
this.c=null},
aX:function aX(a,b){this.a=a
this.$ti=b},
aW:function aW(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=null
_.$ti=d},
aU:function aU(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
db:function db(a){this.a=a},
dc:function dc(a){this.a=a},
dd:function dd(a){this.a=a},
a5:function a5(){},
az:function az(){},
aT:function aT(a,b){var _=this
_.a=a
_.b=b
_.e=_.d=_.c=null},
bg:function bg(a){this.b=a},
c7:function c7(a,b,c){this.a=a
this.b=b
this.c=c},
c8:function c8(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=null},
c3:function c3(a,b){this.a=a
this.c=b},
cf:function cf(a,b,c){this.a=a
this.b=b
this.c=c},
cg:function cg(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=null},
ak(a,b,c){if(a>>>0!==a||a>=c)throw A.f(A.d8(b,a))},
au:function au(){},
b2:function b2(){},
bP:function bP(){},
av:function av(){},
b0:function b0(){},
b1:function b1(){},
bQ:function bQ(){},
bR:function bR(){},
bS:function bS(){},
bT:function bT(){},
bU:function bU(){},
bV:function bV(){},
bW:function bW(){},
b3:function b3(){},
bX:function bX(){},
bh:function bh(){},
bi:function bi(){},
bj:function bj(){},
bk:function bk(){},
dz(a,b){var s=b.c
return s==null?b.c=A.bp(a,"G",[b.x]):s},
eb(a){var s=a.w
if(s===6||s===7)return A.eb(a.x)
return s===11||s===12},
fB(a){return a.as},
a8(a){return A.d1(v.typeUniverse,a,!1)},
al(a1,a2,a3,a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0=a2.w
switch(a0){case 5:case 1:case 2:case 3:case 4:return a2
case 6:s=a2.x
r=A.al(a1,s,a3,a4)
if(r===s)return a2
return A.eq(a1,r,!0)
case 7:s=a2.x
r=A.al(a1,s,a3,a4)
if(r===s)return a2
return A.ep(a1,r,!0)
case 8:q=a2.y
p=A.aC(a1,q,a3,a4)
if(p===q)return a2
return A.bp(a1,a2.x,p)
case 9:o=a2.x
n=A.al(a1,o,a3,a4)
m=a2.y
l=A.aC(a1,m,a3,a4)
if(n===o&&l===m)return a2
return A.dD(a1,n,l)
case 10:k=a2.x
j=a2.y
i=A.aC(a1,j,a3,a4)
if(i===j)return a2
return A.er(a1,k,i)
case 11:h=a2.x
g=A.al(a1,h,a3,a4)
f=a2.y
e=A.hQ(a1,f,a3,a4)
if(g===h&&e===f)return a2
return A.eo(a1,g,e)
case 12:d=a2.y
a4+=d.length
c=A.aC(a1,d,a3,a4)
o=a2.x
n=A.al(a1,o,a3,a4)
if(c===d&&n===o)return a2
return A.dE(a1,n,c,!0)
case 13:b=a2.x
if(b<a4)return a2
a=a3[b-a4]
if(a==null)return a2
return a
default:throw A.f(A.bD("Attempted to substitute unexpected RTI kind "+a0))}},
aC(a,b,c,d){var s,r,q,p,o=b.length,n=A.d2(o)
for(s=!1,r=0;r<o;++r){q=b[r]
p=A.al(a,q,c,d)
if(p!==q)s=!0
n[r]=p}return s?n:b},
hR(a,b,c,d){var s,r,q,p,o,n,m=b.length,l=A.d2(m)
for(s=!1,r=0;r<m;r+=3){q=b[r]
p=b[r+1]
o=b[r+2]
n=A.al(a,o,c,d)
if(n!==o)s=!0
l.splice(r,3,q,p,n)}return s?l:b},
hQ(a,b,c,d){var s,r=b.a,q=A.aC(a,r,c,d),p=b.b,o=A.aC(a,p,c,d),n=b.c,m=A.hR(a,n,c,d)
if(q===r&&o===p&&m===n)return b
s=new A.cc()
s.a=q
s.b=o
s.c=m
return s},
u(a,b){a[v.arrayRti]=b
return a},
eK(a){var s=a.$S
if(s!=null){if(typeof s=="number")return A.i4(s)
return a.$S()}return null},
i8(a,b){var s
if(A.eb(b))if(a instanceof A.a1){s=A.eK(a)
if(s!=null)return s}return A.aF(a)},
aF(a){if(a instanceof A.h)return A.J(a)
if(Array.isArray(a))return A.I(a)
return A.dH(J.an(a))},
I(a){var s=a[v.arrayRti],r=t.b
if(s==null)return r
if(s.constructor!==r.constructor)return r
return s},
J(a){var s=a.$ti
return s!=null?s:A.dH(a)},
dH(a){var s=a.constructor,r=s.$ccache
if(r!=null)return r
return A.hu(a,s)},
hu(a,b){var s=a instanceof A.a1?Object.getPrototypeOf(Object.getPrototypeOf(a)).constructor:b,r=A.h9(v.typeUniverse,s.name)
b.$ccache=r
return r},
i4(a){var s,r=v.types,q=r[a]
if(typeof q=="string"){s=A.d1(v.typeUniverse,q,!1)
r[a]=s
return s}return q},
i3(a){return A.am(A.J(a))},
dK(a){var s
if(a instanceof A.a5)return A.i0(a.$r,a.an())
s=a instanceof A.a1?A.eK(a):null
if(s!=null)return s
if(t.R.b(a))return J.f9(a).a
if(Array.isArray(a))return A.I(a)
return A.aF(a)},
am(a){var s=a.r
return s==null?a.r=new A.ci(a):s},
i0(a,b){var s,r,q=b,p=q.length
if(p===0)return t.d
if(0>=p)return A.m(q,0)
s=A.br(v.typeUniverse,A.dK(q[0]),"@<0>")
for(r=1;r<p;++r){if(!(r<q.length))return A.m(q,r)
s=A.et(v.typeUniverse,s,A.dK(q[r]))}return A.br(v.typeUniverse,s,a)},
S(a){return A.am(A.d1(v.typeUniverse,a,!1))},
ht(a){var s=this
s.b=A.hO(s)
return s.b(a)},
hO(a){var s,r,q,p,o
if(a===t.K)return A.hB
if(A.ao(a))return A.hF
s=a.w
if(s===6)return A.hr
if(s===1)return A.eF
if(s===7)return A.hw
r=A.hN(a)
if(r!=null)return r
if(s===8){q=a.x
if(a.y.every(A.ao)){a.f="$i"+q
if(q==="i")return A.hz
if(a===t.m)return A.hy
return A.hE}}else if(s===10){p=A.i_(a.x,a.y)
o=p==null?A.eF:p
return o==null?A.aA(o):o}return A.hp},
hN(a){if(a.w===8){if(a===t.S)return A.eD
if(a===t.i||a===t.H)return A.hA
if(a===t.N)return A.hD
if(a===t.y)return A.dI}return null},
hs(a){var s=this,r=A.ho
if(A.ao(s))r=A.hi
else if(s===t.K)r=A.aA
else if(A.aG(s)){r=A.hq
if(s===t.a3)r=A.hf
else if(s===t.Y)r=A.ey
else if(s===t.u)r=A.hc
else if(s===t.ae)r=A.ex
else if(s===t.I)r=A.he
else if(s===t.J)r=A.hg}else if(s===t.S)r=A.aj
else if(s===t.N)r=A.z
else if(s===t.y)r=A.hb
else if(s===t.H)r=A.hh
else if(s===t.i)r=A.hd
else if(s===t.m)r=A.ew
s.a=r
return s.a(a)},
hp(a){var s=this
if(a==null)return A.aG(s)
return A.ia(v.typeUniverse,A.i8(a,s),s)},
hr(a){if(a==null)return!0
return this.x.b(a)},
hE(a){var s,r=this
if(a==null)return A.aG(r)
s=r.f
if(a instanceof A.h)return!!a[s]
return!!J.an(a)[s]},
hz(a){var s,r=this
if(a==null)return A.aG(r)
if(typeof a!="object")return!1
if(Array.isArray(a))return!0
s=r.f
if(a instanceof A.h)return!!a[s]
return!!J.an(a)[s]},
hy(a){var s=this
if(a==null)return!1
if(typeof a=="object"){if(a instanceof A.h)return!!a[s.f]
return!0}if(typeof a=="function")return!0
return!1},
eE(a){if(typeof a=="object"){if(a instanceof A.h)return t.m.b(a)
return!0}if(typeof a=="function")return!0
return!1},
ho(a){var s=this
if(a==null){if(A.aG(s))return a}else if(s.b(a))return a
throw A.A(A.ez(a,s),new Error())},
hq(a){var s=this
if(a==null||s.b(a))return a
throw A.A(A.ez(a,s),new Error())},
ez(a,b){return new A.bn("TypeError: "+A.ej(a,A.K(b,null)))},
ej(a,b){return A.ck(a)+": type '"+A.K(A.dK(a),null)+"' is not a subtype of type '"+b+"'"},
O(a,b){return new A.bn("TypeError: "+A.ej(a,b))},
hw(a){var s=this
return s.x.b(a)||A.dz(v.typeUniverse,s).b(a)},
hB(a){return a!=null},
aA(a){if(a!=null)return a
throw A.A(A.O(a,"Object"),new Error())},
hF(a){return!0},
hi(a){return a},
eF(a){return!1},
dI(a){return!0===a||!1===a},
hb(a){if(!0===a)return!0
if(!1===a)return!1
throw A.A(A.O(a,"bool"),new Error())},
hc(a){if(!0===a)return!0
if(!1===a)return!1
if(a==null)return a
throw A.A(A.O(a,"bool?"),new Error())},
hd(a){if(typeof a=="number")return a
throw A.A(A.O(a,"double"),new Error())},
he(a){if(typeof a=="number")return a
if(a==null)return a
throw A.A(A.O(a,"double?"),new Error())},
eD(a){return typeof a=="number"&&Math.floor(a)===a},
aj(a){if(typeof a=="number"&&Math.floor(a)===a)return a
throw A.A(A.O(a,"int"),new Error())},
hf(a){if(typeof a=="number"&&Math.floor(a)===a)return a
if(a==null)return a
throw A.A(A.O(a,"int?"),new Error())},
hA(a){return typeof a=="number"},
hh(a){if(typeof a=="number")return a
throw A.A(A.O(a,"num"),new Error())},
ex(a){if(typeof a=="number")return a
if(a==null)return a
throw A.A(A.O(a,"num?"),new Error())},
hD(a){return typeof a=="string"},
z(a){if(typeof a=="string")return a
throw A.A(A.O(a,"String"),new Error())},
ey(a){if(typeof a=="string")return a
if(a==null)return a
throw A.A(A.O(a,"String?"),new Error())},
ew(a){if(A.eE(a))return a
throw A.A(A.O(a,"JSObject"),new Error())},
hg(a){if(a==null)return a
if(A.eE(a))return a
throw A.A(A.O(a,"JSObject?"),new Error())},
eG(a,b){var s,r,q
for(s="",r="",q=0;q<a.length;++q,r=", ")s+=r+A.K(a[q],b)
return s},
hI(a,b){var s,r,q,p,o,n,m=a.x,l=a.y
if(""===m)return"("+A.eG(l,b)+")"
s=l.length
r=m.split(",")
q=r.length-s
for(p="(",o="",n=0;n<s;++n,o=", "){p+=o
if(q===0)p+="{"
p+=A.K(l[n],b)
if(q>=0)p+=" "+r[q];++q}return p+"})"},
eA(a3,a4,a5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=", ",a2=null
if(a5!=null){s=a5.length
if(a4==null)a4=A.u([],t.s)
else a2=a4.length
r=a4.length
for(q=s;q>0;--q)B.a.n(a4,"T"+(r+q))
for(p=t.X,o="<",n="",q=0;q<s;++q,n=a1){m=a4.length
l=m-1-q
if(!(l>=0))return A.m(a4,l)
o=o+n+a4[l]
k=a5[q]
j=k.w
if(!(j===2||j===3||j===4||j===5||k===p))o+=" extends "+A.K(k,a4)}o+=">"}else o=""
p=a3.x
i=a3.y
h=i.a
g=h.length
f=i.b
e=f.length
d=i.c
c=d.length
b=A.K(p,a4)
for(a="",a0="",q=0;q<g;++q,a0=a1)a+=a0+A.K(h[q],a4)
if(e>0){a+=a0+"["
for(a0="",q=0;q<e;++q,a0=a1)a+=a0+A.K(f[q],a4)
a+="]"}if(c>0){a+=a0+"{"
for(a0="",q=0;q<c;q+=3,a0=a1){a+=a0
if(d[q+1])a+="required "
a+=A.K(d[q+2],a4)+" "+d[q]}a+="}"}if(a2!=null){a4.toString
a4.length=a2}return o+"("+a+") => "+b},
K(a,b){var s,r,q,p,o,n,m,l=a.w
if(l===5)return"erased"
if(l===2)return"dynamic"
if(l===3)return"void"
if(l===1)return"Never"
if(l===4)return"any"
if(l===6){s=a.x
r=A.K(s,b)
q=s.w
return(q===11||q===12?"("+r+")":r)+"?"}if(l===7)return"FutureOr<"+A.K(a.x,b)+">"
if(l===8){p=A.hS(a.x)
o=a.y
return o.length>0?p+("<"+A.eG(o,b)+">"):p}if(l===10)return A.hI(a,b)
if(l===11)return A.eA(a,b,null)
if(l===12)return A.eA(a.x,b,a.y)
if(l===13){n=a.x
m=b.length
n=m-1-n
if(!(n>=0&&n<m))return A.m(b,n)
return b[n]}return"?"},
hS(a){var s=A.eR(a)
if(s!=null)return s
return"minified:"+a},
ha(a,b){var s=a.tR[b]
while(typeof s=="string")s=a.tR[s]
return s},
h9(a,b){var s,r,q,p,o,n=a.eT,m=n[b]
if(m==null)return A.d1(a,b,!1)
else if(typeof m=="number"){s=m
r=A.bq(a,5,"#")
q=A.d2(s)
for(p=0;p<s;++p)q[p]=r
o=A.bp(a,b,q)
n[b]=o
return o}else return m},
h8(a,b){return A.eu(a.tR,b)},
h7(a,b){return A.eu(a.eT,b)},
d1(a,b,c){var s,r=a.eC,q=r.get(b)
if(q!=null)return q
s=A.es(a,null,b,!1)
r.set(b,s)
return s},
br(a,b,c){var s,r,q=b.z
if(q==null)q=b.z=new Map()
s=q.get(c)
if(s!=null)return s
r=A.es(a,b,c,!0)
q.set(c,r)
return r},
et(a,b,c){var s,r,q,p=b.Q
if(p==null)p=b.Q=new Map()
s=c.as
r=p.get(s)
if(r!=null)return r
q=A.dD(a,b,c.w===9?c.y:[c])
p.set(s,q)
return q},
es(a,b,c,d){return A.h_(A.fU(a,b,c,d))},
a7(a,b){b.a=A.hs
b.b=A.ht
return b},
bq(a,b,c){var s,r,q=a.eC.get(c)
if(q!=null)return q
s=new A.Q(null,null)
s.w=b
s.as=c
r=A.a7(a,s)
a.eC.set(c,r)
return r},
eq(a,b,c){var s,r=b.as+"?",q=a.eC.get(r)
if(q!=null)return q
s=A.h5(a,b,r,c)
a.eC.set(r,s)
return s},
h5(a,b,c,d){var s,r,q
if(d){s=b.w
r=!0
if(!A.ao(b))if(!(b===t.P||b===t.T))if(s!==6)r=s===7&&A.aG(b.x)
if(r)return b
else if(s===1)return t.P}q=new A.Q(null,null)
q.w=6
q.x=b
q.as=c
return A.a7(a,q)},
ep(a,b,c){var s,r=b.as+"/",q=a.eC.get(r)
if(q!=null)return q
s=A.h3(a,b,r,c)
a.eC.set(r,s)
return s},
h3(a,b,c,d){var s,r
if(d){s=b.w
if(A.ao(b)||b===t.K)return b
else if(s===1)return A.bp(a,"G",[b])
else if(b===t.P||b===t.T)return t.W}r=new A.Q(null,null)
r.w=7
r.x=b
r.as=c
return A.a7(a,r)},
h6(a,b){var s,r,q=""+b+"^",p=a.eC.get(q)
if(p!=null)return p
s=new A.Q(null,null)
s.w=13
s.x=b
s.as=q
r=A.a7(a,s)
a.eC.set(q,r)
return r},
bo(a){var s,r,q,p=a.length
for(s="",r="",q=0;q<p;++q,r=",")s+=r+a[q].as
return s},
h2(a){var s,r,q,p,o,n=a.length
for(s="",r="",q=0;q<n;q+=3,r=","){p=a[q]
o=a[q+1]?"!":":"
s+=r+p+o+a[q+2].as}return s},
bp(a,b,c){var s,r,q,p=b
if(c.length>0)p+="<"+A.bo(c)+">"
s=a.eC.get(p)
if(s!=null)return s
r=new A.Q(null,null)
r.w=8
r.x=b
r.y=c
if(c.length>0)r.c=c[0]
r.as=p
q=A.a7(a,r)
a.eC.set(p,q)
return q},
dD(a,b,c){var s,r,q,p,o,n
if(b.w===9){s=b.x
r=b.y.concat(c)}else{r=c
s=b}q=s.as+(";<"+A.bo(r)+">")
p=a.eC.get(q)
if(p!=null)return p
o=new A.Q(null,null)
o.w=9
o.x=s
o.y=r
o.as=q
n=A.a7(a,o)
a.eC.set(q,n)
return n},
er(a,b,c){var s,r,q="+"+(b+"("+A.bo(c)+")"),p=a.eC.get(q)
if(p!=null)return p
s=new A.Q(null,null)
s.w=10
s.x=b
s.y=c
s.as=q
r=A.a7(a,s)
a.eC.set(q,r)
return r},
eo(a,b,c){var s,r,q,p,o,n=b.as,m=c.a,l=m.length,k=c.b,j=k.length,i=c.c,h=i.length,g="("+A.bo(m)
if(j>0){s=l>0?",":""
g+=s+"["+A.bo(k)+"]"}if(h>0){s=l>0?",":""
g+=s+"{"+A.h2(i)+"}"}r=n+(g+")")
q=a.eC.get(r)
if(q!=null)return q
p=new A.Q(null,null)
p.w=11
p.x=b
p.y=c
p.as=r
o=A.a7(a,p)
a.eC.set(r,o)
return o},
dE(a,b,c,d){var s,r=b.as+("<"+A.bo(c)+">"),q=a.eC.get(r)
if(q!=null)return q
s=A.h4(a,b,c,r,d)
a.eC.set(r,s)
return s},
h4(a,b,c,d,e){var s,r,q,p,o,n,m,l
if(e){s=c.length
r=A.d2(s)
for(q=0,p=0;p<s;++p){o=c[p]
if(o.w===1){r[p]=o;++q}}if(q>0){n=A.al(a,b,r,0)
m=A.aC(a,c,r,0)
return A.dE(a,n,m,c!==m)}}l=new A.Q(null,null)
l.w=12
l.x=b
l.y=c
l.as=d
return A.a7(a,l)},
fU(a,b,c,d){return{u:a,e:b,r:c,s:[],p:0,n:d}},
h_(a){var s,r,q,p,o,n,m,l=a.r,k=a.s
for(s=l.length,r=0;r<s;){q=l.charCodeAt(r)
if(q>=48&&q<=57)r=A.fW(r+1,q,l,k)
else if((((q|32)>>>0)-97&65535)<26||q===95||q===36||q===124)r=A.el(a,r,l,k,!1)
else if(q===46)r=A.el(a,r,l,k,!0)
else{++r
switch(q){case 44:break
case 58:k.push(!1)
break
case 33:k.push(!0)
break
case 59:k.push(A.ah(a.u,a.e,k.pop()))
break
case 94:k.push(A.h6(a.u,k.pop()))
break
case 35:k.push(A.bq(a.u,5,"#"))
break
case 64:k.push(A.bq(a.u,2,"@"))
break
case 126:k.push(A.bq(a.u,3,"~"))
break
case 60:k.push(a.p)
a.p=k.length
break
case 62:A.fY(a,k)
break
case 38:A.fX(a,k)
break
case 63:p=a.u
k.push(A.eq(p,A.ah(p,a.e,k.pop()),a.n))
break
case 47:p=a.u
k.push(A.ep(p,A.ah(p,a.e,k.pop()),a.n))
break
case 40:k.push(-3)
k.push(a.p)
a.p=k.length
break
case 41:A.fV(a,k)
break
case 91:k.push(a.p)
a.p=k.length
break
case 93:o=k.splice(a.p)
A.em(a.u,a.e,o)
a.p=k.pop()
k.push(o)
k.push(-1)
break
case 123:k.push(a.p)
a.p=k.length
break
case 125:o=k.splice(a.p)
A.h0(a.u,a.e,o)
a.p=k.pop()
k.push(o)
k.push(-2)
break
case 43:n=l.indexOf("(",r)
k.push(l.substring(r,n))
k.push(-4)
k.push(a.p)
a.p=k.length
r=n+1
break
default:throw"Bad character "+q}}}m=k.pop()
return A.ah(a.u,a.e,m)},
fW(a,b,c,d){var s,r,q=b-48
for(s=c.length;a<s;++a){r=c.charCodeAt(a)
if(!(r>=48&&r<=57))break
q=q*10+(r-48)}d.push(q)
return a},
el(a,b,c,d,e){var s,r,q,p,o,n,m=b+1
for(s=c.length;m<s;++m){r=c.charCodeAt(m)
if(r===46){if(e)break
e=!0}else{if(!((((r|32)>>>0)-97&65535)<26||r===95||r===36||r===124))q=r>=48&&r<=57
else q=!0
if(!q)break}}p=c.substring(b,m)
if(e){s=a.u
o=a.e
if(o.w===9)o=o.x
n=A.ha(s,o.x)[p]
if(n==null)A.dV('No "'+p+'" in "'+A.fB(o)+'"')
d.push(A.br(s,o,n))}else d.push(p)
return m},
fY(a,b){var s,r=a.u,q=A.ek(a,b),p=b.pop()
if(typeof p=="string")b.push(A.bp(r,p,q))
else{s=A.ah(r,a.e,p)
switch(s.w){case 11:b.push(A.dE(r,s,q,a.n))
break
default:b.push(A.dD(r,s,q))
break}}},
fV(a,b){var s,r,q,p=a.u,o=b.pop(),n=null,m=null
if(typeof o=="number")switch(o){case-1:n=b.pop()
break
case-2:m=b.pop()
break
default:b.push(o)
break}else b.push(o)
s=A.ek(a,b)
o=b.pop()
switch(o){case-3:o=b.pop()
if(n==null)n=p.sEA
if(m==null)m=p.sEA
r=A.ah(p,a.e,o)
q=new A.cc()
q.a=s
q.b=n
q.c=m
b.push(A.eo(p,r,q))
return
case-4:b.push(A.er(p,b.pop(),s))
return
default:throw A.f(A.bD("Unexpected state under `()`: "+A.p(o)))}},
fX(a,b){var s=b.pop()
if(0===s){b.push(A.bq(a.u,1,"0&"))
return}if(1===s){b.push(A.bq(a.u,4,"1&"))
return}throw A.f(A.bD("Unexpected extended operation "+A.p(s)))},
ek(a,b){var s=b.splice(a.p)
A.em(a.u,a.e,s)
a.p=b.pop()
return s},
ah(a,b,c){if(typeof c=="string")return A.bp(a,c,a.sEA)
else if(typeof c=="number"){b.toString
return A.fZ(a,b,c)}else return c},
em(a,b,c){var s,r=c.length
for(s=0;s<r;++s)c[s]=A.ah(a,b,c[s])},
h0(a,b,c){var s,r=c.length
for(s=2;s<r;s+=3)c[s]=A.ah(a,b,c[s])},
fZ(a,b,c){var s,r,q=b.w
if(q===9){if(c===0)return b.x
s=b.y
r=s.length
if(c<=r)return s[c-1]
c-=r
b=b.x
q=b.w}else if(c===0)return b
if(q!==8)throw A.f(A.bD("Indexed base must be an interface type"))
s=b.y
if(c<=s.length)return s[c-1]
throw A.f(A.bD("Bad index "+c+" for "+b.i(0)))},
ia(a,b,c){var s,r=b.d
if(r==null)r=b.d=new Map()
s=r.get(c)
if(s==null){s=A.x(a,b,null,c,null)
r.set(c,s)}return s},
x(a,b,c,d,e){var s,r,q,p,o,n,m,l,k,j,i
if(b===d)return!0
if(A.ao(d))return!0
s=b.w
if(s===4)return!0
if(A.ao(b))return!1
if(b.w===1)return!0
r=s===13
if(r)if(A.x(a,c[b.x],c,d,e))return!0
q=d.w
p=t.P
if(b===p||b===t.T){if(q===7)return A.x(a,b,c,d.x,e)
return d===p||d===t.T||q===6}if(d===t.K){if(s===7)return A.x(a,b.x,c,d,e)
return s!==6}if(s===7){if(!A.x(a,b.x,c,d,e))return!1
return A.x(a,A.dz(a,b),c,d,e)}if(s===6)return A.x(a,p,c,d,e)&&A.x(a,b.x,c,d,e)
if(q===7){if(A.x(a,b,c,d.x,e))return!0
return A.x(a,b,c,A.dz(a,d),e)}if(q===6)return A.x(a,b,c,p,e)||A.x(a,b,c,d.x,e)
if(r)return!1
p=s!==11
if((!p||s===12)&&d===t.Z)return!0
o=s===10
if(o&&d===t.L)return!0
if(q===12){if(b===t.g)return!0
if(s!==12)return!1
n=b.y
m=d.y
l=n.length
if(l!==m.length)return!1
c=c==null?n:n.concat(c)
e=e==null?m:m.concat(e)
for(k=0;k<l;++k){j=n[k]
i=m[k]
if(!A.x(a,j,c,i,e)||!A.x(a,i,e,j,c))return!1}return A.eC(a,b.x,c,d.x,e)}if(q===11){if(b===t.g)return!0
if(p)return!1
return A.eC(a,b,c,d,e)}if(s===8){if(q!==8)return!1
return A.hx(a,b,c,d,e)}if(o&&q===10)return A.hC(a,b,c,d,e)
return!1},
eC(a3,a4,a5,a6,a7){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2
if(!A.x(a3,a4.x,a5,a6.x,a7))return!1
s=a4.y
r=a6.y
q=s.a
p=r.a
o=q.length
n=p.length
if(o>n)return!1
m=n-o
l=s.b
k=r.b
j=l.length
i=k.length
if(o+j<n+i)return!1
for(h=0;h<o;++h){g=q[h]
if(!A.x(a3,p[h],a7,g,a5))return!1}for(h=0;h<m;++h){g=l[h]
if(!A.x(a3,p[o+h],a7,g,a5))return!1}for(h=0;h<i;++h){g=l[m+h]
if(!A.x(a3,k[h],a7,g,a5))return!1}f=s.c
e=r.c
d=f.length
c=e.length
for(b=0,a=0;a<c;a+=3){a0=e[a]
for(;;){if(b>=d)return!1
a1=f[b]
b+=3
if(a0<a1)return!1
a2=f[b-2]
if(a1<a0){if(a2)return!1
continue}g=e[a+1]
if(a2&&!g)return!1
g=f[b-1]
if(!A.x(a3,e[a+2],a7,g,a5))return!1
break}}while(b<d){if(f[b+1])return!1
b+=3}return!0},
hx(a,b,c,d,e){var s,r,q,p,o,n=b.x,m=d.x
while(n!==m){s=a.tR[n]
if(s==null)return!1
if(typeof s=="string"){n=s
continue}r=s[m]
if(r==null)return!1
q=r.length
p=q>0?new Array(q):v.typeUniverse.sEA
for(o=0;o<q;++o)p[o]=A.br(a,b,r[o])
return A.ev(a,p,null,c,d.y,e)}return A.ev(a,b.y,null,c,d.y,e)},
ev(a,b,c,d,e,f){var s,r=b.length
for(s=0;s<r;++s)if(!A.x(a,b[s],d,e[s],f))return!1
return!0},
hC(a,b,c,d,e){var s,r=b.y,q=d.y,p=r.length
if(p!==q.length)return!1
if(b.x!==d.x)return!1
for(s=0;s<p;++s)if(!A.x(a,r[s],c,q[s],e))return!1
return!0},
aG(a){var s=a.w,r=!0
if(!(a===t.P||a===t.T))if(!A.ao(a))if(s!==6)r=s===7&&A.aG(a.x)
return r},
ao(a){var s=a.w
return s===2||s===3||s===4||s===5||a===t.X},
eu(a,b){var s,r,q=Object.keys(b),p=q.length
for(s=0;s<p;++s){r=q[s]
a[r]=b[r]}},
d2(a){return a>0?new Array(a):v.typeUniverse.sEA},
Q:function Q(a,b){var _=this
_.a=a
_.b=b
_.r=_.f=_.d=_.c=null
_.w=0
_.as=_.Q=_.z=_.y=_.x=null},
cc:function cc(){this.c=this.b=this.a=null},
ci:function ci(a){this.a=a},
cb:function cb(){},
bn:function bn(a){this.a=a},
fQ(){var s,r,q
if(self.scheduleImmediate!=null)return A.hU()
if(self.MutationObserver!=null&&self.document!=null){s={}
r=self.document.createElement("div")
q=self.document.createElement("span")
s.a=null
new self.MutationObserver(A.d7(new A.cJ(s),1)).observe(r,{childList:true})
return new A.cI(s,r,q)}else if(self.setImmediate!=null)return A.hV()
return A.hW()},
fR(a){self.scheduleImmediate(A.d7(new A.cK(t.M.a(a)),0))},
fS(a){self.setImmediate(A.d7(new A.cL(t.M.a(a)),0))},
fT(a){t.M.a(a)
A.h1(0,a)},
h1(a,b){var s=new A.d_()
s.aI(a,b)
return s},
by(a){return new A.c9(new A.C($.w,a.h("C<0>")),a.h("c9<0>"))},
bv(a,b){a.$2(0,null)
b.b=!0
return b.a},
dF(a,b){A.hj(a,b)},
bu(a,b){var s,r,q=b.$ti
q.h("1/?").a(a)
s=a==null?q.c.a(a):a
if(!b.b)b.a.aL(s)
else{r=b.a
if(q.h("G<1>").b(s))r.aj(s)
else r.al(s)}},
bt(a,b){var s=A.bA(a),r=A.aE(a),q=b.b,p=b.a
if(q)p.X(new A.P(s,r))
else p.ai(new A.P(s,r))},
hj(a,b){var s,r,q=new A.d3(b),p=new A.d4(b)
if(a instanceof A.C)a.az(q,p,t.z)
else{s=t.z
if(a instanceof A.C)a.ad(q,p,s)
else{r=new A.C($.w,t._)
r.a=8
r.c=a
r.az(q,p,s)}}},
bz(a){var s=function(b,c){return function(d,e){while(true){try{b(d,e)
break}catch(q){e=q
d=c}}}}(a,1),r=$.w
return r.au(r,t.aS.a(new A.d6(s)),t.o,t.S,t.z)},
en(a,b,c){return 0},
dr(a){var s
if(t.Q.b(a)){s=a.gU()
if(s!=null)return s}return B.I},
dB(a,b,c){var s,r,q,p,o,n={},m=n.a=a
for(s=t._;r=m.a,(r&4)!==0;m=a){a=s.a(m.c)
n.a=a}if(m===b){s=A.fC()
b.ai(new A.P(new A.W(!0,m,null,"Cannot complete a future with itself"),s))
return}q=b.a&1
s=m.a=r|q
if((s&24)===0){p=t.F.a(b.c)
b.a=b.a&1|4
b.c=m
m.ar(p)
return}if(!c)if(b.c==null)m=(s&16)===0||q!==0
else m=!1
else m=!0
if(m){p=b.L()
b.J(n.a)
A.ay(b,p)
return}b.a^=2
o=b.b
o.G(o,new A.cR(n,b))},
ay(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e={},d=e.a=a
for(s=t.n,r=t.F;;){q={}
p=d.a
o=(p&16)===0
n=!o
if(b==null){if(n&&(p&1)===0){m=s.a(d.c)
d=d.b
d.ao(d,m.a,m.b)}return}q.a=b
l=b.a
for(d=b;l!=null;d=l,l=k){d.a=null
A.ay(e.a,d)
q.a=l
k=l.a}j=e.a.c
q.b=n
q.c=j
if(o){p=d.c
p=(p&1)!==0||(p&15)===8}else p=!0
if(p){i=d.b.b
h=$.w
if(h!==i)$.w=i
else h=null
d=d.c
if((d&15)===8)new A.cV(q,e,n).$0()
else if(o){if((d&1)!==0)new A.cU(q,j).$0()}else if((d&2)!==0)new A.cT(e,q).$0()
if(h!=null)$.w=h
d=q.c
if(d instanceof A.C){p=q.a.$ti
p=p.h("G<2>").b(d)||!p.y[1].b(d)}else p=!1
if(p){g=q.a.b
if((d.a&24)!==0){f=r.a(g.c)
g.c=null
b=g.M(f)
g.a=d.a&30|g.a&1
g.c=d.c
e.a=d
continue}else A.dB(d,g,!0)
return}}g=q.a.b
f=r.a(g.c)
g.c=null
b=g.M(f)
d=q.b
p=q.c
if(!d){g.$ti.c.a(p)
g.a=8
g.c=p}else{s.a(p)
g.a=g.a&1|16
g.c=p}e.a=g
d=g}},
hJ(a,b){var s=t.C
if(s.b(a))return b.au(b,s.a(a),t.z,t.K,t.l)
s=t.v
if(s.b(a))return b.av(b,s.a(a),t.z,t.K)
throw A.f(A.dY(a,"onError",u.c))},
hH(){var s,r
for(s=$.aB;s!=null;s=$.aB){$.bx=null
r=s.b
$.aB=r
if(r==null)$.bw=null
s.a.$0()}},
hP(){$.dJ=!0
try{A.hH()}finally{$.bx=null
$.dJ=!1
if($.aB!=null)$.dX().$1(A.eJ())}},
eH(a){var s=new A.ca(a),r=$.bw
if(r==null){$.aB=$.bw=s
if(!$.dJ)$.dX().$1(A.eJ())}else $.bw=r.b=s},
hM(a){var s,r,q,p=$.aB
if(p==null){A.eH(a)
$.bx=$.bw
return}s=new A.ca(a)
r=$.bx
if(r==null){s.b=p
$.aB=$.bx=s}else{q=r.b
s.b=q
$.bx=r.b=s
if(q==null)$.bw=s}},
it(a,b){A.dL(a,"stream",t.K)
return new A.ce(b.h("ce<0>"))},
hK(a,b){A.hM(new A.d5(a,b))},
hL(a,b){if(B.j!==a)b=a.b1(b,t.o)
A.eH(b)},
cJ:function cJ(a){this.a=a},
cI:function cI(a,b,c){this.a=a
this.b=b
this.c=c},
cK:function cK(a){this.a=a},
cL:function cL(a){this.a=a},
d_:function d_(){},
d0:function d0(a,b){this.a=a
this.b=b},
c9:function c9(a,b){this.a=a
this.b=!1
this.$ti=b},
d3:function d3(a){this.a=a},
d4:function d4(a){this.a=a},
d6:function d6(a){this.a=a},
ai:function ai(a,b){var _=this
_.a=a
_.e=_.d=_.c=_.b=null
_.$ti=b},
a6:function a6(a,b){this.a=a
this.$ti=b},
P:function P(a,b){this.a=a
this.b=b},
af:function af(a,b,c,d,e){var _=this
_.a=null
_.b=a
_.c=b
_.d=c
_.e=d
_.$ti=e},
C:function C(a,b){var _=this
_.a=0
_.b=a
_.c=null
_.$ti=b},
cO:function cO(a,b){this.a=a
this.b=b},
cS:function cS(a,b){this.a=a
this.b=b},
cR:function cR(a,b){this.a=a
this.b=b},
cQ:function cQ(a,b){this.a=a
this.b=b},
cP:function cP(a,b){this.a=a
this.b=b},
cV:function cV(a,b,c){this.a=a
this.b=b
this.c=c},
cW:function cW(a,b){this.a=a
this.b=b},
cX:function cX(a){this.a=a},
cU:function cU(a,b){this.a=a
this.b=b},
cT:function cT(a,b){this.a=a
this.b=b},
ca:function ca(a){this.a=a
this.b=null},
ce:function ce(a){this.$ti=a},
cG:function cG(){},
cH:function cH(a,b,c){this.a=a
this.b=b
this.c=c},
d5:function d5(a,b){this.a=a
this.b=b},
fu(a){return new A.be(a.h("be<0>"))},
dC(){var s=Object.create(null)
s["<non-identifier-key>"]=s
delete s["<non-identifier-key>"]
return s},
e4(a,b){var s=a.gq(a)
if(s.j())return s.gk()
return null},
dy(a){var s,r
if(A.dR(a))return"{...}"
s=new A.c2("")
try{r={}
B.a.n($.L,a)
s.a+="{"
r.a=!0
a.P(0,new A.cu(r,s))
s.a+="}"}finally{if(0>=$.L.length)return A.m($.L,-1)
$.L.pop()}r=s.a
return r.charCodeAt(0)==0?r:r},
be:function be(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
cd:function cd(a){this.a=a
this.b=null},
bf:function bf(a,b,c){var _=this
_.a=a
_.b=b
_.d=_.c=null
_.$ti=c},
l:function l(){},
aZ:function aZ(){},
cu:function cu(a,b){this.a=a
this.b=b},
a3:function a3(){},
bl:function bl(){},
fi(a,b){a=A.A(a,new Error())
if(a==null)a=A.aA(a)
a.stack=b.i(0)
throw a},
fv(a,b,c){var s,r,q=A.u([],c.h("r<0>"))
for(s=a.length,r=0;r<a.length;a.length===s||(0,A.cj)(a),++r)B.a.n(q,c.a(a[r]))
q.$flags=1
return q},
bO(a,b){var s,r
if(Array.isArray(a))return A.u(a.slice(0),b.h("r<0>"))
s=A.u([],b.h("r<0>"))
for(r=J.ab(a);r.j();)B.a.n(s,r.gk())
return s},
T(a,b,c){return new A.aT(a,A.e6(a,!1,b,c,!1,""))},
ee(a,b,c){var s=J.ab(b)
if(!s.j())return a
if(c.length===0){do a+=A.p(s.gk())
while(s.j())}else{a+=A.p(s.gk())
while(s.j())a=a+c+A.p(s.gk())}return a},
fC(){return A.aE(new Error())},
ck(a){if(typeof a=="number"||A.dI(a)||a==null)return J.aH(a)
if(typeof a=="string")return JSON.stringify(a)
return A.e9(a)},
fj(a,b){A.dL(a,"error",t.K)
A.dL(b,"stackTrace",t.l)
A.fi(a,b)},
bD(a){return new A.bC(a)},
bB(a,b){return new A.W(!1,null,b,a)},
dY(a,b,c){return new A.W(!0,a,b,c)},
c_(a,b,c,d,e){return new A.b6(b,c,!0,a,d,"Invalid value")},
fz(a,b,c){if(0>a||a>c)throw A.f(A.c_(a,0,c,"start",null))
if(b!=null){if(a>b||b>c)throw A.f(A.c_(b,a,c,"end",null))
return b}return c},
ea(a,b){if(a.be(0,0))throw A.f(A.c_(a,0,null,b,null))
return a},
fn(a,b,c,d){return new A.bH(b,!0,a,d,"Index out of range")},
ei(a){return new A.bb(a)},
eh(a){return new A.c5(a)},
fJ(a){return new A.ba(a)},
X(a){return new A.bG(a)},
fr(a,b,c){var s,r
if(A.dR(a)){if(b==="("&&c===")")return"(...)"
return b+"..."+c}s=A.u([],t.s)
B.a.n($.L,a)
try{A.hG(a,s)}finally{if(0>=$.L.length)return A.m($.L,-1)
$.L.pop()}r=A.ee(b,t.V.a(s),", ")+c
return r.charCodeAt(0)==0?r:r},
dv(a,b,c){var s,r
if(A.dR(a))return b+"..."+c
s=new A.c2(b)
B.a.n($.L,a)
try{r=s
r.a=A.ee(r.a,a,", ")}finally{if(0>=$.L.length)return A.m($.L,-1)
$.L.pop()}s.a+=c
r=s.a
return r.charCodeAt(0)==0?r:r},
hG(a,b){var s,r,q,p,o,n,m,l=a.gq(a),k=0,j=0
for(;;){if(!(k<80||j<3))break
if(!l.j())return
s=A.p(l.gk())
B.a.n(b,s)
k+=s.length+2;++j}if(!l.j()){if(j<=5)return
if(0>=b.length)return A.m(b,-1)
r=b.pop()
if(0>=b.length)return A.m(b,-1)
q=b.pop()}else{p=l.gk();++j
if(!l.j()){if(j<=4){B.a.n(b,A.p(p))
return}r=A.p(p)
if(0>=b.length)return A.m(b,-1)
q=b.pop()
k+=r.length+2}else{o=l.gk();++j
for(;l.j();p=o,o=n){n=l.gk();++j
if(j>100){for(;;){if(!(k>75&&j>3))break
if(0>=b.length)return A.m(b,-1)
k-=b.pop().length+2;--j}B.a.n(b,"...")
return}}q=A.p(p)
r=A.p(o)
k+=r.length+q.length+4}}if(j>b.length+2){k+=5
m="..."}else m=null
for(;;){if(!(k>80&&b.length>3))break
if(0>=b.length)return A.m(b,-1)
k-=b.pop().length+2
if(m==null){k+=5
m="..."}}if(m!=null)B.a.n(b,m)
B.a.n(b,q)
B.a.n(b,r)},
fw(a,b,c,d){var s
if(B.i===c){s=B.c.gp(a)
b=J.V(b)
return A.dA(A.a4(A.a4($.dp(),s),b))}if(B.i===d){s=B.c.gp(a)
b=J.V(b)
c=J.V(c)
return A.dA(A.a4(A.a4(A.a4($.dp(),s),b),c))}s=B.c.gp(a)
b=J.V(b)
c=J.V(c)
d=J.V(d)
d=A.dA(A.a4(A.a4(A.a4(A.a4($.dp(),s),b),c),d))
return d},
cM:function cM(){},
q:function q(){},
bC:function bC(a){this.a=a},
Z:function Z(){},
W:function W(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
b6:function b6(a,b,c,d,e,f){var _=this
_.e=a
_.f=b
_.a=c
_.b=d
_.c=e
_.d=f},
bH:function bH(a,b,c,d,e){var _=this
_.f=a
_.a=b
_.b=c
_.c=d
_.d=e},
bb:function bb(a){this.a=a},
c5:function c5(a){this.a=a},
ba:function ba(a){this.a=a},
bG:function bG(a){this.a=a},
b9:function b9(){},
cN:function cN(a){this.a=a},
cm:function cm(a,b){this.a=a
this.b=b},
d:function d(){},
b_:function b_(a,b,c){this.a=a
this.b=b
this.$ti=c},
B:function B(){},
h:function h(){},
ch:function ch(){},
c2:function c2(a){this.a=a},
hm(a,b){var s,r,q
if(t.q.b(a))return a
s=t.g.a(v.G.Error)
r=A.p(a)
r=A.hX(s,["Wrapped Dart error thrown from converted Future. See 'error'and 'stack' properties.\n"+r],t.m)
if(t.e.b(a))A.dV("Attempting to box non-Dart object.")
q={}
q[$.f3()]=a
r.error=q
r.stack=b.i(0)
return r},
dt(a,b){return A.ew(new v.G.Promise(A.dG(new A.cp(a))))},
cp:function cp(a){this.a=a},
cn:function cn(a){this.a=a},
co:function co(a){this.a=a},
cr(a){var s=t.U
s=A.bO(new A.R(A.u(A.eN(a).split(" "),t.s),t.G.a(new A.cs()),s),s.h("d.E"))
return new A.bM(s)},
e7(a,b){var s,r,q,p,o,n
if(a===b)return!0
s=b.length
r=s-1
q=B.b.F(b,0,r)
if(!B.b.E(a,q))return!1
if(!(r>=0))return A.m(b,r)
p=b[r]
s=t.s
r=A.u([],s)
for(o=0;o<4;++o)r.push(b+B.d7[o])
for(n=b+p,o=0;o<2;++o)r.push(n+B.bC[o])
if(p==="e")B.a.v(r,A.u([q+"ing",q+"ed"],s))
if(p==="y")B.a.v(r,A.u([q+"ies",q+"ied"],s))
return B.a.A(r,a)},
bM:function bM(a){this.a=a},
cs:function cs(){},
ef(a){var s,r,q,p,o,n,m,l=A.cr(a)
for(s=B.e8.gaC(),r=s.$ti,s=new A.ai(s.a(),r.h("ai<1>")),r=r.c,q=B.h,p=0;s.j();){o=s.b
if(o==null)o=r.a(o)
n=o.a
m=A.fL(l,o.b)
if(m>p){p=m
q=n}}return q},
fL(a,b){var s,r,q,p,o,n
for(s=b.a,r=A.I(s),q=r.h("D(1)").a(a.ga5(a)),s=B.a.gq(s),r=new A.a0(s,q,r.h("a0<1>")),p=0;r.j();)p+=B.b.A(s.gk()," ")?3:2
s=b.b
r=A.I(s)
p+=new A.R(s,r.h("D(1)").a(q),r.h("R<1>")).gm(0)
r=b.c
s=A.I(r)
o=s.h("R<1>")
n=A.bO(new A.R(r,s.h("D(1)").a(q),o),o.h("d.E"))
if(p===0&&!A.fK(a,n))return 0
return p+n.length},
fK(a,b){return B.a.a6(a.a,new A.cD(b))},
N:function N(a,b,c){this.a=a
this.b=b
this.c=c},
cD:function cD(a){this.a=a},
cC:function cC(a){this.a=a},
fD(a){var s,r,q,p,o,n,m=A.ef(a),l=A.fF(a,m),k=t.s,j=A.u([],k),i=A.e3(a)
if(i!=null)j.push(i.a)
B.a.v(j,l)
if(l.length===0){s=A.ds(a,m)
s=A.bO(s,s.$ti.h("d.E"))
B.a.v(j,s)}if(m!==B.h)j.push(B.A.l(0,m).a)
s=A.fu(t.N)
for(r=j.length,q=0;q<j.length;j.length===r||(0,A.cj)(j),++q){p=j[q]
o=A.u([p],k)
n=B.e7.l(0,p)
if(n!=null)B.a.v(o,n)
s.v(0,o)}s.v(0,B.X)
k=A.bO(s,s.$ti.c)
return k},
fE(a){var s,r,q,p,o,n=B.a.a8(B.d,a)
if(n>=0)return B.a.l(B.d,Math.min(n+1,3))
s=B.b.a8(a," and ")
if(s>0)return B.b.F(a,0,s)+"."
r=A.T("^Pick up (three|five) things\\b",!0,!1)
if(r.b.test(a))return B.b.R(a,r,"Pick up one thing")
q=A.T("^(?:Put|Remove) (one .+?) (?:in|from) ",!0,!1).b4(a)
if(q!=null){p=q.b
if(1>=p.length)return A.m(p,1)
return"Find "+A.p(p[1])+"."}if(B.b.E(a,"Write down"))return"Pick up a pen."
o=A.T("^(Open(?! the fridge)|Put on|Pick up|Take out|Set up|Lay out|Pack|Wash|Fill|Get out|Get(?= (?:the|one|a) ))\\b",!0,!1)
if(o.b.test(a))return B.b.R(a,o,"Find")
if(B.b.E(a,"Stand up")||B.b.E(a,"Sit"))return"Put your phone down for a moment."
if(B.b.A(a,"breath"))return"Take one deep breath."
return B.a.ga7(B.d)},
cy:function cy(){},
cz:function cz(a){this.a=a},
e3(a){var s=A.cr(a).a,r=s.length===0?null:B.e6.l(0,B.a.ga7(s))
return r==null?null:new A.v(r,20,"everyday_rule",0.8,!1)},
ds(a,b){return new A.a6(A.fk(a,b),t.E)},
fk(a,b){return function(){var s=a,r=b
var q=0,p=1,o=[],n,m,l,k,j,i
return function $async$ds(c,d,e){if(d===1){o.push(e)
q=p}for(;;)switch(q){case 0:k=A.cr(s)
j=r===B.h||r===B.f
i=A.bO(B.e1,t.h)
if(j)B.a.v(i,B.U)
n=i.length
m=0
case 2:if(!(m<i.length)){q=4
break}l=i[m]
q=J.f7(l.a,new A.cl(k))?5:6
break
case 5:q=7
return c.b=l.b,1
case 7:case 6:case 3:i.length===n||(0,A.cj)(i),++m
q=2
break
case 4:return 0
case 1:return c.c=o.at(-1),3}}}},
cl:function cl(a){this.a=a},
fG(a,b){var s=A.e4(A.ec(a,b),t.B)
if(s==null)return null
return new A.v(s.b,20,s.c,0.9,!1)},
fF(a,b){var s,r,q=A.u([],t.s)
for(s=A.ec(a,b),r=J.ab(s.a),s=new A.a0(r,s.b,s.$ti.h("a0<1>"));s.j();)q.push(r.gk().b)
return q},
ec(a,b){var s,r=A.cr(a),q=B.e9.l(0,b)
if(q==null)q=B.bG
s=A.I(q)
return new A.R(q,s.h("D(1)").a(new A.cA(r)),s.h("R<1>"))},
a:function a(a,b,c){this.a=a
this.b=b
this.c=c},
cA:function cA(a){this.a=a},
ed(a){var s,r,q=A.fI(B.b.S(a.a))
if(A.fH(q))return B.e
s=B.b.R(B.b.R(q,A.T("^(complete|finish|study)\\b",!1,!1),"Open"),A.T("^do all\\b",!1,!1),"Start")
r=A.T("\\b(entire|whole) ",!1,!1)
q=A.dU(s,r,"")
s=A.T("[.!?]$",!0,!1)
if(!s.b.test(q))q+="."
s=q.length
if(s!==0){if(0>=s)return A.m(q,0)
q=q[0].toUpperCase()+B.b.ag(q,1)}return new A.v(q,a.b,a.c,a.d,!1)},
fI(a){var s,r,q
for(s=0;s<6;++s){r=B.cy[s]
if(B.b.A(a.toLowerCase(),r.toLowerCase())){q=B.b.aG(a,A.T(A.eQ(r),!1,!1))
if(q.length!==0)return B.b.S(B.a.ga7(q))}}return a},
fH(a){return B.a.H(B.Y,new A.cB(a.toLowerCase()))},
cB:function cB(a){this.a=a},
F:function F(a,b){this.a=a
this.b=b},
v:function v(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
ic(){var s=new A.cy(),r={}
r.first=A.eB(new A.dg(new A.dk(s)))
r.another=A.dG(new A.dh(new A.df(s)))
r.smaller=A.dG(new A.di(new A.dl(s)))
r.isSmallest=A.eB(new A.dj())
v.G.momentum=r},
dk:function dk(a){this.a=a},
df:function df(a){this.a=a},
dl:function dl(a){this.a=a},
dg:function dg(a){this.a=a},
dh:function dh(a){this.a=a},
di:function di(a){this.a=a},
dj:function dj(){},
eR(a){return v.mangledGlobalNames[a]},
ij(a){throw A.A(new A.bN("Field '"+a+"' has been assigned during initialization."),new Error())},
eB(a){var s
if(typeof a=="function")throw A.f(A.bB("Attempting to rewrap a JS function.",null))
s=function(b,c){return function(d){return b(c,d,arguments.length)}}(A.hk,a)
s[$.dn()]=a
return s},
dG(a){var s
if(typeof a=="function")throw A.f(A.bB("Attempting to rewrap a JS function.",null))
s=function(b,c){return function(d,e){return b(c,d,e,arguments.length)}}(A.hl,a)
s[$.dn()]=a
return s},
hk(a,b,c){t.Z.a(a)
if(A.aj(c)>=1)return a.$1(b)
return a.$0()},
hl(a,b,c,d){t.Z.a(a)
A.aj(d)
if(d>=2)return a.$2(b,c)
if(d===1)return a.$1(b)
return a.$0()},
hX(a,b,c){var s,r
if(b==null)return c.a(new a())
if(b instanceof Array)switch(b.length){case 0:return c.a(new a())
case 1:return c.a(new a(b[0]))
case 2:return c.a(new a(b[0],b[1]))
case 3:return c.a(new a(b[0],b[1],b[2]))
case 4:return c.a(new a(b[0],b[1],b[2],b[3]))}s=[null]
B.a.v(s,b)
r=a.bind.apply(a,s)
String(r)
return c.a(new r())},
eN(a){var s=B.b.S(a),r=A.T("[^\\p{L}\\p{M}\\p{N}_\\s]",!0,!0)
s=A.dU(s.toLowerCase(),r," ")
r=A.T("\\s+",!0,!1)
return B.b.S(A.dU(s,r," "))}},B={}
var w=[A,J,B]
var $={}
A.dw.prototype={}
J.j.prototype={
D(a,b){return a===b},
gp(a){return A.b5(a)},
i(a){return"Instance of '"+A.bZ(a)+"'"},
gt(a){return A.am(A.dH(this))}}
J.bJ.prototype={
i(a){return String(a)},
gp(a){return a?519018:218159},
gt(a){return A.am(t.y)},
$ik:1,
$iD:1}
J.aR.prototype={
D(a,b){return null==b},
i(a){return"null"},
gp(a){return 0},
$ik:1}
J.t.prototype={$in:1}
J.a2.prototype={
gp(a){return 0},
i(a){return String(a)}}
J.bY.prototype={}
J.aw.prototype={}
J.M.prototype={
i(a){var s=a[$.eT()]
if(s==null)s=a[$.dn()]
if(s==null)return this.aH(a)
return"JavaScript function for "+J.aH(s)},
$iad:1}
J.ar.prototype={
gp(a){return 0},
i(a){return String(a)}}
J.as.prototype={
gp(a){return 0},
i(a){return String(a)}}
J.r.prototype={
n(a,b){A.I(a).c.a(b)
a.$flags&1&&A.dW(a,29)
a.push(b)},
v(a,b){var s
A.I(a).h("d<1>").a(b)
a.$flags&1&&A.dW(a,"addAll",2)
if(Array.isArray(b)){this.aK(a,b)
return}for(s=J.ab(b);s.j();)a.push(s.gk())},
aK(a,b){var s,r
t.b.a(b)
s=b.length
if(s===0)return
if(a===b)throw A.f(A.X(a))
for(r=0;r<s;++r)a.push(b[r])},
bb(a,b){var s,r,q
A.I(a).h("1(1,1)").a(b)
s=a.length
if(s===0)throw A.f(A.du())
if(0>=s)return A.m(a,0)
r=a[0]
for(q=1;q<s;++q){r=b.$2(r,a[q])
if(s!==a.length)throw A.f(A.X(a))}return r},
C(a,b){if(!(b>=0&&b<a.length))return A.m(a,b)
return a[b]},
ga7(a){if(a.length>0)return a[0]
throw A.f(A.du())},
gb8(a){var s=a.length
if(s>0)return a[s-1]
throw A.f(A.du())},
H(a,b){var s,r
A.I(a).h("D(1)").a(b)
s=a.length
for(r=0;r<s;++r){if(b.$1(a[r]))return!0
if(a.length!==s)throw A.f(A.X(a))}return!1},
a6(a,b){var s,r
A.I(a).h("D(1)").a(b)
s=a.length
for(r=0;r<s;++r){if(!b.$1(a[r]))return!1
if(a.length!==s)throw A.f(A.X(a))}return!0},
a8(a,b){var s,r=a.length
if(0>=r)return-1
for(s=0;s<r;++s){if(!(s<a.length))return A.m(a,s)
if(J.aa(a[s],b))return s}return-1},
aE(a,b){var s,r=a.length,q=r-1
if(q<0)return-1
q<r
for(s=q;s>=0;--s){if(!(s<a.length))return A.m(a,s)
if(J.aa(a[s],b))return s}return-1},
A(a,b){var s
for(s=0;s<a.length;++s)if(J.aa(a[s],b))return!0
return!1},
i(a){return A.dv(a,"[","]")},
gq(a){return new J.aI(a,a.length,A.I(a).h("aI<1>"))},
gp(a){return A.b5(a)},
gm(a){return a.length},
l(a,b){if(!(b>=0&&b<a.length))throw A.f(A.d8(a,b))
return a[b]},
I(a,b,c){A.I(a).c.a(c)
a.$flags&2&&A.dW(a)
if(!(b>=0&&b<a.length))throw A.f(A.d8(a,b))
a[b]=c},
$id:1,
$ii:1}
J.bI.prototype={
bc(a){var s,r,q
if(!Array.isArray(a))return null
s=a.$flags|0
if((s&4)!==0)r="const, "
else if((s&2)!==0)r="unmodifiable, "
else r=(s&1)!==0?"fixed, ":""
q="Instance of '"+A.bZ(a)+"'"
if(r==="")return q
return q+" ("+r+"length: "+a.length+")"}}
J.cq.prototype={}
J.aI.prototype={
gk(){var s=this.d
return s==null?this.$ti.c.a(s):s},
j(){var s,r=this,q=r.a,p=q.length
if(r.b!==p){q=A.cj(q)
throw A.f(q)}s=r.c
if(s>=p){r.d=null
return!1}r.d=q[s]
r.c=s+1
return!0},
$iy:1}
J.aS.prototype={
i(a){if(a===0&&1/a<0)return"-0.0"
else return""+a},
gp(a){var s,r,q,p,o=a|0
if(a===o)return o&536870911
s=Math.abs(a)
r=Math.log(s)/0.6931471805599453|0
q=Math.pow(2,r)
p=s<1?s/q:q/s
return((p*9007199254740992|0)+(p*3542243181176521|0))*599197+r*1259&536870911},
b_(a,b){var s
if(a>0)s=this.aZ(a,b)
else{s=b>31?31:b
s=a>>s>>>0}return s},
aZ(a,b){return b>31?0:a>>>b},
gt(a){return A.am(t.H)},
$io:1,
$iap:1}
J.aQ.prototype={
gt(a){return A.am(t.S)},
$ik:1,
$ic:1}
J.bK.prototype={
gt(a){return A.am(t.i)},
$ik:1}
J.ae.prototype={
a3(a,b,c){var s=b.length
if(c>s)throw A.f(A.c_(c,0,s,null,null))
return new A.cf(b,a,c)},
aB(a,b){return this.a3(a,b,0)},
R(a,b,c){return A.ih(a,b,c,0)},
aG(a,b){var s
if(typeof b=="string")return A.u(a.split(b),t.s)
else{if(b instanceof A.aT){s=b.e
s=!(s==null?b.e=b.aP():s)}else s=!1
if(s)return A.u(a.split(b.b),t.s)
else return this.aQ(a,b)}},
aQ(a,b){var s,r,q,p,o,n,m=A.u([],t.s)
for(s=J.f6(b,a),s=s.gq(s),r=0,q=1;s.j();){p=s.gk()
o=p.gaf()
n=p.gO()
q=n-o
if(q===0&&r===o)continue
B.a.n(m,this.F(a,r,o))
r=n}if(r<a.length||q>0)B.a.n(m,this.ag(a,r))
return m},
E(a,b){var s=b.length
if(s>a.length)return!1
return b===a.substring(0,s)},
F(a,b,c){return a.substring(b,A.fz(b,c,a.length))},
ag(a,b){return this.F(a,b,null)},
S(a){var s,r,q,p=a.trim(),o=p.length
if(o===0)return p
if(0>=o)return A.m(p,0)
if(p.charCodeAt(0)===133){s=J.fs(p,1)
if(s===o)return""}else s=0
r=o-1
if(!(r>=0))return A.m(p,r)
q=p.charCodeAt(r)===133?J.ft(p,r):o
if(s===0&&q===o)return p
return p.substring(s,q)},
a8(a,b){var s=a.indexOf(b,0)
return s},
A(a,b){return A.ie(a,b,0)},
i(a){return a},
gp(a){var s,r,q
for(s=a.length,r=0,q=0;q<s;++q){r=r+a.charCodeAt(q)&536870911
r=r+((r&524287)<<10)&536870911
r^=r>>6}r=r+((r&67108863)<<3)&536870911
r^=r>>11
return r+((r&16383)<<15)&536870911},
gt(a){return A.am(t.N)},
gm(a){return a.length},
$ik:1,
$icw:1,
$ie:1}
A.ax.prototype={
gq(a){return new A.aJ(J.ab(this.gN()),A.J(this).h("aJ<1,2>"))},
gm(a){return J.dq(this.gN())},
C(a,b){return A.J(this).y[1].a(J.f8(this.gN(),b))},
i(a){return J.aH(this.gN())}}
A.aJ.prototype={
j(){return this.a.j()},
gk(){return this.$ti.y[1].a(this.a.gk())},
$iy:1}
A.bc.prototype={
l(a,b){return this.$ti.y[1].a(J.f5(this.a,b))},
$ii:1}
A.aK.prototype={
gN(){return this.a}}
A.bN.prototype={
i(a){return"LateInitializationError: "+this.a}}
A.cx.prototype={}
A.aO.prototype={}
A.aY.prototype={
gk(){var s=this.d
return s==null?this.$ti.c.a(s):s},
j(){var s,r=this,q=r.a,p=J.dN(q),o=p.gm(q)
if(r.b!==o)throw A.f(A.X(q))
s=r.c
if(s>=o){r.d=null
return!1}r.d=p.C(q,s);++r.c
return!0},
$iy:1}
A.R.prototype={
gq(a){return new A.a0(J.ab(this.a),this.b,this.$ti.h("a0<1>"))}}
A.a0.prototype={
j(){var s,r
for(s=this.a,r=this.b;s.j();)if(r.$1(s.gk()))return!0
return!1},
gk(){return this.a.gk()},
$iy:1}
A.E.prototype={}
A.bs.prototype={}
A.b.prototype={$r:"+(1,2)",$s:1}
A.aL.prototype={
i(a){return A.dy(this)},
gaC(){return new A.a6(this.b3(),A.J(this).h("a6<b_<1,2>>"))},
b3(){var s=this
return function(){var r=0,q=1,p=[],o,n,m,l,k
return function $async$gaC(a,b,c){if(b===1){p.push(c)
r=q}for(;;)switch(r){case 0:o=s.gaD(),o=o.gq(o),n=A.J(s),m=n.y[1],n=n.h("b_<1,2>")
case 2:if(!o.j()){r=3
break}l=o.gk()
k=s.l(0,l)
r=4
return a.b=new A.b_(l,k==null?m.a(k):k,n),1
case 4:r=2
break
case 3:return 0
case 1:return a.c=p.at(-1),3}}}}}
A.ac.prototype={
gm(a){return this.b.length},
gap(){var s=this.$keys
if(s==null){s=Object.keys(this.a)
this.$keys=s}return s},
b2(a){if(typeof a!="string")return!1
if("__proto__"===a)return!1
return this.a.hasOwnProperty(a)},
l(a,b){if(!this.b2(b))return null
return this.b[this.a[b]]},
P(a,b){var s,r,q,p
this.$ti.h("~(1,2)").a(b)
s=this.gap()
r=this.b
for(q=s.length,p=0;p<q;++p)b.$2(s[p],r[p])},
gaD(){return new A.bd(this.gap(),this.$ti.h("bd<1>"))}}
A.bd.prototype={
gm(a){return this.a.length},
gq(a){var s=this.a
return new A.ag(s,s.length,this.$ti.h("ag<1>"))}}
A.ag.prototype={
gk(){var s=this.d
return s==null?this.$ti.c.a(s):s},
j(){var s=this,r=s.c
if(r>=s.b){s.d=null
return!1}s.d=s.a[r]
s.c=r+1
return!0},
$iy:1}
A.Y.prototype={
K(){var s=this,r=s.$map
if(r==null){r=new A.aU(s.$ti.h("aU<1,2>"))
A.i1(s.a,r)
s.$map=r}return r},
l(a,b){return this.K().l(0,b)},
P(a,b){this.$ti.h("~(1,2)").a(b)
this.K().P(0,b)},
gaD(){var s=this.K()
return new A.aX(s,A.J(s).h("aX<1>"))},
gm(a){return this.K().a}}
A.aM.prototype={
n(a,b){A.J(this).c.a(b)
A.fh()}}
A.aN.prototype={
gm(a){return this.b},
gq(a){var s,r=this,q=r.$keys
if(q==null){q=Object.keys(r.a)
r.$keys=q}s=q
return new A.ag(s,s.length,r.$ti.h("ag<1>"))},
A(a,b){if("__proto__"===b)return!1
return this.a.hasOwnProperty(b)}}
A.b8.prototype={}
A.cE.prototype={
B(a){var s,r,q=this,p=new RegExp(q.a).exec(a)
if(p==null)return null
s=Object.create(null)
r=q.b
if(r!==-1)s.arguments=p[r+1]
r=q.c
if(r!==-1)s.argumentsExpr=p[r+1]
r=q.d
if(r!==-1)s.expr=p[r+1]
r=q.e
if(r!==-1)s.method=p[r+1]
r=q.f
if(r!==-1)s.receiver=p[r+1]
return s}}
A.b4.prototype={
i(a){return"Null check operator used on a null value"}}
A.bL.prototype={
i(a){var s,r=this,q="NoSuchMethodError: method not found: '",p=r.b
if(p==null)return"NoSuchMethodError: "+r.a
s=r.c
if(s==null)return q+p+"' ("+r.a+")"
return q+p+"' on '"+s+"' ("+r.a+")"}}
A.c6.prototype={
i(a){var s=this.a
return s.length===0?"Error":"Error: "+s}}
A.cv.prototype={
i(a){return"Throw of null ('"+(this.a===null?"null":"undefined")+"' from JavaScript)"}}
A.aP.prototype={}
A.bm.prototype={
i(a){var s,r=this.b
if(r!=null)return r
r=this.a
s=r!==null&&typeof r==="object"?r.stack:null
return this.b=s==null?"":s},
$iU:1}
A.a1.prototype={
i(a){var s=this.constructor,r=s==null?null:s.name
return"Closure '"+A.eS(r==null?"unknown":r)+"'"},
$iad:1,
gbd(){return this},
$C:"$1",
$R:1,
$D:null}
A.bE.prototype={$C:"$0",$R:0}
A.bF.prototype={$C:"$2",$R:2}
A.c4.prototype={}
A.c1.prototype={
i(a){var s=this.$static_name
if(s==null)return"Closure of unknown static method"
return"Closure '"+A.eS(s)+"'"}}
A.aq.prototype={
D(a,b){if(b==null)return!1
if(this===b)return!0
if(!(b instanceof A.aq))return!1
return this.$_target===b.$_target&&this.a===b.a},
gp(a){return(A.dT(this.a)^A.b5(this.$_target))>>>0},
i(a){return"Closure '"+this.$_name+"' of "+("Instance of '"+A.bZ(this.a)+"'")}}
A.c0.prototype={
i(a){return"RuntimeError: "+this.a}}
A.aV.prototype={
gm(a){return this.a},
l(a,b){var s,r,q,p,o=null
if(typeof b=="string"){s=this.b
if(s==null)return o
r=s[b]
q=r==null?o:r.b
return q}else if(typeof b=="number"&&(b&0x3fffffff)===b){p=this.c
if(p==null)return o
r=p[b]
q=r==null?o:r.b
return q}else return this.b7(b)},
b7(a){var s,r,q=this.d
if(q==null)return null
s=this.aU(q,a)
r=this.aa(s,a)
if(r<0)return null
return s[r].b},
I(a,b,c){var s,r,q,p,o,n,m=this,l=A.J(m)
l.c.a(b)
l.y[1].a(c)
if(typeof b=="string"){s=m.b
m.ah(s==null?m.b=m.a_():s,b,c)}else if(typeof b=="number"&&(b&0x3fffffff)===b){r=m.c
m.ah(r==null?m.c=m.a_():r,b,c)}else{q=m.d
if(q==null)q=m.d=m.a_()
p=m.a9(b)
o=q[p]
if(o==null)q[p]=[m.a0(b,c)]
else{n=m.aa(o,b)
if(n>=0)o[n].b=c
else o.push(m.a0(b,c))}}},
P(a,b){var s,r,q=this
A.J(q).h("~(1,2)").a(b)
s=q.e
r=q.r
while(s!=null){b.$2(s.a,s.b)
if(r!==q.r)throw A.f(A.X(q))
s=s.c}},
ah(a,b,c){var s,r=A.J(this)
r.c.a(b)
r.y[1].a(c)
s=a[b]
if(s==null)a[b]=this.a0(b,c)
else s.b=c},
a0(a,b){var s=this,r=A.J(s),q=new A.ct(r.c.a(a),r.y[1].a(b))
if(s.e==null)s.e=s.f=q
else s.f=s.f.c=q;++s.a
s.r=s.r+1&1073741823
return q},
a9(a){return J.V(a)&1073741823},
aU(a,b){return a[this.a9(b)]},
aa(a,b){var s,r
if(a==null)return-1
s=a.length
for(r=0;r<s;++r)if(J.aa(a[r].a,b))return r
return-1},
i(a){return A.dy(this)},
a_(){var s=Object.create(null)
s["<non-identifier-key>"]=s
delete s["<non-identifier-key>"]
return s}}
A.ct.prototype={}
A.aX.prototype={
gm(a){return this.a.a},
gq(a){var s=this.a
return new A.aW(s,s.r,s.e,this.$ti.h("aW<1>"))}}
A.aW.prototype={
gk(){return this.d},
j(){var s,r=this,q=r.a
if(r.b!==q.r)throw A.f(A.X(q))
s=r.c
if(s==null){r.d=null
return!1}else{r.d=s.a
r.c=s.c
return!0}},
$iy:1}
A.aU.prototype={
a9(a){return A.hY(a)&1073741823},
aa(a,b){var s,r
if(a==null)return-1
s=a.length
for(r=0;r<s;++r)if(J.aa(a[r].a,b))return r
return-1}}
A.db.prototype={
$1(a){return this.a(a)},
$S:5}
A.dc.prototype={
$2(a,b){return this.a(a,b)},
$S:6}
A.dd.prototype={
$1(a){return this.a(A.z(a))},
$S:7}
A.a5.prototype={
i(a){return this.aA(!1)},
aA(a){var s,r,q,p,o,n=this.aS(),m=this.an(),l=(a?"Record ":"")+"("
for(s=n.length,r="",q=0;q<s;++q,r=", "){l+=r
p=n[q]
if(typeof p=="string")l=l+p+": "
if(!(q<m.length))return A.m(m,q)
o=m[q]
l=a?l+A.e9(o):l+A.p(o)}l+=")"
return l.charCodeAt(0)==0?l:l},
aS(){var s,r=this.$s
while($.cZ.length<=r)B.a.n($.cZ,null)
s=$.cZ[r]
if(s==null){s=this.aO()
B.a.I($.cZ,r,s)}return s},
aO(){var s,r,q,p=this.$r,o=p.indexOf("("),n=p.substring(1,o),m=p.substring(o),l=m==="()"?0:m.replace(/[^,]/g,"").length+1,k=A.u(new Array(l),t.f)
for(s=0;s<l;++s)k[s]=s
if(n!==""){r=n.split(",")
s=r.length
for(q=l;s>0;){--q;--s
B.a.I(k,q,r[s])}}k=A.fv(k,!1,t.K)
k.$flags=3
return k}}
A.az.prototype={
an(){return[this.a,this.b]},
D(a,b){if(b==null)return!1
return b instanceof A.az&&this.$s===b.$s&&J.aa(this.a,b.a)&&J.aa(this.b,b.b)},
gp(a){return A.fw(this.$s,this.a,this.b,B.i)}}
A.aT.prototype={
i(a){return"RegExp/"+this.a+"/"+this.b.flags},
gaq(){var s=this,r=s.c
if(r!=null)return r
r=s.b
return s.c=A.e6(s.a,r.multiline,!r.ignoreCase,r.unicode,r.dotAll,"g")},
aP(){var s,r=this.a
if(!B.b.A(r,"("))return!1
s=this.b.unicode?"u":""
return new RegExp("(?:)|"+r,s).exec("").length>1},
b4(a){var s=this.b.exec(a)
if(s==null)return null
return new A.bg(s)},
a3(a,b,c){var s=b.length
if(c>s)throw A.f(A.c_(c,0,s,null,null))
return new A.c7(this,b,c)},
aB(a,b){return this.a3(0,b,0)},
am(a,b){var s,r=this.gaq()
if(r==null)r=A.aA(r)
r.lastIndex=b
s=r.exec(a)
if(s==null)return null
return new A.bg(s)},
$icw:1,
$ifA:1}
A.bg.prototype={
gaf(){return this.b.index},
gO(){var s=this.b
return s.index+s[0].length},
$iat:1,
$ib7:1}
A.c7.prototype={
gq(a){return new A.c8(this.a,this.b,this.c)}}
A.c8.prototype={
gk(){var s=this.d
return s==null?t.r.a(s):s},
j(){var s,r,q,p,o,n,m=this,l=m.b
if(l==null)return!1
s=m.c
r=l.length
if(s<=r){q=m.a
p=q.am(l,s)
if(p!=null){m.d=p
o=p.gO()
if(p.b.index===o){s=!1
if(q.b.unicode){q=m.c
n=q+1
if(n<r){if(!(q>=0&&q<r))return A.m(l,q)
q=l.charCodeAt(q)
if(q>=55296&&q<=56319){if(!(n>=0))return A.m(l,n)
s=l.charCodeAt(n)
s=s>=56320&&s<=57343}}}o=(s?o+1:o)+1}m.c=o
return!0}}m.b=m.d=null
return!1},
$iy:1}
A.c3.prototype={
gO(){return this.a+this.c.length},
$iat:1,
gaf(){return this.a}}
A.cf.prototype={
gq(a){return new A.cg(this.a,this.b,this.c)}}
A.cg.prototype={
j(){var s,r,q=this,p=q.c,o=q.b,n=o.length,m=q.a,l=m.length
if(p+n>l){q.d=null
return!1}s=m.indexOf(o,p)
if(s<0){q.c=l+1
q.d=null
return!1}r=s+n
q.d=new A.c3(s,o)
q.c=r===q.c?r+1:r
return!0},
gk(){var s=this.d
s.toString
return s},
$iy:1}
A.au.prototype={
gt(a){return B.iq},
$ik:1}
A.b2.prototype={}
A.bP.prototype={
gt(a){return B.ir},
$ik:1}
A.av.prototype={
gm(a){return a.length},
$iH:1}
A.b0.prototype={
l(a,b){A.ak(b,a,a.length)
return a[b]},
$id:1,
$ii:1}
A.b1.prototype={$id:1,$ii:1}
A.bQ.prototype={
gt(a){return B.is},
$ik:1}
A.bR.prototype={
gt(a){return B.it},
$ik:1}
A.bS.prototype={
gt(a){return B.iu},
l(a,b){A.ak(b,a,a.length)
return a[b]},
$ik:1}
A.bT.prototype={
gt(a){return B.iv},
l(a,b){A.ak(b,a,a.length)
return a[b]},
$ik:1}
A.bU.prototype={
gt(a){return B.iw},
l(a,b){A.ak(b,a,a.length)
return a[b]},
$ik:1}
A.bV.prototype={
gt(a){return B.iy},
l(a,b){A.ak(b,a,a.length)
return a[b]},
$ik:1}
A.bW.prototype={
gt(a){return B.iz},
l(a,b){A.ak(b,a,a.length)
return a[b]},
$ik:1}
A.b3.prototype={
gt(a){return B.iA},
gm(a){return a.length},
l(a,b){A.ak(b,a,a.length)
return a[b]},
$ik:1}
A.bX.prototype={
gt(a){return B.iB},
gm(a){return a.length},
l(a,b){A.ak(b,a,a.length)
return a[b]},
$ik:1}
A.bh.prototype={}
A.bi.prototype={}
A.bj.prototype={}
A.bk.prototype={}
A.Q.prototype={
h(a){return A.br(v.typeUniverse,this,a)},
u(a){return A.et(v.typeUniverse,this,a)}}
A.cc.prototype={}
A.ci.prototype={
i(a){return A.K(this.a,null)}}
A.cb.prototype={
i(a){return this.a}}
A.bn.prototype={$iZ:1}
A.cJ.prototype={
$1(a){var s=this.a,r=s.a
s.a=null
r.$0()},
$S:3}
A.cI.prototype={
$1(a){var s,r
this.a.a=t.M.a(a)
s=this.b
r=this.c
s.firstChild?s.removeChild(r):s.appendChild(r)},
$S:8}
A.cK.prototype={
$0(){this.a.$0()},
$S:4}
A.cL.prototype={
$0(){this.a.$0()},
$S:4}
A.d_.prototype={
aI(a,b){if(self.setTimeout!=null)self.setTimeout(A.d7(new A.d0(this,b),0),a)
else throw A.f(A.ei("`setTimeout()` not found."))}}
A.d0.prototype={
$0(){this.b.$0()},
$S:0}
A.c9.prototype={}
A.d3.prototype={
$1(a){return this.a.$2(0,a)},
$S:9}
A.d4.prototype={
$2(a,b){this.a.$2(1,new A.aP(a,t.l.a(b)))},
$S:10}
A.d6.prototype={
$2(a,b){this.a(A.aj(a),b)},
$S:11}
A.ai.prototype={
gk(){var s=this.b
return s==null?this.$ti.c.a(s):s},
aW(a,b){var s,r,q
a=A.aj(a)
b=b
s=this.a
for(;;)try{r=s(this,a,b)
return r}catch(q){b=q
a=1}},
j(){var s,r,q,p,o=this,n=null,m=0
for(;;){s=o.d
if(s!=null)try{if(s.j()){o.b=s.gk()
return!0}else o.d=null}catch(r){n=r
m=1
o.d=null}q=o.aW(m,n)
if(1===q)return!0
if(0===q){o.b=null
p=o.e
if(p==null||p.length===0){o.a=A.en
return!1}if(0>=p.length)return A.m(p,-1)
o.a=p.pop()
m=0
n=null
continue}if(2===q){m=0
n=null
continue}if(3===q){n=o.c
o.c=null
p=o.e
if(p==null||p.length===0){o.b=null
o.a=A.en
throw n
return!1}if(0>=p.length)return A.m(p,-1)
o.a=p.pop()
m=1
continue}throw A.f(A.fJ("sync*"))}return!1},
bg(a){var s,r,q=this
if(a instanceof A.a6){s=a.a()
r=q.e
if(r==null)r=q.e=[]
B.a.n(r,q.a)
q.a=s
return 2}else{q.d=J.ab(a)
return 2}},
$iy:1}
A.a6.prototype={
gq(a){return new A.ai(this.a(),this.$ti.h("ai<1>"))}}
A.P.prototype={
i(a){return A.p(this.a)},
$iq:1,
gU(){return this.b}}
A.af.prototype={
ba(a){var s
if((this.c&15)!==6)return!0
s=this.b.b
return s.a2(s,t.x.a(this.d),a.a,t.y,t.K)},
b6(a){var s,r=this,q=r.e,p=null,o=t.z,n=t.K,m=a.a,l=r.b.b
if(t.C.b(q))p=l.aX(l,q,m,a.b,o,n,t.l)
else p=l.a2(l,t.v.a(q),m,o,n)
try{o=r.$ti.h("2/").a(p)
return o}catch(s){if(t.t.b(A.bA(s))){if((r.c&1)!==0)throw A.f(A.bB("The error handler of Future.then must return a value of the returned future's type","onError"))
throw A.f(A.bB("The error handler of Future.catchError must return a value of the future's type","onError"))}else throw s}}}
A.C.prototype={
ad(a,b,c){var s,r,q,p=this.$ti
p.u(c).h("1/(2)").a(a)
s=$.w
if(s===B.j){if(b!=null&&!t.C.b(b)&&!t.v.b(b))throw A.f(A.dY(b,"onError",u.c))}else{r=p.c
a=s.av(s,c.h("@<0/>").u(r).h("1(2)").a(a),c.h("0/"),r)
if(b!=null)b=A.hJ(b,s)}q=new A.C(s,c.h("C<0>"))
r=b==null?1:3
this.V(new A.af(q,r,a,b,p.h("@<1>").u(c).h("af<1,2>")))
return q},
az(a,b,c){var s,r=this.$ti
r.u(c).h("1/(2)").a(a)
s=new A.C($.w,c.h("C<0>"))
this.V(new A.af(s,19,a,b,r.h("@<1>").u(c).h("af<1,2>")))
return s},
aY(a){this.a=this.a&1|16
this.c=a},
J(a){this.a=a.a&30|this.a&1
this.c=a.c},
V(a){var s,r=this,q=r.a
if(q<=3){a.a=t.F.a(r.c)
r.c=a}else{if((q&4)!==0){s=t._.a(r.c)
if((s.a&24)===0){s.V(a)
return}r.J(s)}q=r.b
q.G(q,new A.cO(r,a))}},
ar(a){var s,r,q,p,o,n,m=this,l={}
l.a=a
if(a==null)return
s=m.a
if(s<=3){r=t.F.a(m.c)
m.c=a
if(r!=null){q=a.a
for(p=a;q!=null;p=q,q=o)o=q.a
p.a=r}}else{if((s&4)!==0){n=t._.a(m.c)
if((n.a&24)===0){n.ar(a)
return}m.J(n)}l.a=m.M(a)
s=m.b
s.G(s,new A.cS(l,m))}},
L(){var s=t.F.a(this.c)
this.c=null
return this.M(s)},
M(a){var s,r,q
for(s=a,r=null;s!=null;r=s,s=q){q=s.a
s.a=r}return r},
al(a){var s,r=this
r.$ti.c.a(a)
s=r.L()
r.a=8
r.c=a
A.ay(r,s)},
aN(a){var s=this.L()
this.J(a)
A.ay(this,s)},
X(a){var s=this.L()
this.aY(a)
A.ay(this,s)},
aL(a){var s=this.$ti
s.h("1/").a(a)
if(s.h("G<1>").b(a)){this.aj(a)
return}this.aM(a)},
aM(a){var s,r=this
r.$ti.c.a(a)
r.a^=2
s=r.b
s.G(s,new A.cQ(r,a))},
aj(a){A.dB(this.$ti.h("G<1>").a(a),this,!1)
return},
ai(a){var s
this.a^=2
s=this.b
s.G(s,new A.cP(this,a))},
$iG:1}
A.cO.prototype={
$0(){A.ay(this.a,this.b)},
$S:0}
A.cS.prototype={
$0(){A.ay(this.b,this.a.a)},
$S:0}
A.cR.prototype={
$0(){A.dB(this.a.a,this.b,!0)},
$S:0}
A.cQ.prototype={
$0(){this.a.al(this.b)},
$S:0}
A.cP.prototype={
$0(){this.a.X(this.b)},
$S:0}
A.cV.prototype={
$0(){var s,r,q,p,o,n,m,l,k=this,j=null
try{q=k.a.a
p=q.b.b
j=p.aw(p,t.O.a(q.d),t.z)}catch(o){s=A.bA(o)
r=A.aE(o)
if(k.c&&t.n.a(k.b.a.c).a===s){q=k.a
q.c=t.n.a(k.b.a.c)}else{q=s
p=r
if(p==null)p=A.dr(q)
n=k.a
n.c=new A.P(q,p)
q=n}q.b=!0
return}if(j instanceof A.C&&(j.a&24)!==0){if((j.a&16)!==0){q=k.a
q.c=t.n.a(j.c)
q.b=!0}return}if(j instanceof A.C){m=k.b.a
l=new A.C(m.b,m.$ti)
j.ad(new A.cW(l,m),new A.cX(l),t.o)
q=k.a
q.c=l
q.b=!1}},
$S:0}
A.cW.prototype={
$1(a){this.a.aN(this.b)},
$S:3}
A.cX.prototype={
$2(a,b){A.aA(a)
t.l.a(b)
this.a.X(new A.P(a,b))},
$S:12}
A.cU.prototype={
$0(){var s,r,q,p,o,n,m,l,k
try{q=this.a
p=q.a
o=p.$ti
n=o.c
m=n.a(this.b)
l=p.b.b
q.c=l.a2(l,o.h("2/(1)").a(p.d),m,o.h("2/"),n)}catch(k){s=A.bA(k)
r=A.aE(k)
q=s
p=r
if(p==null)p=A.dr(q)
o=this.a
o.c=new A.P(q,p)
o.b=!0}},
$S:0}
A.cT.prototype={
$0(){var s,r,q,p,o,n,m,l=this
try{s=t.n.a(l.a.a.c)
p=l.b
if(p.a.ba(s)&&p.a.e!=null){p.c=p.a.b6(s)
p.b=!1}}catch(o){r=A.bA(o)
q=A.aE(o)
p=t.n.a(l.a.a.c)
if(p.a===r){n=l.b
n.c=p
p=n}else{p=r
n=q
if(n==null)n=A.dr(p)
m=l.b
m.c=new A.P(p,n)
p=m}p.b=!0}},
$S:0}
A.ca.prototype={}
A.ce.prototype={}
A.cG.prototype={
b1(a,b){return new A.cH(this,this.aV(this,b.h("0()").a(a),b),b)},
ao(a,b,c){var s,r,q,p,o,n,m,l
t.l.a(c)
s=null
if(s==null){A.hK(b,c)
return}r=s.gae()
q=r.gbf()
p=$.w
try{$.w=q
s.b5(r,r.ga1(),a,b,c)
$.w=p}catch(m){o=A.bA(m)
n=A.aE(m)
$.w=p
l=b===o?c:n
q.ao(r,o,l)}},
aw(a,b,c){var s,r,q
c.h("0()").a(b)
r=$.w
if(r===a)return b.$0()
s=r
$.w=a
try{r=b.$0()
return r}finally{$.w=s}q=null.gae()
return null.bh(q,q.ga1(),a,b)},
a2(a,b,c,d,e){var s,r,q
d.h("@<0>").u(e).h("1(2)").a(b)
e.a(c)
r=$.w
if(r===a)return b.$1(c)
s=r
$.w=a
try{r=b.$1(c)
return r}finally{$.w=s}q=null.gae()
return null.b5(q,q.ga1(),a,b,c)},
aX(a,b,c,d,e,f,g){var s,r,q
e.h("@<0>").u(f).u(g).h("1(2,3)").a(b)
f.a(c)
g.a(d)
r=$.w
if(r===a)return b.$2(c,d)
s=r
$.w=a
try{r=b.$2(c,d)
return r}finally{$.w=s}q=null.gae()
return null.bi(q,q.ga1(),a,b,c,d)},
aV(a,b,c){c.h("0()").a(b)
return b},
av(a,b,c,d){c.h("@<0>").u(d).h("1(2)").a(b)
return b},
au(a,b,c,d,e){c.h("@<0>").u(d).u(e).h("1(2,3)").a(b)
return b},
G(a,b){A.hL(a,t.M.a(b))
return}}
A.cH.prototype={
$0(){var s=this.a
return s.aw(s,this.b,this.c)},
$S(){return this.c.h("0()")}}
A.d5.prototype={
$0(){A.fj(this.a,this.b)},
$S:0}
A.be.prototype={
gq(a){var s=this,r=new A.bf(s,s.r,s.$ti.h("bf<1>"))
r.c=s.e
return r},
gm(a){return this.a},
n(a,b){var s,r,q=this
q.$ti.c.a(b)
if(typeof b=="string"&&b!=="__proto__"){s=q.b
return q.ak(s==null?q.b=A.dC():s,b)}else if(typeof b=="number"&&(b&1073741823)===b){r=q.c
return q.ak(r==null?q.c=A.dC():r,b)}else return q.aJ(b)},
aJ(a){var s,r,q,p=this
p.$ti.c.a(a)
s=p.d
if(s==null)s=p.d=A.dC()
r=J.V(a)&1073741823
q=s[r]
if(q==null)s[r]=[p.W(a)]
else{if(p.aT(q,a)>=0)return!1
q.push(p.W(a))}return!0},
ak(a,b){this.$ti.c.a(b)
if(t.c8.a(a[b])!=null)return!1
a[b]=this.W(b)
return!0},
W(a){var s=this,r=new A.cd(s.$ti.c.a(a))
if(s.e==null)s.e=s.f=r
else s.f=s.f.b=r;++s.a
s.r=s.r+1&1073741823
return r},
aT(a,b){var s,r
if(a==null)return-1
s=a.length
for(r=0;r<s;++r)if(J.aa(a[r].a,b))return r
return-1}}
A.cd.prototype={}
A.bf.prototype={
gk(){var s=this.d
return s==null?this.$ti.c.a(s):s},
j(){var s=this,r=s.c,q=s.a
if(s.b!==q.r)throw A.f(A.X(q))
else if(r==null){s.d=null
return!1}else{s.d=s.$ti.h("1?").a(r.a)
s.c=r.b
return!0}},
$iy:1}
A.l.prototype={
gq(a){return new A.aY(a,this.gm(a),A.aF(a).h("aY<l.E>"))},
C(a,b){return this.l(a,b)},
H(a,b){var s,r
A.aF(a).h("D(l.E)").a(b)
s=this.gm(a)
for(r=0;r<s;++r){if(b.$1(this.l(a,r)))return!0
if(s!==this.gm(a))throw A.f(A.X(a))}return!1},
i(a){return A.dv(a,"[","]")}}
A.aZ.prototype={
gm(a){return this.a},
i(a){return A.dy(this)}}
A.cu.prototype={
$2(a,b){var s,r=this.a
if(!r.a)this.b.a+=", "
r.a=!1
r=this.b
s=A.p(a)
r.a=(r.a+=s)+": "
s=A.p(b)
r.a+=s},
$S:13}
A.a3.prototype={
v(a,b){var s,r
A.J(this).h("d<1>").a(b)
for(s=b.length,r=0;r<b.length;b.length===s||(0,A.cj)(b),++r)this.n(0,b[r])},
i(a){return A.dv(this,"{","}")},
C(a,b){A.ea(b,"index")},
$id:1}
A.bl.prototype={}
A.cM.prototype={
i(a){return this.aR()}}
A.q.prototype={
gU(){return A.fx(this)}}
A.bC.prototype={
i(a){var s=this.a
if(s!=null)return"Assertion failed: "+A.ck(s)
return"Assertion failed"}}
A.Z.prototype={}
A.W.prototype={
gZ(){return"Invalid argument"+(!this.a?"(s)":"")},
gY(){return""},
i(a){var s=this,r=s.c,q=r==null?"":" ("+r+")",p=s.d,o=p==null?"":": "+p,n=s.gZ()+q+o
if(!s.a)return n
return n+s.gY()+": "+A.ck(s.gab())},
gab(){return this.b}}
A.b6.prototype={
gab(){return A.ex(this.b)},
gZ(){return"RangeError"},
gY(){var s,r=this.e,q=this.f
if(r==null)s=q!=null?": Not less than or equal to "+A.p(q):""
else if(q==null)s=": Not greater than or equal to "+A.p(r)
else if(q>r)s=": Not in inclusive range "+A.p(r)+".."+A.p(q)
else s=q<r?": Valid value range is empty":": Only valid value is "+A.p(r)
return s}}
A.bH.prototype={
gab(){return A.aj(this.b)},
gZ(){return"RangeError"},
gY(){if(A.aj(this.b)<0)return": index must not be negative"
var s=this.f
if(s===0)return": no indices are valid"
return": index should be less than "+s},
gm(a){return this.f}}
A.bb.prototype={
i(a){return"Unsupported operation: "+this.a}}
A.c5.prototype={
i(a){return"UnimplementedError: "+this.a}}
A.ba.prototype={
i(a){return"Bad state: "+this.a}}
A.bG.prototype={
i(a){var s=this.a
if(s==null)return"Concurrent modification during iteration."
return"Concurrent modification during iteration: "+A.ck(s)+"."}}
A.b9.prototype={
i(a){return"Stack Overflow"},
gU(){return null},
$iq:1}
A.cN.prototype={
i(a){return"Exception: "+this.a}}
A.cm.prototype={
i(a){var s=this.a,r=""!==s?"FormatException: "+s:"FormatException",q=this.b
if(q.length>78)q=B.b.F(q,0,75)+"..."
return r+"\n"+q}}
A.d.prototype={
H(a,b){var s
A.J(this).h("D(d.E)").a(b)
for(s=this.gq(this);s.j();)if(b.$1(s.gk()))return!0
return!1},
gm(a){var s,r=this.gq(this)
for(s=0;r.j();)++s
return s},
C(a,b){A.ea(b,"index")},
i(a){return A.fr(this,"(",")")}}
A.b_.prototype={
i(a){return"MapEntry("+A.p(this.a)+": "+A.p(this.b)+")"}}
A.B.prototype={
gp(a){return A.h.prototype.gp.call(this,0)},
i(a){return"null"}}
A.h.prototype={$ih:1,
D(a,b){return this===b},
gp(a){return A.b5(this)},
i(a){return"Instance of '"+A.bZ(this)+"'"},
gt(a){return A.i3(this)},
toString(){return this.i(this)}}
A.ch.prototype={
i(a){return""},
$iU:1}
A.c2.prototype={
gm(a){return this.a.length},
i(a){var s=this.a
return s.charCodeAt(0)==0?s:s}}
A.cp.prototype={
$2(a,b){var s=t.g
this.a.ad(new A.cn(s.a(a)),new A.co(s.a(b)),t.X)},
$S:14}
A.cn.prototype={
$1(a){var s=this.a
s.call(s,a)
return a},
$S:15}
A.co.prototype={
$2(a,b){var s=A.hm(A.aA(a),t.l.a(b)),r=this.a
r.call(r,s)
return s},
$S:16}
A.bM.prototype={
A(a,b){var s,r,q,p,o,n,m=A.z(b).split(" ")
for(s=this.a,r=0;q=m.length,r+q<=s.length;++r){p=!0
o=0
for(;;){if(!(o<q&&p))break
n=r+o
if(!(n<s.length))return A.m(s,n)
n=s[n]
if(!(o<q))return A.m(m,o)
p=A.e7(n,m[o]);++o}if(p)return!0}return!1}}
A.cs.prototype={
$1(a){return A.z(a).length!==0},
$S:1}
A.N.prototype={}
A.cD.prototype={
$1(a){var s
A.z(a)
s=!0
if(!B.ft.A(0,a))if(A.fy(a,null)==null){s=A.T("^\\d+(k|km|min|mins)$",!0,!1)
s=s.b.test(a)||B.a.H(this.a,new A.cC(a))}return s},
$S:1}
A.cC.prototype={
$1(a){return A.e7(this.a,A.z(a))},
$S:1}
A.cy.prototype={
T(a){return this.aF(a)},
aF(a){var s=0,r=A.by(t.w),q,p,o,n,m,l
var $async$T=A.bz(function(b,c){if(b===1)return A.bt(c,r)
for(;;)switch(s){case 0:if(A.eN(a).length===0){q=B.e
s=1
break}p=A.ef(a)
o=A.e3(a)
if(o==null)o=A.fG(a,p)
if(o!=null){q=A.ed(o)
s=1
break}n=A.e4(A.ds(a,p),t.N)
m=n==null?null:new A.v(n,20,"everyday_rule",0.8,!1)
if(m!=null){q=m
s=1
break}l=B.A.l(0,p)
if(l!=null){q=A.ed(l)
s=1
break}q=B.e
s=1
break
case 1:return A.bu(q,r)}})
return A.bv($async$T,r)},
a4(a,b){return this.b0(a,t.a.a(b))},
b0(a,b){var s=0,r=A.by(t.w),q
var $async$a4=A.bz(function(c,d){if(c===1)return A.bt(d,r)
for(;;)switch(s){case 0:q=new A.v(B.a.bb(A.fD(a),new A.cz(b)),20,"another_step",0.7,!1)
s=1
break
case 1:return A.bu(q,r)}})
return A.bv($async$a4,r)},
ac(a,b){return this.b9(a,b)},
b9(a,b){var s=0,r=A.by(t.w),q
var $async$ac=A.bz(function(c,d){if(c===1)return A.bt(d,r)
for(;;)switch(s){case 0:q=new A.v(A.fE(a),10,"micro_action",0.6,!1)
s=1
break
case 1:return A.bu(q,r)}})
return A.bv($async$ac,r)}}
A.cz.prototype={
$2(a,b){var s
A.z(a)
A.z(b)
s=this.a
return B.a.aE(s,b)<B.a.aE(s,a)?b:a},
$S:17}
A.cl.prototype={
$1(a){var s=this.a
return B.a.a6(A.u(A.z(a).split(" + "),t.s),s.ga5(s))},
$S:1}
A.a.prototype={}
A.cA.prototype={
$1(a){var s=this.a
return B.a.a6(t.B.a(a).a,s.ga5(s))},
$S:18}
A.cB.prototype={
$1(a){return B.b.E(this.a,A.z(a))},
$S:1}
A.F.prototype={
aR(){return"TaskCategory."+this.b}}
A.v.prototype={}
A.dk.prototype={
$1(a){var s=0,r=A.by(t.N),q,p=this
var $async$$1=A.bz(function(b,c){if(b===1)return A.bt(c,r)
for(;;)switch(s){case 0:s=3
return A.dF(p.a.T(a),$async$$1)
case 3:q=c.a
s=1
break
case 1:return A.bu(q,r)}})
return A.bv($async$$1,r)},
$S:19}
A.df.prototype={
$2(a,b){var s=0,r=A.by(t.N),q,p=this,o,n
var $async$$2=A.bz(function(c,d){if(c===1)return A.bt(d,r)
for(;;)switch(s){case 0:o=A.u([],t.s)
n=J.ab(t.a.b(b)?b:new A.aK(b,A.I(b).h("aK<1,e>")))
while(n.j())o.push(n.gk())
s=3
return A.dF(p.a.a4(a,o),$async$$2)
case 3:q=d.a
s=1
break
case 1:return A.bu(q,r)}})
return A.bv($async$$2,r)},
$S:20}
A.dl.prototype={
$2(a,b){var s=0,r=A.by(t.N),q,p=this
var $async$$2=A.bz(function(c,d){if(c===1)return A.bt(d,r)
for(;;)switch(s){case 0:s=3
return A.dF(p.a.ac(b,a),$async$$2)
case 3:q=d.a
s=1
break
case 1:return A.bu(q,r)}})
return A.bv($async$$2,r)},
$S:21}
A.dg.prototype={
$1(a){return A.dt(this.a.$1(A.z(a)),t.N)},
$S:22}
A.dh.prototype={
$2(a,b){return A.dt(this.a.$2(A.z(a),t.c.a(b)),t.N)},
$S:23}
A.di.prototype={
$2(a,b){return A.dt(this.a.$2(A.z(a),A.z(b)),t.N)},
$S:24}
A.dj.prototype={
$1(a){return A.z(a)===B.a.gb8(B.d)},
$S:1};(function aliases(){var s=J.a2.prototype
s.aH=s.i})();(function installTearOffs(){var s=hunkHelpers._static_1,r=hunkHelpers._static_0,q=hunkHelpers._instance_1i
s(A,"hU","fR",2)
s(A,"hV","fS",2)
s(A,"hW","fT",2)
r(A,"eJ","hP",0)
q(A.bM.prototype,"ga5","A",1)})();(function inheritance(){var s=hunkHelpers.mixin,r=hunkHelpers.inherit,q=hunkHelpers.inheritMany
r(A.h,null)
q(A.h,[A.dw,J.j,A.b8,J.aI,A.d,A.aJ,A.q,A.cx,A.aY,A.a0,A.E,A.a5,A.aL,A.ag,A.a3,A.cE,A.cv,A.aP,A.bm,A.a1,A.aZ,A.ct,A.aW,A.aT,A.bg,A.c8,A.c3,A.cg,A.Q,A.cc,A.ci,A.d_,A.c9,A.ai,A.P,A.af,A.C,A.ca,A.ce,A.cG,A.cd,A.bf,A.l,A.cM,A.b9,A.cN,A.cm,A.b_,A.B,A.ch,A.c2,A.bM,A.N,A.cy,A.a,A.v])
q(J.j,[J.bJ,J.aR,J.t,J.ar,J.as,J.aS,J.ae])
q(J.t,[J.a2,J.r,A.au,A.b2])
q(J.a2,[J.bY,J.aw,J.M])
r(J.bI,A.b8)
r(J.cq,J.r)
q(J.aS,[J.aQ,J.bK])
q(A.d,[A.ax,A.aO,A.R,A.bd,A.c7,A.cf,A.a6])
r(A.bs,A.ax)
r(A.bc,A.bs)
r(A.aK,A.bc)
q(A.q,[A.bN,A.Z,A.bL,A.c6,A.c0,A.cb,A.bC,A.W,A.bb,A.c5,A.ba,A.bG])
r(A.az,A.a5)
r(A.b,A.az)
q(A.aL,[A.ac,A.Y])
q(A.a3,[A.aM,A.bl])
r(A.aN,A.aM)
r(A.b4,A.Z)
q(A.a1,[A.bE,A.bF,A.c4,A.db,A.dd,A.cJ,A.cI,A.d3,A.cW,A.cn,A.cs,A.cD,A.cC,A.cl,A.cA,A.cB,A.dk,A.dg,A.dj])
q(A.c4,[A.c1,A.aq])
r(A.aV,A.aZ)
r(A.aX,A.aO)
r(A.aU,A.aV)
q(A.bF,[A.dc,A.d4,A.d6,A.cX,A.cu,A.cp,A.co,A.cz,A.df,A.dl,A.dh,A.di])
q(A.b2,[A.bP,A.av])
q(A.av,[A.bh,A.bj])
r(A.bi,A.bh)
r(A.b0,A.bi)
r(A.bk,A.bj)
r(A.b1,A.bk)
q(A.b0,[A.bQ,A.bR])
q(A.b1,[A.bS,A.bT,A.bU,A.bV,A.bW,A.b3,A.bX])
r(A.bn,A.cb)
q(A.bE,[A.cK,A.cL,A.d0,A.cO,A.cS,A.cR,A.cQ,A.cP,A.cV,A.cU,A.cT,A.cH,A.d5])
r(A.be,A.bl)
q(A.W,[A.b6,A.bH])
r(A.F,A.cM)
s(A.bs,A.l)
s(A.bh,A.l)
s(A.bi,A.E)
s(A.bj,A.l)
s(A.bk,A.E)})()
var v={G:typeof self!="undefined"?self:globalThis,typeUniverse:{eC:new Map(),tR:{},eT:{},tPV:{},sEA:[]},mangledGlobalNames:{c:"int",o:"double",ap:"num",e:"String",D:"bool",B:"Null",i:"List",h:"Object",iq:"Map",n:"JSObject"},mangledNames:{},types:["~()","D(e)","~(~())","B(@)","B()","@(@)","@(@,e)","@(e)","B(~())","~(@)","B(@,U)","~(c,@)","B(h,U)","~(h?,h?)","B(M,M)","h?(h?)","h(h,U)","e(e,e)","D(a)","G<e>(e)","G<e>(e,r<h?>)","G<e>(e,e)","n(e)","n(e,r<h?>)","n(e,e)"],interceptorsByTag:null,leafTags:null,arrayRti:Symbol("$ti"),rttc:{"2;":(a,b)=>c=>c instanceof A.b&&a.b(c.a)&&b.b(c.b)}}
A.h8(v.typeUniverse,JSON.parse('{"M":"a2","bY":"a2","aw":"a2","ir":"au","r":{"i":["1"],"t":[],"j":[],"n":[],"d":["1"]},"bJ":{"j":[],"D":[],"k":[]},"aR":{"j":[],"k":[]},"t":{"j":[],"n":[]},"a2":{"t":[],"j":[],"n":[]},"ar":{"j":[]},"as":{"j":[]},"bI":{"b8":[]},"cq":{"r":["1"],"i":["1"],"t":[],"j":[],"n":[],"d":["1"]},"aI":{"y":["1"]},"aS":{"o":[],"ap":[],"j":[]},"aQ":{"o":[],"c":[],"ap":[],"j":[],"k":[]},"bK":{"o":[],"ap":[],"j":[],"k":[]},"ae":{"e":[],"j":[],"cw":[],"k":[]},"ax":{"d":["2"]},"aJ":{"y":["2"]},"bc":{"l":["2"],"i":["2"],"ax":["1","2"],"d":["2"]},"aK":{"bc":["1","2"],"l":["2"],"i":["2"],"ax":["1","2"],"d":["2"],"l.E":"2","d.E":"2"},"bN":{"q":[]},"aO":{"d":["1"]},"aY":{"y":["1"]},"R":{"d":["1"],"d.E":"1"},"a0":{"y":["1"]},"b":{"az":[],"a5":[]},"ac":{"aL":["1","2"]},"bd":{"d":["1"],"d.E":"1"},"ag":{"y":["1"]},"Y":{"aL":["1","2"]},"aM":{"a3":["1"],"d":["1"]},"aN":{"aM":["1"],"a3":["1"],"d":["1"]},"b4":{"Z":[],"q":[]},"bL":{"q":[]},"c6":{"q":[]},"bm":{"U":[]},"a1":{"ad":[]},"bE":{"ad":[]},"bF":{"ad":[]},"c4":{"ad":[]},"c1":{"ad":[]},"aq":{"ad":[]},"c0":{"q":[]},"aV":{"aZ":["1","2"]},"aX":{"aO":["1"],"d":["1"],"d.E":"1"},"aW":{"y":["1"]},"aU":{"aV":["1","2"],"aZ":["1","2"]},"az":{"a5":[]},"aT":{"fA":[],"cw":[]},"bg":{"b7":[],"at":[]},"c7":{"d":["b7"],"d.E":"b7"},"c8":{"y":["b7"]},"c3":{"at":[]},"cf":{"d":["at"],"d.E":"at"},"cg":{"y":["at"]},"au":{"t":[],"j":[],"n":[],"k":[]},"b2":{"t":[],"j":[],"n":[]},"bP":{"t":[],"j":[],"n":[],"k":[]},"av":{"H":["1"],"t":[],"j":[],"n":[]},"b0":{"l":["o"],"i":["o"],"H":["o"],"t":[],"j":[],"n":[],"d":["o"],"E":["o"]},"b1":{"l":["c"],"i":["c"],"H":["c"],"t":[],"j":[],"n":[],"d":["c"],"E":["c"]},"bQ":{"l":["o"],"i":["o"],"H":["o"],"t":[],"j":[],"n":[],"d":["o"],"E":["o"],"k":[],"l.E":"o"},"bR":{"l":["o"],"i":["o"],"H":["o"],"t":[],"j":[],"n":[],"d":["o"],"E":["o"],"k":[],"l.E":"o"},"bS":{"l":["c"],"i":["c"],"H":["c"],"t":[],"j":[],"n":[],"d":["c"],"E":["c"],"k":[],"l.E":"c"},"bT":{"l":["c"],"i":["c"],"H":["c"],"t":[],"j":[],"n":[],"d":["c"],"E":["c"],"k":[],"l.E":"c"},"bU":{"l":["c"],"i":["c"],"H":["c"],"t":[],"j":[],"n":[],"d":["c"],"E":["c"],"k":[],"l.E":"c"},"bV":{"l":["c"],"i":["c"],"H":["c"],"t":[],"j":[],"n":[],"d":["c"],"E":["c"],"k":[],"l.E":"c"},"bW":{"l":["c"],"i":["c"],"H":["c"],"t":[],"j":[],"n":[],"d":["c"],"E":["c"],"k":[],"l.E":"c"},"b3":{"l":["c"],"i":["c"],"H":["c"],"t":[],"j":[],"n":[],"d":["c"],"E":["c"],"k":[],"l.E":"c"},"bX":{"l":["c"],"i":["c"],"H":["c"],"t":[],"j":[],"n":[],"d":["c"],"E":["c"],"k":[],"l.E":"c"},"cb":{"q":[]},"bn":{"Z":[],"q":[]},"ai":{"y":["1"]},"a6":{"d":["1"],"d.E":"1"},"P":{"q":[]},"C":{"G":["1"]},"be":{"a3":["1"],"d":["1"]},"bf":{"y":["1"]},"a3":{"d":["1"]},"bl":{"a3":["1"],"d":["1"]},"o":{"ap":[]},"c":{"ap":[]},"i":{"d":["1"]},"b7":{"at":[]},"e":{"cw":[]},"bC":{"q":[]},"Z":{"q":[]},"W":{"q":[]},"b6":{"q":[]},"bH":{"q":[]},"bb":{"q":[]},"c5":{"q":[]},"ba":{"q":[]},"bG":{"q":[]},"b9":{"q":[]},"ch":{"U":[]},"fq":{"i":["c"],"d":["c"]},"fP":{"i":["c"],"d":["c"]},"fO":{"i":["c"],"d":["c"]},"fo":{"i":["c"],"d":["c"]},"fM":{"i":["c"],"d":["c"]},"fp":{"i":["c"],"d":["c"]},"fN":{"i":["c"],"d":["c"]},"fl":{"i":["o"],"d":["o"]},"fm":{"i":["o"],"d":["o"]}}'))
A.h7(v.typeUniverse,JSON.parse('{"bs":2,"av":1,"bl":1}'))
var u={c:"Error handler must accept one Object or one Object and a StackTrace as arguments, and return a value of the returned future's type",i:"Write down one thing that needs to happen.",h:"Write down the first sentence you want to say."}
var t=(function rtii(){var s=A.a8
return{n:s("P"),Q:s("q"),Z:s("ad"),q:s("j"),V:s("d<@>"),f:s("r<h>"),A:s("r<+(i<e>,e)>"),k:s("r<a>"),s:s("r<e>"),b:s("r<@>"),c:s("r<h?>"),T:s("aR"),m:s("n"),g:s("M"),p:s("H<@>"),e:s("t"),a:s("i<e>"),j:s("i<@>"),P:s("B"),K:s("h"),L:s("is"),d:s("+()"),h:s("+(i<e>,e)"),r:s("b7"),l:s("U"),w:s("v"),B:s("a"),N:s("e"),R:s("k"),t:s("Z"),D:s("aw"),U:s("R<e>"),_:s("C<@>"),E:s("a6<e>"),y:s("D"),x:s("D(h)"),G:s("D(e)"),i:s("o"),z:s("@"),O:s("@()"),v:s("@(h)"),C:s("@(h,U)"),S:s("c"),W:s("G<B>?"),J:s("n?"),X:s("h?"),Y:s("e?"),F:s("af<@,@>?"),c8:s("cd?"),u:s("D?"),I:s("o?"),a3:s("c?"),ae:s("ap?"),H:s("ap"),o:s("~"),M:s("~()"),aS:s("~(c,@)")}})();(function constants(){var s=hunkHelpers.makeConstList
B.J=J.j.prototype
B.a=J.r.prototype
B.c=J.aQ.prototype
B.K=J.aS.prototype
B.b=J.ae.prototype
B.L=J.M.prototype
B.M=J.t.prototype
B.B=J.bY.prototype
B.u=J.aw.prototype
B.w=function getTagFallback(o) {
  var s = Object.prototype.toString.call(o);
  return s.substring(8, s.length - 1);
}
B.C=function() {
  var toStringFunction = Object.prototype.toString;
  function getTag(o) {
    var s = toStringFunction.call(o);
    return s.substring(8, s.length - 1);
  }
  function getUnknownTag(object, tag) {
    if (/^HTML[A-Z].*Element$/.test(tag)) {
      var name = toStringFunction.call(object);
      if (name == "[object Object]") return null;
      return "HTMLElement";
    }
  }
  function getUnknownTagGenericBrowser(object, tag) {
    if (object instanceof HTMLElement) return "HTMLElement";
    return getUnknownTag(object, tag);
  }
  function prototypeForTag(tag) {
    if (typeof window == "undefined") return null;
    if (typeof window[tag] == "undefined") return null;
    var constructor = window[tag];
    if (typeof constructor != "function") return null;
    return constructor.prototype;
  }
  function discriminator(tag) { return null; }
  var isBrowser = typeof HTMLElement == "function";
  return {
    getTag: getTag,
    getUnknownTag: isBrowser ? getUnknownTagGenericBrowser : getUnknownTag,
    prototypeForTag: prototypeForTag,
    discriminator: discriminator };
}
B.H=function(getTagFallback) {
  return function(hooks) {
    if (typeof navigator != "object") return hooks;
    var userAgent = navigator.userAgent;
    if (typeof userAgent != "string") return hooks;
    if (userAgent.indexOf("DumpRenderTree") >= 0) return hooks;
    if (userAgent.indexOf("Chrome") >= 0) {
      function confirm(p) {
        return typeof window == "object" && window[p] && window[p].name == p;
      }
      if (confirm("Window") && confirm("HTMLElement")) return hooks;
    }
    hooks.getTag = getTagFallback;
  };
}
B.D=function(hooks) {
  if (typeof dartExperimentalFixupGetTag != "function") return hooks;
  hooks.getTag = dartExperimentalFixupGetTag(hooks.getTag);
}
B.G=function(hooks) {
  if (typeof navigator != "object") return hooks;
  var userAgent = navigator.userAgent;
  if (typeof userAgent != "string") return hooks;
  if (userAgent.indexOf("Firefox") == -1) return hooks;
  var getTag = hooks.getTag;
  var quickMap = {
    "BeforeUnloadEvent": "Event",
    "DataTransfer": "Clipboard",
    "GeoGeolocation": "Geolocation",
    "Location": "!Location",
    "WorkerMessageEvent": "MessageEvent",
    "XMLDocument": "!Document"};
  function getTagFirefox(o) {
    var tag = getTag(o);
    return quickMap[tag] || tag;
  }
  hooks.getTag = getTagFirefox;
}
B.F=function(hooks) {
  if (typeof navigator != "object") return hooks;
  var userAgent = navigator.userAgent;
  if (typeof userAgent != "string") return hooks;
  if (userAgent.indexOf("Trident/") == -1) return hooks;
  var getTag = hooks.getTag;
  var quickMap = {
    "BeforeUnloadEvent": "Event",
    "DataTransfer": "Clipboard",
    "HTMLDDElement": "HTMLElement",
    "HTMLDTElement": "HTMLElement",
    "HTMLPhraseElement": "HTMLElement",
    "Position": "Geoposition"
  };
  function getTagIE(o) {
    var tag = getTag(o);
    var newTag = quickMap[tag];
    if (newTag) return newTag;
    if (tag == "Object") {
      if (window.DataView && (o instanceof window.DataView)) return "DataView";
    }
    return tag;
  }
  function prototypeForTagIE(tag) {
    var constructor = window[tag];
    if (constructor == null) return null;
    return constructor.prototype;
  }
  hooks.getTag = getTagIE;
  hooks.prototypeForTag = prototypeForTagIE;
}
B.E=function(hooks) {
  var getTag = hooks.getTag;
  var prototypeForTag = hooks.prototypeForTag;
  function getTagFixed(o) {
    var tag = getTag(o);
    if (tag == "Document") {
      if (!!o.xmlVersion) return "!Document";
      return "!HTMLDocument";
    }
    return tag;
  }
  function prototypeForTagFixed(tag) {
    if (tag == "Document") return null;
    return prototypeForTag(tag);
  }
  hooks.getTag = getTagFixed;
  hooks.prototypeForTag = prototypeForTagFixed;
}
B.v=function(hooks) { return hooks; }

B.i=new A.cx()
B.j=new A.cG()
B.I=new A.ch()
B.dM=s(["work","project","task"],t.s)
B.eF=new A.b(B.dM,"Open the first file you need.")
B.bS=s(["plan","list","goal","schedule","prepare"],t.s)
B.eo=new A.b(B.bS,u.i)
B.bH=s(["everything","life","adult"],t.s)
B.ee=new A.b(B.bH,"Write down one thing on your mind.")
B.U=s([B.eF,B.eo,B.ee],t.A)
B.X=s(["Get one thing you need for this.","Go to where you will do this.","Write down the very first thing to do.","Clear a small space to start."],t.s)
B.Y=s(["think about","consider","reflect on","plan out","figure out","decide","brainstorm","ponder","contemplate","visualize","imagine"],t.s)
B.bC=s(["ed","ing"],t.s)
B.bG=s([],t.k)
B.cy=s([" and then "," then ",", then ",". Then ",". Next,"," after that "],t.s)
B.d7=s(["s","es","ed","ing"],t.s)
B.d=s(["Stand up from where you are.","Put your phone down for a moment.","Take one deep breath.","Count slowly to three."],t.s)
B.ap=s(["stop by","return + work","back to work"],t.s)
B.fe=new A.b(B.ap,"Put on your shoes.")
B.bp=s(["deadline"],t.s)
B.eW=new A.b(B.bp,"Open the first file you need.")
B.cX=s(["relationship","marriage"],t.s)
B.ei=new A.b(B.cX,u.h)
B.aK=s(["marathon","train for"],t.s)
B.fc=new A.b(B.aK,"Put on your running shoes.")
B.aJ=s(["scroll","social media","screen time","get off + phone","procrastinate","productive","focus","concentrate"],t.s)
B.ev=new A.b(B.aJ,"Put your phone face down.")
B.dL=s(["drink less","alcohol"],t.s)
B.eZ=new A.b(B.dL,"Get a glass of water.")
B.b5=s(["quit job","quit + job","resign"],t.s)
B.eT=new A.b(B.b5,u.h)
B.cf=s(["stop","quit","give up","cut down","fear","scared","afraid"],t.s)
B.f6=new A.b(B.cf,"Take one deep breath.")
B.e0=s(["wake + early","get up early","alarm"],t.s)
B.eH=new A.b(B.e0,"Set one alarm for the morning.")
B.aI=s(["get out + bed","wake","get up","get off + couch","get off + sofa"],t.s)
B.eN=new A.b(B.aI,"Sit up and put your feet on the floor.")
B.ae=s(["make + bed"],t.s)
B.eu=new A.b(B.ae,"Pull up the blanket.")
B.da=s(["sheet","bedding"],t.s)
B.fg=new A.b(B.da,"Take one pillow off the bed.")
B.e4=s(["nap","rest","relax","take a break"],t.s)
B.eQ=new A.b(B.e4,"Sit down somewhere quiet.")
B.ac=s(["go to bed","sleep","bedtime"],t.s)
B.eh=new A.b(B.ac,"Turn off one light.")
B.c4=s(["wash + hair","shower"],t.s)
B.eO=new A.b(B.c4,"Turn on the shower.")
B.a7=s(["bath","bathe","wash + face"],t.s)
B.fr=new A.b(B.a7,"Turn on the tap.")
B.dr=s(["teeth","tooth","floss"],t.s)
B.f1=new A.b(B.dr,"Pick up your toothbrush.")
B.d9=s(["shave"],t.s)
B.f7=new A.b(B.d9,"Pick up your razor.")
B.aF=s(["haircut","hair cut","hairdresser","barber","salon"],t.s)
B.fb=new A.b(B.aF,"Find the number for your hairdresser.")
B.c0=s(["hair"],t.s)
B.ek=new A.b(B.c0,"Pick up your hairbrush.")
B.aQ=s(["get dress","get ready","dress up","party","date night","go on a date","wedding"],t.s)
B.eL=new A.b(B.aQ,"Take out the clothes you will wear.")
B.cq=s(["medicine","medication","pill","vitamin"],t.s)
B.ez=new A.b(B.cq,"Get a glass of water.")
B.dC=s(["drink + water","hydrate"],t.s)
B.eB=new A.b(B.dC,"Get a glass.")
B.cN=s(["pray","prayer"],t.s)
B.eI=new A.b(B.cN,"Go somewhere quiet.")
B.cz=s(["dentist","doctor","clinic","hospital","therapy","therapist","checkup","check up","blood test","vet","physio"],t.s)
B.ef=new A.b(B.cz,"Find the clinic's phone number.")
B.Z=s(["feed","dog food","cat food"],t.s)
B.fk=new A.b(B.Z,"Pick up the food bowl.")
B.aC=s(["water + plant","water + garden","water + flower"],t.s)
B.eV=new A.b(B.aC,"Fill the watering can.")
B.cv=s(["mow","lawn"],t.s)
B.eE=new A.b(B.cv,"Put on your outdoor shoes.")
B.bU=s(["garden","weeding"],t.s)
B.eg=new A.b(B.bU,"Put on your gardening gloves.")
B.dx=s(["wash + car","wash + bike"],t.s)
B.ex=new A.b(B.dx,"Get out a bucket.")
B.az=s(["car service","service + car","mechanic","oil change","fix + car","repair + car"],t.s)
B.fa=new A.b(B.az,"Find the garage's phone number.")
B.b1=s(["bulb"],t.s)
B.eM=new A.b(B.b1,"Get the new light bulb.")
B.bk=s(["computer","laptop"],t.s)
B.fl=new A.b(B.bk,"Turn on your computer.")
B.aM=s(["update + phone","fix + phone","backup","back up","password"],t.s)
B.em=new A.b(B.aM,"Open your settings.")
B.bB=s(["install + app","update + app","download"],t.s)
B.eS=new A.b(B.bB,"Open the app store.")
B.a1=s(["fix","repair","assemble","furniture","shelf"],t.s)
B.fo=new A.b(B.a1,"Get out one tool you need.")
B.c9=s(["iron"],t.s)
B.eC=new A.b(B.c9,"Take out the iron.")
B.bO=s(["fold","clothes","wardrobe","closet"],t.s)
B.f0=new A.b(B.bO,"Pick up one piece of clothing.")
B.ba=s(["chore","housework"],t.s)
B.f2=new A.b(B.ba,"Pick up one thing that's out of place.")
B.dA=s(["unpack","suitcase"],t.s)
B.fd=new A.b(B.dA,"Open your suitcase.")
B.ad=s(["move house","move home","move out","move flat","move apartment"],t.s)
B.eJ=new A.b(B.ad,"Get out one empty box.")
B.cx=s(["go out + eat","go out + dinner","go out + lunch"],t.s)
B.er=new A.b(B.cx,"Put on your shoes.")
B.a9=s(["eat","breakfast","lunch","dinner","supper","snack","diet","fridge"],t.s)
B.ff=new A.b(B.a9,"Open the fridge.")
B.e3=s(["flight","hotel","train ticket","book + train","book + ticket","book + table","reservation"],t.s)
B.en=new A.b(B.e3,"Open the booking site.")
B.dz=s(["trip","travel","vacation","holiday"],t.s)
B.eU=new A.b(B.dz,"Open a map of where you want to go.")
B.dO=s(["wrap"],t.s)
B.f3=new A.b(B.dO,"Get out the wrapping paper.")
B.bV=s(["gift","birthday"],t.s)
B.eY=new A.b(B.bV,"Write down one gift idea.")
B.a8=s(["pick up + kid","pick up + child","pick up + children","drop off"],t.s)
B.f8=new A.b(B.a8,"Pick up your keys.")
B.ah=s(["kid","child","children","baby","son","daughter"],t.s)
B.ed=new A.b(B.ah,"Sit down next to them.")
B.an=s(["apologize","apologise","sorry","break up","conversation","confront","talk","tell","ask","say","speak","speech","present","complaint"],t.s)
B.ep=new A.b(B.an,u.h)
B.aa=s(["invite","make friend","socialize","socialise","thank"],t.s)
B.ey=new A.b(B.aa,"Open your messages.")
B.d1=s(["return"],t.s)
B.fm=new A.b(B.d1,"Find the item you are returning.")
B.e_=s(["parcel","package","post office"],t.s)
B.eq=new A.b(B.e_,"Pick up the parcel.")
B.cG=s(["passport","visa"],t.s)
B.ej=new A.b(B.cG,"Find your passport.")
B.cl=s(["license","licence"],t.s)
B.el=new A.b(B.cl,"Find your license.")
B.c6=s(["insurance"],t.s)
B.eX=new A.b(B.c6,"Find your insurance papers.")
B.cV=s(["receipt","expense"],t.s)
B.eP=new A.b(B.cV,"Pick up one receipt.")
B.dk=s(["subscription"],t.s)
B.fs=new A.b(B.dk,"Open your account page.")
B.bl=s(["contract"],t.s)
B.f9=new A.b(B.bl,"Open the contract.")
B.d8=s(["sell"],t.s)
B.eG=new A.b(B.d8,"Take one photo of it.")
B.cP=s(["print","scan"],t.s)
B.fn=new A.b(B.cP,"Turn on the printer.")
B.d3=s(["ride"],t.s)
B.et=new A.b(B.d3,"Pick up your helmet.")
B.bA=s(["drive","commute"],t.s)
B.eD=new A.b(B.bA,"Pick up your car keys.")
B.N=s(["go out","go outside","go outdoors","get outside","get out","leave + house","leave + home","leave the flat","hang out","meet","visit","errand","pick up","fresh air","go to the","go to a","go to work","go to school","go to college","go to class","go to church","go to office","go to market","go into town","park","beach","cinema"],t.s)
B.fq=new A.b(B.N,"Put on your shoes.")
B.a4=s(["find + apartment","find + flat","find + house","rent + apartment","rent + flat"],t.s)
B.f4=new A.b(B.a4,"Open a property site.")
B.Q=s(["bank","money","debt","loan","rent","bill"],t.s)
B.fp=new A.b(B.Q,"Open your banking app.")
B.cm=s(["linkedin"],t.s)
B.eK=new A.b(B.cm,"Open LinkedIn.")
B.ca=s(["job","career"],t.s)
B.fi=new A.b(B.ca,"Open a job site.")
B.b2=s(["business","startup","podcast"],t.s)
B.fh=new A.b(B.b2,"Write down your idea in one sentence.")
B.aX=s(["bike","bicycle","cycle"],t.s)
B.ew=new A.b(B.aX,"Pick up your helmet.")
B.dK=s(["watch"],t.s)
B.eR=new A.b(B.dK,"Open what you want to watch.")
B.dF=s(["video","vlog","picture"],t.s)
B.es=new A.b(B.dF,"Open your camera.")
B.bo=s(["dance","sing"],t.s)
B.f5=new A.b(B.bo,"Put on one song.")
B.d6=s(["chess","board game","puzzle"],t.s)
B.f_=new A.b(B.d6,"Set up the board.")
B.cg=s(["knit","crochet","sew"],t.s)
B.fj=new A.b(B.cg,"Pick up your needle.")
B.br=s(["decide","decision","choose"],t.s)
B.eA=new A.b(B.br,"Write down your two best options.")
B.e1=s([B.fe,B.eW,B.ei,B.fc,B.ev,B.eZ,B.eT,B.f6,B.eH,B.eN,B.eu,B.fg,B.eQ,B.eh,B.eO,B.fr,B.f1,B.f7,B.fb,B.ek,B.eL,B.ez,B.eB,B.eI,B.ef,B.fk,B.eV,B.eE,B.eg,B.ex,B.fa,B.eM,B.fl,B.em,B.eS,B.fo,B.eC,B.f0,B.f2,B.fd,B.eJ,B.er,B.ff,B.en,B.eU,B.f3,B.eY,B.f8,B.ed,B.ep,B.ey,B.fm,B.eq,B.ej,B.el,B.eX,B.eP,B.fs,B.f9,B.eG,B.fn,B.et,B.eD,B.fq,B.f4,B.fp,B.eK,B.fi,B.fh,B.ew,B.eR,B.es,B.f5,B.f_,B.fj,B.eA],t.A)
B.ea={call:0,cancel:1}
B.e6=new A.ac(B.ea,["Open your phone app.","Find out where to cancel it."],A.a8("ac<e,e>"))
B.eb={"Put on your shoes.":0,"Take out the clothes you will wear.":1,"Pick up your car keys.":2,"Pick up your keys.":3,"Pick up your helmet.":4,"Find the clinic's phone number.":5,"Find the number for your hairdresser.":6,"Sit up and put your feet on the floor.":7,"Turn off one light.":8,"Set one alarm for the morning.":9,"Sit down somewhere quiet.":10,"Turn on the shower.":11,"Turn on the tap.":12,"Pick up your toothbrush.":13,"Get a glass of water.":14,"Open the fridge.":15,"Put your phone face down.":16,"Take one deep breath.":17,"Pull up the blanket.":18,"Get out one tool you need.":19,"Pick up one thing that's out of place.":20,"Pick up five things from the floor.":21,"Put one piece of clothing in the hamper.":22,"Wash one dish.":23,"Put one dish in the sink.":24,"Pick up the trash bag.":25,[u.h]:26,"Write down one gift idea.":27,"Open your phone app.":28,"Open the messaging app.":29,"Open your email.":30,"Open the first file you need.":31,"Open your study material.":32,"Open a blank document.":33,"Open your code editor.":34,"Open your banking app.":35,"Open the document you need to work on.":36,"Open your resume document.":37,[u.i]:38,"Write down one thing on your mind.":39,"Put on your workout clothes.":40,"Put on your running shoes.":41,"Pack your gym bag.":42,"Open your creative tool.":43,"Open the recipe.":44,"Open your shopping list.":45}
B.V=s(["Pick up your keys.","Put on your jacket.","Open the front door."],t.s)
B.dY=s(["Turn on the shower.","Put on your shoes."],t.s)
B.ce=s(["Put on your shoes.","Look up the way there."],t.s)
B.dW=s(["Put on your shoes."],t.s)
B.bL=s(["Put on your shoes.","Check your tyres."],t.s)
B.O=s(["Put on your shoes.","Write down what you want to ask."],t.s)
B.aE=s(["Save a photo of a haircut you like.","Put on your shoes."],t.s)
B.aq=s(["Open the curtains.","Drink some water.","Take the blanket off."],t.s)
B.aD=s(["Put your phone on the charger.","Brush your teeth."],t.s)
B.ak=s(["Put your phone on the charger.","Turn off one light."],t.s)
B.ag=s(["Put your phone in another room.","Close your eyes for a moment."],t.s)
B.x=s(["Get a towel.","Walk to the bathroom."],t.s)
B.T=s(["Walk to the bathroom.","Take the cap off the toothpaste."],t.s)
B.ar=s(["Walk to the kitchen."],t.s)
B.dG=s(["Get out a plate.","Drink some water."],t.s)
B.bQ=s(["Put your phone in another room.","Close one app."],t.s)
B.aO=s(["Drink some water.","Walk to another room."],t.s)
B.am=s(["Put one pillow in its place."],t.s)
B.W=s(["Take a photo of what is broken.","Look up one short video about it."],t.s)
B.dX=s(["Throw away one thing.","Put one cup in the sink.","Get a trash bag."],t.s)
B.bR=s(["Get a trash bag.","Open the window.","Clear one chair."],t.s)
B.aP=s(["Get the laundry basket.","Open the washing machine."],t.s)
B.ch=s(["Turn on the tap.","Put one dish in the sink."],t.s)
B.co=s(["Wipe one surface.","Throw away one thing."],t.s)
B.cA=s(["Get a new trash bag.","Put on your shoes."],t.s)
B.av=s(["Open your messages.","Ask when they have time to talk."],t.s)
B.S=s(["Look at your last messages with them.","Write down one thing they like."],t.s)
B.e5=s(["Find their number.","Write down what you want to say."],t.s)
B.c_=s(['Type just "Hi".',"Read their last message."],t.s)
B.R=s(["Type just the subject line.","Close every other tab."],t.s)
B.dD=s(["Clear one thing off your desk.","Close every tab you don't need."],t.s)
B.as=s(["Get a pen and paper.","Read just the first heading.","Clear your desk."],t.s)
B.cT=s(["Write one bad sentence.","Write just the title."],t.s)
B.a3=s(["Open the last file you changed.","Close every tab you don't need."],t.s)
B.dZ=s(["Find the latest bill.","Write down the amount."],t.s)
B.cB=s(["Get a pen.","Put the papers in one pile."],t.s)
B.ao=s(["Write down your last job title.","Find your old resume."],t.s)
B.ai=s(["Open your calendar.","Get a pen and paper."],t.s)
B.aS=s(["Drink some water.","Pick up one thing that's out of place."],t.s)
B.cC=s(["Fill a water bottle.","Stand up and touch your toes.","Put on one song."],t.s)
B.aG=s(["Fill a water bottle.","Put on your running clothes.","Open the front door."],t.s)
B.aL=s(["Put on your workout clothes.","Fill a water bottle."],t.s)
B.c3=s(["Get a pen and paper.","Make one rough mark."],t.s)
B.a0=s(["Get out one pan.","Wash your hands.","Open the fridge."],t.s)
B.bZ=s(["Write down one thing to buy.","Get your bag."],t.s)
B.e7=new A.ac(B.eb,[B.V,B.dY,B.ce,B.dW,B.bL,B.O,B.aE,B.aq,B.aD,B.ak,B.ag,B.x,B.x,B.T,B.ar,B.dG,B.bQ,B.aO,B.am,B.W,B.dX,B.bR,B.aP,B.ch,B.co,B.cA,B.av,B.S,B.e5,B.c_,B.R,B.dD,B.as,B.cT,B.a3,B.dZ,B.cB,B.ao,B.ai,B.aS,B.cC,B.aG,B.aL,B.c3,B.a0,B.bZ],A.a8("ac<e,i<e>>"))
B.m=new A.F(1,"exercise")
B.l=new A.F(0,"study")
B.p=new A.F(4,"coding")
B.o=new A.F(3,"writing")
B.q=new A.F(5,"communication")
B.n=new A.F(2,"cleaning")
B.r=new A.F(6,"admin")
B.t=new A.F(7,"creative")
B.f=new A.F(8,"personal")
B.au=s(["jog","workout","exercise","gym","yoga","stretch","swim","hike","sport","football","basketball","cricket","tennis","badminton","pushup","push up","situp","sit up","plank","cardio"],t.s)
B.a5=s(["walk","weight","work out"],t.s)
B.d5=s(["run","lift","play"],t.s)
B.iI=new A.N(B.au,B.a5,B.d5)
B.dm=s(["study","revise","revision","learn","exam","quiz","homework","assignment","coursework","lecture","textbook","flashcard","memorize","memorise","thesis","dissertation","math","mathematics","physics","chemistry","biology"],t.s)
B.ax=s(["review","chapter","note","research","practice","practise","history","prepare for","prep for"],t.s)
B.ds=s(["test"],t.s)
B.iJ=new A.N(B.dm,B.ax,B.ds)
B.aR=s(["code","debug","deploy","deployment","refactor","api","backend","frontend","full stack","git","bug","dev","software","repo","unit test","pull request","code review"],t.s)
B.dq=s(["program","develop","development","app","website","commit"],t.s)
B.dt=s(["test","push","build"],t.s)
B.iC=new A.N(B.aR,B.dq,B.dt)
B.aH=s(["write","essay","blog","draft","proofread","journal","diary","novel","fiction","copywriting"],t.s)
B.P=s(["report","paper","article","outline","edit","document","documentation","story"],t.s)
B.cM=s(["post","content","copy"],t.s)
B.iD=new A.N(B.aH,B.P,B.cM)
B.dH=s(["email","reply","respond","message","meeting","follow up","reach out"],t.s)
B.ay=s(["call","text","mail","response","chat","contact","feedback"],t.s)
B.cI=s(["phone"],t.s)
B.iG=new A.N(B.dH,B.ay,B.cI)
B.c1=s(["clean","tidy","declutter","laundry","vacuum","mop","sweep","dish","dishwasher","trash","garbage","throw away","clear out"],t.s)
B.a2=s(["wash","organize","organise","sort","clutter","room","desk","kitchen","bathroom"],t.s)
B.k=s([],t.s)
B.iH=new A.N(B.c1,B.a2,B.k)
B.b4=s(["tax","bill","payment","appointment","insurance","registration","budget","finance","invoice","receipt","renew","renewal","expense","passport"],t.s)
B.at=s(["pay","booking","form","application","bank","license"],t.s)
B.iK=new A.N(B.b4,B.at,B.k)
B.cd=s(["design","draw","sketch","paint","music","song","compose","video","film","photo","photography","craft","animate","animation","guitar","piano"],t.s)
B.y=s(["create"],t.s)
B.iF=new A.N(B.cd,B.y,B.k)
B.aB=s(["meditate","meditation","mindfulness","cook","meal","recipe","grocery","shop","buy","pack","apply","resume","cv","presentation","interview"],t.s)
B.cU=s(["read","book","plan","prepare"],t.s)
B.cu=s(["move"],t.s)
B.iE=new A.N(B.aB,B.cU,B.cu)
B.e8=new A.Y([B.m,B.iI,B.l,B.iJ,B.p,B.iC,B.o,B.iD,B.q,B.iG,B.n,B.iH,B.r,B.iK,B.t,B.iF,B.f,B.iE],A.a8("Y<F,N>"))
B.di=s(["study","math"],t.s)
B.ic=new A.a(B.di,"Open your mathematics notes.","open_material")
B.dj=s(["study","physics"],t.s)
B.hW=new A.a(B.dj,"Open your physics notes.","open_material")
B.dg=s(["study","chemistry"],t.s)
B.ii=new A.a(B.dg,"Open your chemistry notes.","open_material")
B.dh=s(["study","history"],t.s)
B.fR=new A.a(B.dh,"Open your history notes.","open_material")
B.df=s(["study","biology"],t.s)
B.he=new A.a(B.df,"Open your biology notes.","open_material")
B.de=s(["study"],t.s)
B.fV=new A.a(B.de,"Open your study material.","open_material")
B.d2=s(["revise"],t.s)
B.fO=new A.a(B.d2,"Open the material you last studied.","open_material")
B.c2=s(["homework"],t.s)
B.hx=new A.a(B.c2,"Open your homework assignment.","open_material")
B.aW=s(["assignment"],t.s)
B.fS=new A.a(B.aW,"Open the assignment instructions.","open_material")
B.bJ=s(["exam","prepare"],t.s)
B.hN=new A.a(B.bJ,"Open your exam notes.","open_material")
B.bI=s(["exam"],t.s)
B.fK=new A.a(B.bI,"Open the material for your exam.","open_material")
B.cj=s(["learn"],t.s)
B.ie=new A.a(B.cj,"Open the learning material.","open_material")
B.ck=s(["lecture"],t.s)
B.h9=new A.a(B.ck,"Open the lecture notes.","open_material")
B.b9=s(["chapter"],t.s)
B.hl=new A.a(B.b9,"Open the chapter you need to read.","open_material")
B.bN=s(["flashcard"],t.s)
B.hH=new A.a(B.bN,"Open your flashcards.","open_material")
B.d_=s(["research"],t.s)
B.hb=new A.a(B.d_,"Open your research document.","open_material")
B.dv=s(["thesis"],t.s)
B.i0=new A.a(B.dv,"Open your thesis document.","open_material")
B.aw=s([B.ic,B.hW,B.ii,B.fR,B.he,B.fV,B.fO,B.hx,B.fS,B.hN,B.fK,B.ie,B.h9,B.hl,B.hH,B.hb,B.i0],t.k)
B.d4=s(["run"],t.s)
B.hO=new A.a(B.d4,"Put on your running shoes.","prepare_gear")
B.cb=s(["jog"],t.s)
B.i3=new A.a(B.cb,"Put on your running shoes.","prepare_gear")
B.dN=s(["workout"],t.s)
B.hJ=new A.a(B.dN,"Put on your workout clothes.","prepare_gear")
B.bY=s(["gym"],t.s)
B.hP=new A.a(B.bY,"Pack your gym bag.","prepare_gear")
B.e2=s(["yoga"],t.s)
B.h7=new A.a(B.e2,"Lay out your yoga mat.","prepare_gear")
B.dd=s(["stretch"],t.s)
B.hk=new A.a(B.dd,"Stand up and touch your toes.","micro_action")
B.dI=s(["walk"],t.s)
B.ih=new A.a(B.dI,"Put on your shoes.","prepare_gear")
B.dl=s(["swim"],t.s)
B.h5=new A.a(B.dl,"Pack your swim bag.","prepare_gear")
B.cR=s(["pushup"],t.s)
B.hs=new A.a(B.cR,"Get into pushup position.","micro_action")
B.aA=s(["push up"],t.s)
B.fF=new A.a(B.aA,"Get into pushup position.","micro_action")
B.cL=s(["plank"],t.s)
B.hV=new A.a(B.cL,"Get into plank position.","micro_action")
B.bK=s(["exercise"],t.s)
B.ht=new A.a(B.bK,"Put on your workout clothes.","prepare_gear")
B.al=s([B.hO,B.i3,B.hJ,B.hP,B.h7,B.hk,B.ih,B.h5,B.hs,B.fF,B.hV,B.ht],t.k)
B.cn=s(["litter"],t.s)
B.h2=new A.a(B.cn,"Pick up the litter scoop.","prepare_gear")
B.bc=s(["clean","bathroom"],t.s)
B.fT=new A.a(B.bc,"Pick up a cloth.","prepare_gear")
B.dJ=s(["wash","bathroom"],t.s)
B.hr=new A.a(B.dJ,"Pick up a cloth.","prepare_gear")
B.be=s(["clean","fridge"],t.s)
B.hm=new A.a(B.be,"Take one thing out of the fridge.","micro_action")
B.dy=s(["trash"],t.s)
B.hG=new A.a(B.dy,"Pick up the trash bag.","prepare_gear")
B.bT=s(["garbage"],t.s)
B.ig=new A.a(B.bT,"Pick up the trash bag.","prepare_gear")
B.bg=s(["clean","room"],t.s)
B.hh=new A.a(B.bg,"Pick up five things from the floor.","micro_action")
B.bd=s(["clean","desk"],t.s)
B.id=new A.a(B.bd,"Remove one item from your desk.","micro_action")
B.bf=s(["clean","kitchen"],t.s)
B.ib=new A.a(B.bf,"Put one dish in the sink.","micro_action")
B.ci=s(["laundry"],t.s)
B.fX=new A.a(B.ci,"Put one piece of clothing in the hamper.","micro_action")
B.bv=s(["dishes"],t.s)
B.fU=new A.a(B.bv,"Wash one dish.","micro_action")
B.cD=s(["organize"],t.s)
B.i6=new A.a(B.cD,"Pick up one item and put it where it belongs.","micro_action")
B.bs=s(["declutter"],t.s)
B.hL=new A.a(B.bs,"Find one thing you don't need anymore.","micro_action")
B.dB=s(["vacuum"],t.s)
B.hM=new A.a(B.dB,"Take out the vacuum cleaner.","prepare_gear")
B.dw=s(["tidy"],t.s)
B.ik=new A.a(B.dw,"Pick up three things and put them away.","micro_action")
B.bb=s(["clean"],t.s)
B.ip=new A.a(B.bb,"Pick up one thing that's out of place.","micro_action")
B.ab=s([B.h2,B.fT,B.hr,B.hm,B.hG,B.ig,B.hh,B.id,B.ib,B.fX,B.fU,B.i6,B.hL,B.hM,B.ik,B.ip],t.k)
B.c5=s(["unit test"],t.s)
B.fP=new A.a(B.c5,"Open the test file.","open_tool")
B.b6=s(["pull request"],t.s)
B.hX=new A.a(B.b6,"Open the pull request.","open_tool")
B.bi=s(["code","learn"],t.s)
B.hT=new A.a(B.bi,"Open your code editor.","open_tool")
B.b0=s(["build","app"],t.s)
B.h6=new A.a(B.b0,"Open the project in your code editor.","open_tool")
B.bM=s(["fix","bug"],t.s)
B.hu=new A.a(B.bM,"Open the file containing the bug.","open_tool")
B.bq=s(["debug"],t.s)
B.i_=new A.a(B.bq,"Open the file with the issue.","open_tool")
B.bt=s(["deploy"],t.s)
B.fE=new A.a(B.bt,"Open your terminal.","open_tool")
B.cW=s(["refactor"],t.s)
B.fL=new A.a(B.cW,"Open the file you want to refactor.","open_tool")
B.bj=s(["commit"],t.s)
B.hp=new A.a(B.bj,"Open your terminal and type git status.","open_tool")
B.bh=s(["code"],t.s)
B.hc=new A.a(B.bh,"Open your code editor.","open_tool")
B.cQ=s(["program"],t.s)
B.ia=new A.a(B.cQ,"Open your code editor.","open_tool")
B.cS=s([B.fP,B.hX,B.hT,B.h6,B.hu,B.i_,B.fE,B.fL,B.hp,B.hc,B.ia],t.k)
B.dU=s(["write","report"],t.s)
B.hU=new A.a(B.dU,"Open the report document.","open_document")
B.dT=s(["write","essay"],t.s)
B.hq=new A.a(B.dT,"Open a blank document.","open_document")
B.dQ=s(["write","article"],t.s)
B.hz=new A.a(B.dQ,"Open a blank document.","open_document")
B.dV=s(["write","resume"],t.s)
B.fY=new A.a(B.dV,"Open your resume document.","open_document")
B.dR=s(["write","cv"],t.s)
B.hF=new A.a(B.dR,"Open your resume document.","open_document")
B.dS=s(["write","email"],t.s)
B.i8=new A.a(B.dS,"Open your email composer.","open_tool")
B.z=s(["read"],t.s)
B.hw=new A.a(B.z,"Open what you need to read.","open_document")
B.cZ=s(["report"],t.s)
B.hK=new A.a(B.cZ,"Open the report document.","open_document")
B.bx=s(["documentation"],t.s)
B.hB=new A.a(B.bx,"Open the document.","open_document")
B.aZ=s(["blog"],t.s)
B.fD=new A.a(B.aZ,"Open your blog editor.","open_tool")
B.bD=s(["edit"],t.s)
B.fN=new A.a(B.bD,"Open the document you need to edit.","open_document")
B.by=s(["draft"],t.s)
B.hv=new A.a(B.by,"Open a blank document and write the title.","open_document")
B.cc=s(["journal"],t.s)
B.hY=new A.a(B.cc,"Open your journal.","open_document")
B.dP=s(["write"],t.s)
B.fZ=new A.a(B.dP,"Open a blank document.","open_document")
B.bw=s(["document"],t.s)
B.il=new A.a(B.bw,"Open the document.","open_document")
B.aN=s([B.hU,B.hq,B.hz,B.fY,B.hF,B.i8,B.hw,B.hK,B.hB,B.fD,B.fN,B.hv,B.hY,B.fZ,B.il],t.k)
B.bF=s(["email","reply"],t.s)
B.hn=new A.a(B.bF,"Open the email you need to reply to.","open_tool")
B.bE=s(["email"],t.s)
B.fG=new A.a(B.bE,"Open your email.","open_tool")
B.cY=s(["reply"],t.s)
B.hj=new A.a(B.cY,"Open the message you need to reply to.","open_tool")
B.b7=s(["call"],t.s)
B.hd=new A.a(B.b7,"Open your phone app.","open_tool")
B.du=s(["text"],t.s)
B.hE=new A.a(B.du,"Open the messaging app.","open_tool")
B.ct=s(["message"],t.s)
B.ha=new A.a(B.ct,"Open the messaging app.","open_tool")
B.cs=s(["meeting"],t.s)
B.hI=new A.a(B.cs,"Open your calendar.","open_tool")
B.af=s(["follow up"],t.s)
B.hi=new A.a(B.af,"Open the last conversation.","open_tool")
B.a6=s([B.hn,B.fG,B.hj,B.hd,B.hE,B.ha,B.hI,B.hi],t.k)
B.dp=s(["tax"],t.s)
B.hD=new A.a(B.dp,"Open your tax documents.","open_document")
B.aY=s(["bill","pay"],t.s)
B.h4=new A.a(B.aY,"Open your banking app.","open_tool")
B.cH=s(["pay"],t.s)
B.hg=new A.a(B.cH,"Open your banking app.","open_tool")
B.aV=s(["appointment"],t.s)
B.hR=new A.a(B.aV,"Open your calendar.","open_tool")
B.aT=s(["application"],t.s)
B.fW=new A.a(B.aT,"Open the application page.","open_tool")
B.bP=s(["form"],t.s)
B.h1=new A.a(B.bP,"Open the form you need to fill out.","open_document")
B.b_=s(["budget"],t.s)
B.i5=new A.a(B.b_,"Open your budget spreadsheet.","open_document")
B.c8=s(["invoice"],t.s)
B.hZ=new A.a(B.c8,"Open your invoicing tool.","open_tool")
B.a_=s([B.hD,B.h4,B.hg,B.hR,B.fW,B.h1,B.i5,B.hZ],t.k)
B.bX=s(["guitar"],t.s)
B.hy=new A.a(B.bX,"Pick up your guitar.","prepare_gear")
B.cK=s(["piano"],t.s)
B.h0=new A.a(B.cK,"Sit down at your piano.","prepare_gear")
B.bu=s(["design"],t.s)
B.i1=new A.a(B.bu,"Open your design tool.","open_tool")
B.bz=s(["draw"],t.s)
B.h_=new A.a(B.bz,"Pick up your pencil.","prepare_gear")
B.dc=s(["sketch"],t.s)
B.hA=new A.a(B.dc,"Open your sketchbook.","open_material")
B.cF=s(["paint"],t.s)
B.hC=new A.a(B.cF,"Set up your painting supplies.","prepare_gear")
B.cw=s(["music","compose"],t.s)
B.fJ=new A.a(B.cw,"Open your music software.","open_tool")
B.dE=s(["video","edit"],t.s)
B.hS=new A.a(B.dE,"Open your video editor.","open_tool")
B.dn=s(["take","photo"],t.s)
B.fM=new A.a(B.dn,"Open your camera.","open_tool")
B.cJ=s(["photo"],t.s)
B.i4=new A.a(B.cJ,"Open your photo editor.","open_tool")
B.hf=new A.a(B.y,"Open your creative tool.","open_tool")
B.aj=s([B.hy,B.h0,B.i1,B.h_,B.hA,B.hC,B.fJ,B.hS,B.fM,B.i4,B.hf],t.k)
B.cr=s(["meditate"],t.s)
B.fH=new A.a(B.cr,"Sit down and close your eyes.","micro_action")
B.bm=s(["cook"],t.s)
B.i7=new A.a(B.bm,"Open the recipe.","open_material")
B.cp=s(["meal"],t.s)
B.ho=new A.a(B.cp,"Open the recipe.","open_material")
B.fQ=new A.a(B.z,"Pick up the book.","prepare_gear")
B.bW=s(["grocery"],t.s)
B.h3=new A.a(B.bW,"Open your shopping list.","open_material")
B.db=s(["shop"],t.s)
B.i2=new A.a(B.db,"Open your shopping list.","open_material")
B.b3=s(["buy"],t.s)
B.im=new A.a(B.b3,"Open your shopping list.","open_material")
B.cE=s(["pack"],t.s)
B.io=new A.a(B.cE,"Get your bag out.","prepare_gear")
B.d0=s(["resume"],t.s)
B.h8=new A.a(B.d0,"Open your resume document.","open_document")
B.bn=s(["cv"],t.s)
B.ij=new A.a(B.bn,"Open your resume document.","open_document")
B.c7=s(["interview"],t.s)
B.fI=new A.a(B.c7,"Open the job description.","open_material")
B.aU=s(["apply"],t.s)
B.hQ=new A.a(B.aU,"Open the application page.","open_tool")
B.cO=s(["presentation"],t.s)
B.i9=new A.a(B.cO,"Open your presentation software.","open_tool")
B.b8=s([B.fH,B.i7,B.ho,B.fQ,B.h3,B.i2,B.im,B.io,B.h8,B.ij,B.fI,B.hQ,B.i9],t.k)
B.e9=new A.Y([B.l,B.aw,B.m,B.al,B.n,B.ab,B.p,B.cS,B.o,B.aN,B.q,B.a6,B.r,B.a_,B.t,B.aj,B.f,B.b8],A.a8("Y<F,i<a>>"))
B.h=new A.F(9,"unknown")
B.fy=new A.v("Open your study material.",20,"open_material",1,!1)
B.fA=new A.v("Put on your workout clothes.",20,"prepare_gear",1,!1)
B.fz=new A.v("Pick up one thing that's out of place.",20,"micro_action",1,!1)
B.fC=new A.v("Open your code editor.",20,"open_tool",1,!1)
B.fx=new A.v("Open a blank document.",20,"open_document",1,!1)
B.fv=new A.v("Open the app you need to respond in.",20,"open_tool",1,!1)
B.fw=new A.v("Open the document you need to work on.",20,"open_document",1,!1)
B.fu=new A.v("Open your creative tool.",20,"open_tool",1,!1)
B.fB=new A.v("Get the first thing you need.",20,"prepare_gear",1,!1)
B.e=new A.v("Get one thing you need for this.",15,"generic_first_thing",0.5,!1)
B.A=new A.Y([B.l,B.fy,B.m,B.fA,B.n,B.fz,B.p,B.fC,B.o,B.fx,B.q,B.fv,B.r,B.fw,B.t,B.fu,B.f,B.fB,B.h,B.e],A.a8("Y<F,v>"))
B.ec={a:0,an:1,the:2,my:3,some:4,this:5,that:6,i:7,to:8,for:9,in:10,on:11,at:12,do:13,go:14,going:15,get:16,have:17,need:18,want:19,should:20,just:21,start:22,today:23,tomorrow:24,tonight:25,now:26,morning:27,afternoon:28,evening:29,daily:30,every:31,day:32,quick:33,short:34,long:35,outside:36,k:37,km:38,mile:39,miles:40,minute:41,minutes:42,min:43,mins:44}
B.ft=new A.aN(B.ec,45,A.a8("aN<e>"))
B.iq=A.S("il")
B.ir=A.S("im")
B.is=A.S("fl")
B.it=A.S("fm")
B.iu=A.S("fo")
B.iv=A.S("fp")
B.iw=A.S("fq")
B.ix=A.S("h")
B.iy=A.S("fM")
B.iz=A.S("fN")
B.iA=A.S("fO")
B.iB=A.S("fP")})();(function staticFields(){$.cY=null
$.L=A.u([],t.f)
$.e8=null
$.e0=null
$.e_=null
$.eM=null
$.eI=null
$.eP=null
$.d9=null
$.de=null
$.dQ=null
$.cZ=A.u([],A.a8("r<i<h>?>"))
$.aB=null
$.bw=null
$.bx=null
$.dJ=!1
$.w=B.j})();(function lazyInitializers(){var s=hunkHelpers.lazyFinal
s($,"ip","eT",()=>A.da("_$dart_dartClosure"))
s($,"io","dn",()=>A.da("_$dart_dartClosure_dartJSInterop"))
s($,"iH","f4",()=>A.u([new J.bI()],A.a8("r<b8>")))
s($,"iu","eU",()=>A.a_(A.cF({
toString:function(){return"$receiver$"}})))
s($,"iv","eV",()=>A.a_(A.cF({$method$:null,
toString:function(){return"$receiver$"}})))
s($,"iw","eW",()=>A.a_(A.cF(null)))
s($,"ix","eX",()=>A.a_(function(){var $argumentsExpr$="$arguments$"
try{null.$method$($argumentsExpr$)}catch(r){return r.message}}()))
s($,"iA","f_",()=>A.a_(A.cF(void 0)))
s($,"iB","f0",()=>A.a_(function(){var $argumentsExpr$="$arguments$"
try{(void 0).$method$($argumentsExpr$)}catch(r){return r.message}}()))
s($,"iz","eZ",()=>A.a_(A.eg(null)))
s($,"iy","eY",()=>A.a_(function(){try{null.$method$}catch(r){return r.message}}()))
s($,"iD","f2",()=>A.a_(A.eg(void 0)))
s($,"iC","f1",()=>A.a_(function(){try{(void 0).$method$}catch(r){return r.message}}()))
s($,"iE","dX",()=>A.fQ())
s($,"iF","dp",()=>A.dT(B.ix))
s($,"iG","f3",()=>Symbol("jsBoxedDartObjectProperty"))})();(function nativeSupport(){!function(){var s=function(a){var m={}
m[a]=1
return Object.keys(hunkHelpers.convertToFastObject(m))[0]}
v.getIsolateTag=function(a){return s("___dart_"+a+v.isolateTag)}
var r="___dart_isolate_tags_"
var q=Object[r]||(Object[r]=Object.create(null))
var p="_ZxYxX"
for(var o=0;;o++){var n=s(p+"_"+o+"_")
if(!(n in q)){q[n]=1
v.isolateTag=n
break}}v.dispatchPropertyName=v.getIsolateTag("dispatch_record")}()
hunkHelpers.setOrUpdateInterceptorsByTag({ArrayBuffer:A.au,SharedArrayBuffer:A.au,ArrayBufferView:A.b2,DataView:A.bP,Float32Array:A.bQ,Float64Array:A.bR,Int16Array:A.bS,Int32Array:A.bT,Int8Array:A.bU,Uint16Array:A.bV,Uint32Array:A.bW,Uint8ClampedArray:A.b3,CanvasPixelArray:A.b3,Uint8Array:A.bX})
hunkHelpers.setOrUpdateLeafTags({ArrayBuffer:true,SharedArrayBuffer:true,ArrayBufferView:false,DataView:true,Float32Array:true,Float64Array:true,Int16Array:true,Int32Array:true,Int8Array:true,Uint16Array:true,Uint32Array:true,Uint8ClampedArray:true,CanvasPixelArray:true,Uint8Array:false})
A.av.$nativeSuperclassTag="ArrayBufferView"
A.bh.$nativeSuperclassTag="ArrayBufferView"
A.bi.$nativeSuperclassTag="ArrayBufferView"
A.b0.$nativeSuperclassTag="ArrayBufferView"
A.bj.$nativeSuperclassTag="ArrayBufferView"
A.bk.$nativeSuperclassTag="ArrayBufferView"
A.b1.$nativeSuperclassTag="ArrayBufferView"})()
Function.prototype.$1=function(a){return this(a)}
Function.prototype.$2=function(a,b){return this(a,b)}
Function.prototype.$0=function(){return this()}
Function.prototype.$3=function(a,b,c){return this(a,b,c)}
Function.prototype.$4=function(a,b,c,d){return this(a,b,c,d)}
Function.prototype.$5=function(a,b,c,d,e){return this(a,b,c,d,e)}
Function.prototype.$6=function(a,b,c,d,e,f){return this(a,b,c,d,e,f)}
convertAllToFastObject(w)
convertToFastObject($);(function(a){if(typeof document==="undefined"){a(null)
return}if(typeof document.currentScript!="undefined"){a(document.currentScript)
return}var s=document.scripts
function onLoad(b){for(var q=0;q<s.length;++q){s[q].removeEventListener("load",onLoad,false)}a(b.target)}for(var r=0;r<s.length;++r){s[r].addEventListener("load",onLoad,false)}})(function(a){v.currentScript=a
var s=A.ic
if(typeof dartMainRunner==="function"){dartMainRunner(s,[])}else{s([])}})})()