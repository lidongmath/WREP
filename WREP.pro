pro Wrep
;;;;;  


  sc = 4

  fn = 'sample_spectra.csv'
  a = read_csv(fn,count=count, header=header)
  
  num = n_tags(a)
  data = fltarr(num, count)
  for j=0,num-1 do begin
    data[j,*] = a.(j)
  endfor
  
  ref = transpose(data[1:-1, 1:-1])
  n = data[1:-1, 0]
  wl = data[0, 1:-1]

  
  a = size(ref)
  num = a[2]
  length = a[1]

  wave = dblarr(length,num)

  
  for i=0,num-1 do begin
    wave[*,i] = wv_cwt(ref[*,i],'GAUSSIAN',2,/double,start_scale=2^sc, $
      scale=scales, nscale=1,dscale=1,/pad)
  endfor

  rep = fltarr(num)
  
  for i=0,num-1 do begin
    
    CATCH, Error_status
    
    IF Error_status NE 0 THEN BEGIN

      rep[i] = 0;
      continue

    ENDIF
    
    w1 = 680
    w2 = 760
    
    new_wave = wave[w1-400:w2-400,i]
    a = min(abs(new_wave),idx)

    if new_wave[idx] le 0 then begin
      
      rep[i] = idx + abs(new_wave[idx])/(abs(new_wave[idx])+new_wave[idx+1])
        
    endif else begin
      rep[i] = idx - new_wave[idx]/(abs(new_wave[idx-1])+new_wave[idx])     
    endelse
    
    
    
  endfor

  rep = rep + w1

  write_csv, file_dirname(fn)+'\WREP.csv', rep


end
