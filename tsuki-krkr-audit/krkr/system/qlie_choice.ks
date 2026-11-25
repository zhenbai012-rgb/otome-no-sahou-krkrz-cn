; Original SelectButton ABMP bank0, 600x50 text and source 60px spacing.
[iscript]
global.QChoice=%[layers:[],hits:[],items:[],file:"",group:0,flavor:"avg",active:false];
if(global.sf.qChoiceSeen===void)global.sf.qChoiceSeen=%[];
global.QChoice.close=function(){
 for(var i=0;i<global.QChoice.layers.count;i++)invalidate global.QChoice.layers[i];
 global.QChoice.layers=[];global.QChoice.hits=[];global.QChoice.active=false;
 if(global.QReader.modal=="choice")global.QReader.modal="";
};
global.QChoice.draw=function(i,state="normal"){
 var q=global.QChoice,d=global.QReaderData.choice[q.flavor],item=q.items[i],visited=(+global.QReader.setting("SelectedColor")) && global.sf.qChoiceSeen[q.file+"#"+q.group+":"+i];
 var parts=d.states[state][visited?1:0],arts=item.arts;
 for(var j=0;j<parts.count;j++){var p=parts[j];global.QReader.place(arts[j],%[x:d.center_x,y:item.y],p);arts[j].absolute=2002020+j;arts[j].visible=q.active;arts[j].hitThreshold=256;}
};
global.QChoice.open=function(file,group,options,flavor="avg"){
 global.QChoice.close();global.QReader.choiceStart();
 var q=global.QChoice,d=global.QReaderData.choice[flavor];q.file=file;q.group=group;q.flavor=flavor;q.items=[];q.active=true;
 global.QReader.modal="choice";
 for(var i=0;i<options.count;i++){
  var y=d.center_y-(options.count-1)*d.step/2+i*d.step,item=%[y:y,arts:[]];q.items.push(item);
  for(var j=0;j<d.states.normal[0].count;j++){var l=new global.Layer(global.kag,global.kag.fore.base);item.arts.push(l);q.layers.push(l);}
  global.QChoice.draw(i);
  var t=global.QReader.textLayer(int(d.center_x+d.text_offset[0]-d.text_size[0]*d.text_anchor[0]/100.0),int(y+d.text_offset[1]-d.text_size[1]*d.text_anchor[1]/100.0),d.text_size[0],d.text_size[1]);
  global.QReader.writeText(t,"",options[i],d.font_size,"center");t.absolute=2002030;t.visible=true;q.layers.push(t);
  var h=new global.QChoiceHit(i,d,y);q.hits.push(h);q.layers.push(h);
 }
};
global.QChoice.pick=function(i){
 var q=global.QChoice,file=q.file,group=q.group;
 global.sf.qChoiceSeen[file+"#"+group+":"+i]=1;global.kag.saveSystemVariables();
 global.QReader.trace("choice","file="+file+" group="+group+" option="+i);
 global.QChoice.close();
 if(typeof global.QRoutes!="undefined"){global.QRoutes.choose(file,group,i);return;}
 global.kag.process("scenario/"+file+".ks","*Qsel"+group+"_"+i);
};
class QChoiceHit extends Layer {
 var index,down=false;
 function QChoiceHit(i,d,y){
  super.Layer(global.kag,global.kag.fore.base);index=i;setImageSize(d.hit_size[0],d.hit_size[1]);setSize(imageWidth,imageHeight);
  setPos(int(d.center_x+d.hit_offset[0]-width*d.hit_anchor[0]/100.0),int(y+d.hit_offset[1]-height*d.hit_anchor[1]/100.0));
  face=global.dfAlpha;fillRect(0,0,width,height,0);hitThreshold=0;absolute=2002040;visible=true;
 }
 function onMouseDown(x,y,b,s){if(b==global.mbLeft){down=true;global.QChoice.draw(index,"pressed");}}
 function onMouseEnter(){global.QChoice.draw(index,"hover");}
 function onMouseLeave(){down=false;global.QChoice.draw(index);}
 function onMouseUp(x,y,b,s){if(b==global.mbLeft && down){down=false;if(x>=0 && y>=0 && x<width && y<height)global.QChoice.pick(index);else global.QChoice.draw(index);}}
}
[endscript]
[return]
