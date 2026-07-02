Class Oliver.Lock
{

ClassMethod ListLock(pNamespace As %String = "") As %Status
{
	Set tSC = $$$OK
	Set lockName = ""
	For {
		Set lockName = $Order(^$LOCK(lockName))
		Quit:lockName=""
		Set mode = ^$LOCK(lockName,"MODE")
		Set owner = ^$LOCK(lockName,"OWNER")
		Write !,mode,?4,owner,?12,lockName
	}
	Quit tSC
}

}
