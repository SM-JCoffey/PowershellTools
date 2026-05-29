import-module ActiveDirectory
$Path= "\\sm-fs1\everyone\IT_Projects\Copy of Employees for Email Signatures.csv"
$userInfo = import-CSV -path $Path 

foreach($user in $userInfo){
    

    if($user.Email -ne $null){
    $email = $user.Email
    $cell = $user.cell
    $fax = $user.Fax
    $creds = $user.Creds
    $prnouns= $user.Pronouns
    $phone= $user.DID
    $title=$user.TITLE
    $info= Get-AdUser -Filter "emailaddress -eq '$($email)'" -properties *
    write-Host $info
    Write-Host $creds
    if($cell -eq $null){
        $cell= "."
    }
     if($fax -eq $null){
        $fax= "."
    }
     if($prnouns -eq $null){
        $prnouns= "."
    }
    if($null -ne $creds){
          
        Set-Aduser -Identity $info -OfficePhone $phone -Fax $fax -MobilePhone $cell -PostalCode $prnouns -Title $title -add @{Pager=$creds}
    }
    else{ 
        Set-Aduser -Identity $info -OfficePhone $phone -Fax $fax -MobilePhone $cell -PostalCode $prnouns -Title $title
       }
    $info2= Get-AdUser -Filter "emailaddress -eq '$($email)'" -properties *
    Write-Host $info2
 Read-Host
}

  
}
  