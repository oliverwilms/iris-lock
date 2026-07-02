# iris-lock

You can list locks from the %SYS namespace using the %SYS.LockQuery:List named query. The available columns were verified as DelKey, Owner, Mode, Flags, Counts, Sfn, LockString, and FullReference. FullReference contains the lock reference, Counts contains the lock count, and Owner contains pipe-delimited owner data.

```
Set tRS = ##class(%ResultSet).%New("%SYS.LockQuery:List")
Set tSC = tRS.Execute()
While tRS.Next() {
    ; Use tRS.Get("Owner"), tRS.Get("FullReference"), tRS.Get("Counts"), tRS.Get("Mode")
}
```

If you want a simple way to inspect current locks in the current namespace, another example uses the ^$LOCK structure:

```
set lockName=""
for {
  set lockName=$order(^$LOCK(lockName))
  quit:lockName=""
  set mode=^$LOCK(lockName,"MODE")
  set owner=^$LOCK(lockName,"OWNER")
  write !,mode,?4,owner,?12,lockName
}
```
