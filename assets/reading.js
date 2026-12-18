(() => {
  const $ = q => document.querySelector(q);
  const all = q => [...document.querySelectorAll(q)];
  const finder = $('#books'), search = $('#search'), status = $('#count');
  const entries = all('article'), initial = status.textContent;
  const normalize = s => s.normalize('NFKC').toLowerCase().replace(/[\s・、]/g,'');
  const values = entries.map(item => ({
    item, details:item.querySelector('details'),
    terms:normalize(item.querySelector('.volume').textContent),
    headings:[...item.querySelectorAll('.toc a')].map(a=>[a,normalize(a.getAttribute('data-at'))]),
    n:Number(item.dataset.n)
  }));
  let filtering=false, opened=[];
  function match(){
    const q=normalize(search.value);
    if (!filtering && q) opened=values.map(v=>v.details.open);
    const vol=q.match(/^(?:第|v)?0*(\d+)(?:巻)?$/);
    let count=0;
    for(const [index,v] of values.entries()){
      let found=false;
      for(const [a,name] of v.headings){
        const hit=Boolean(q && !vol && name.includes(q));
        a.classList.toggle('found',hit);
        found=found||hit;
      }
      v.item.hidden=q ? !(vol ? v.n===Number(vol[1]) : v.terms.includes(q)||found) : false;
      if (!v.item.hidden) count++;
      if(q) v.details.open=found;
      else if(filtering) v.details.open=opened[index];
    }
    for(const group of all('.part'))group.hidden=!group.querySelector('article:not([hidden])');
    $('.empty').hidden=count>0;
    status.textContent=q ? count+'冊が該当' : initial;
    filtering=Boolean(q);
  }
  function reset(){search.value='';match();search.focus();}
  finder.hidden=false;
  search.addEventListener('input',match);
  $('.empty button').addEventListener('click',reset);
  document.addEventListener('keydown',e=>{
    if(e.key==='/' && !e.ctrlKey && !e.metaKey && !e.altKey && e.target!==search){
      e.preventDefault();search.focus();search.select();
    }
    if(e.key==='Escape' && e.target===search)reset();
  });
  const resume=$('#resume'), first=resume.getAttribute('href'), last=$('#last');
  const key='physics-shelf.last.v1';
  const links=all('article a[data-at]');
  const display=(n,title)=>{
    const article=entries.find(a=>a.dataset.n===n);
    const target=article && [...article.querySelectorAll('[data-at]')].find(a=>a.dataset.at===title);
    resume.href=target ? target.getAttribute('href') : first;
    resume.querySelector('span').textContent=target?'第'+n+'巻を再び開く':'第1巻から読む';
    last.hidden=!target;
    if(target)last.querySelector('span').textContent='前回のリンク　'+article.querySelector('strong').textContent+' ・ '+title;
  };
  function remember(e){
    const a=e.currentTarget;
    const article=a.closest('article')||$('#v06');
    const value=[article.dataset.n,a.dataset.at];
    try{localStorage.setItem(key,JSON.stringify(value));display(...value);}catch{}
  }
  function restore(){
    try{const value=JSON.parse(localStorage.getItem(key));display(...(Array.isArray(value)?value:[]));}catch{}
    if (search.value||filtering)match();
  }
  for (const a of [...links,$('.drawing')])a.addEventListener('click',remember);
  resume.addEventListener('click',()=>{
    if(last.hidden){try{localStorage.setItem(key,JSON.stringify(['1','表紙']));}catch{}}
  });
  last.querySelector('button').addEventListener('click',()=>{
    try{localStorage.removeItem(key);}catch{}
    display();resume.focus();
  });
  window.addEventListener('pageshow', restore);
  window.addEventListener('storage',restore);
  restore();
})();
