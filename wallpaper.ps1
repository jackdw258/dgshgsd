# wallpaper.ps1
$p = "$env:TEMP\wall.jpg"
Invoke-WebRequest "https://cdn.wallpapersafari.com/27/26/mtjufb.jpg" -OutFile $p
Add-Type @'
using System.Runtime.InteropServices;
public class W {
    [DllImport("user32.dll")]
    public static extern int SystemParametersInfo(int u,int v,string w,int x);
}
'@
[W]::SystemParametersInfo(20,0,$p,3)