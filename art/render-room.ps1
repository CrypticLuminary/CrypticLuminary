Add-Type -AssemblyName System.Drawing
$dir=if($env:RAY_FRAME_DIR){$env:RAY_FRAME_DIR}else{'D:\workspace\ray-room'}
New-Item -ItemType Directory -Path $dir -Force | Out-Null
if(-not $env:RAY_REPOS){$env:RAY_REPOS='40'}
if(-not $env:RAY_FOLLOWERS){$env:RAY_FOLLOWERS='11'}
for($i=0;$i -lt 240;$i++){
 $b=[System.Drawing.Bitmap]::new(800,500);$g=[System.Drawing.Graphics]::FromImage($b)
 $g.SmoothingMode='AntiAlias'
 $g.Clear([System.Drawing.ColorTranslator]::FromHtml('#12182b'))
 $wall=[System.Drawing.Drawing2D.LinearGradientBrush]::new([System.Drawing.Point]::new(0,0),[System.Drawing.Point]::new(800,500),[System.Drawing.ColorTranslator]::FromHtml('#151e36'),[System.Drawing.ColorTranslator]::FromHtml('#28324b'))
 $g.FillRectangle($wall,0,0,800,500)
 function fill($color,$x,$y,$w,$h){$p=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml($color));$g.FillRectangle($p,$x,$y,$w,$h);$p.Dispose()}
 fill '#222c43' 0 379 800 121
 fill '#31374c' 0 367 800 13
 fill '#080f1f' 69 52 270 205
 fill '#35465c' 78 61 252 187
 fill '#111d35' 88 71 232 166
 $moon=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#d5e2c2'));$g.FillEllipse($moon,248,90,35,35);$moon.Dispose()
 $stars=@(@(111,96),@(155,144),@(213,97),@(193,183),@(291,177),@(120,199))
 for($s=0;$s -lt $stars.Count;$s++){
  $brightness=[int](110+105*(0.5+0.5*[Math]::Sin(2*[Math]::PI*$i/40+$s*1.7)))
  $star=[System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb($brightness,147,212,187))
  $g.FillEllipse($star,$stars[$s][0],$stars[$s][1],3,3);$star.Dispose()
 }
 fill '#496273' 195 69 7 169
 fill '#496273' 89 155 230 7
 # A small framed constellation adds detail to the room.
 fill '#0c1425' 714 68 53 72
 fill '#45586a' 719 73 43 62
 fill '#162139' 723 77 35 54
 $constellation=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(130,145,204,190),1)
 $g.DrawLine($constellation,730,91,745,84);$g.DrawLine($constellation,745,84,752,103);$g.DrawLine($constellation,752,103,733,115);$constellation.Dispose()
 fill '#c3e8d4' 729 90 3 3
 fill '#c3e8d4' 744 83 3 3
 fill '#c3e8d4' 751 102 3 3
 fill '#c3e8d4' 732 114 3 3
 fill '#26334a' 405 45 286 202
 fill '#415064' 420 58 256 176
 fill '#101926' 430 68 236 156
 $font=[System.Drawing.Font]::new('Consolas',15,[System.Drawing.FontStyle]::Bold)
 $ink=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#b4efd4'))
 $page=[Math]::Floor($i/80)
 $lines=if($page -eq 0){@("Hi, I'm Prajwal.",'AI and MLOps,','Linux and CI/CD,','model deployment.')}else{@('GitHub activity',("$($env:RAY_REPOS) public repos"),("$($env:RAY_FOLLOWERS) followers"),'Updated daily.')}
 $remaining=if($i -ge 160){1000}else{[Math]::Max(0,(($i % 80)-4)*2)}
 $cursorLine=0; $cursorText=''
 for($line=0;$line -lt $lines.Count;$line++){
  $count=[Math]::Min($lines[$line].Length,$remaining)
  if($count -gt 0){$shown=$lines[$line].Substring(0,$count);$g.DrawString($shown,$font,$ink,443,(79+$line*31));$cursorLine=$line;$cursorText=$shown}
  $remaining-=$count
  if($count -lt $lines[$line].Length){break}
 }
 if(($i % 10) -lt 7){
  $cursorX=443+[int]$g.MeasureString($cursorText,$font,[int]1000,[System.Drawing.StringFormat]::GenericTypographic).Width
  fill '#91f5c3' $cursorX (84+$cursorLine*31) 3 16
 }
 $font.Dispose();$ink.Dispose()
 fill '#526377' 538 235 30 36
 fill '#809393' 500 265 110 7
 fill '#402f37' 330 308 420 18
 fill '#75534b' 315 295 445 16
 fill '#2a2834' 342 324 20 143
 fill '#2a2834' 712 324 20 143
 fill '#1a2334' 432 276 194 15
 for($k=0;$k -lt 11;$k++){fill '#738e9a' (442+$k*16) 279 10 3}
 fill '#b2d8cb' 657 274 22 20
 fill '#d8f0d7' 661 269 17 8
 # A tiny desk plant sways gently in the room.
 fill '#9e7463' 711 281 20 14
 fill '#c39474' 708 278 26 5
 $sway=[int][Math]::Round(2*[Math]::Sin(2*[Math]::PI*$i/40))
 $stem=[System.Drawing.Pen]::new([System.Drawing.ColorTranslator]::FromHtml('#649785'),2)
 $g.DrawLine($stem,721,279,(721+$sway),256)
 $g.DrawLine($stem,721,271,(712+$sway),262)
 $g.DrawLine($stem,721,268,(730+$sway),257);$stem.Dispose()
 $leaves=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#75ba98'))
 $g.FillEllipse($leaves,(705+$sway),256,11,7);$g.FillEllipse($leaves,(725+$sway),251,11,7);$g.FillEllipse($leaves,(716+$sway),248,8,11);$leaves.Dispose()
 # Two soft wisps rise from the cup and fade before the loop repeats.
 for($w=0;$w -lt 2;$w++){
  $phase=(($i+$w*20)%40)/40.0
  $alpha=[int](100*[Math]::Sin([Math]::PI*$phase))
  $steam=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb($alpha,193,232,217),2)
  $sx=669+[int](3*[Math]::Sin(2*[Math]::PI*$phase+$w))
  $sy=266-[int](17*$phase)
  $g.DrawLine($steam,$sx,$sy,$sx+2,$sy-6);$steam.Dispose()
 }
 $lamp=[System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(25,130,230,180));$g.FillEllipse($lamp,313,300,340,70);$lamp.Dispose()
 fill '#213247' 39 344 300 18
 fill '#32485a' 46 359 285 18
 $brush=[System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml('#729a92'))
 foreach($p in @(@(39,346),@(60,340),@(90,347),@(304,345))){$g.FillEllipse($brush,$p[0],$p[1],6,6)};$brush.Dispose()
 $b.Save((Join-Path $dir ('frame-{0:D3}.png' -f $i)),[System.Drawing.Imaging.ImageFormat]::Png)
 $wall.Dispose();$g.Dispose();$b.Dispose()
}

