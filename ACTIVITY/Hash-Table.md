**TRY IT YOURSELF**
## Write a HashTable class that uses separate chaining.

```
CLASS HashTable
  FUNCTION HashTable(size)
        this.buckets ← array of size empty lists
        this.count ← 0
    END FUNCTION
  
    FUNCTION put(key, value)
        b ← key MOD LENGTH(this.buckets)
        FOR EACH pair IN this.buckets[b]
            IF pair.key = key THEN
                pair.value ← value
                RETURN
            END IF
        END FOR
        APPEND (key, value) TO this.buckets[b]
        this.count ← this.count + 1
        IF this.count / LENGTH(this.buckets) > 0.75 THEN
            this.resize()
        END IF
    END FUNCTION

    FUNCTION get(key)
        b ← key MOD LENGTH(this.buckets)
        FOR EACH pair IN this.buckets[b]
            IF pair.key = key THEN
                RETURN pair.value
            END IF
        END FOR
        RETURN NULL
    END FUNCTION

    FUNCTION remove(key)
        b ← key MOD LENGTH(this.buckets)
        FOR i ← 0 TO LENGTH(this.buckets[b]) - 1
            IF this.buckets[b][i].key = key THEN
                REMOVE pair AT INDEX i
                    FROM this.buckets[b]
                this.count ← this.count - 1
                RETURN TRUE
            END IF
        END FOR
        RETURN FALSE
    END FUNCTION

    FUNCTION resize()
        oldBuckets ← this.buckets
        newSize ← LENGTH(oldBuckets) * 2 + 1
        this.buckets ← array of newSize empty lists
        this.count ← 0
        FOR EACH bucket IN oldBuckets
            FOR EACH pair IN bucket
                b ← pair.key MOD newSize
                APPEND pair TO this.buckets[b]
                this.count ← this.count + 1
            END FOR
        END FOR
    END FUNCTION
END CLASS
```
## Dry Run
```
Key	Value
1001	Arun
1008	Banu
1012	Priya
1020	Deepa
1033	Chitra
1040	Kavi

HashTable(7)
Bucket 0 → [] , Bucket 1 → [] , Bucket 2 → [] , Bucket 3 → [] , Bucket 4 → [] , Bucket 5 → [] , Bucket 6 → []
Size = 7
Count = 0

//put
put(1001, "Arun")
b ← key MOD LENGTH(this.buckets)  -- > b = 1001 MOD 7 , b = 0
FOR EACH pair IN this.buckets[0]
APPEND (1001, Arun) TO this.buckets[0]

this.count ← this.count + 1 --> count = 0 + 1 = 1

count = 1
put(1008, "Banu")
1008 MOD 7 = 1 , b = 1
APPEND (1008, Banu) --> count = 1 + 1 = 2

count = 2
put(1012, "Priya")
1012 MOD 7 = 4 , b = 4
Bucket 4 → [(1012, Priya)] 

count = 3
put(1020, "Deepa")
1020 MOD 7 = 5 , b = 5
Bucket 5 → [(1020, Deepa)]

count = 4
put(1033, "Chitra")
1033 MOD 7 = 5 , b = 5 -> already exists in bucket[5]
FOR EACH pair IN this.buckets[5]
pair.key = key --> 1020 = 1033? --> NO
Bucket 5 → [(1020, Deepa), (1033, Chitra)]

count = 5
put(1040, "Kavi")
1040 MOD 7 = 4 , b = 4 --> already exists
1012 = 1040? -- > NO
Bucket 4 → [(1012, Priya), (1040, Kavi)]

count = 6   ---> 0.857 > 0.75 TRUE <--this.resize()

//resize
newSize ← LENGTH(oldBuckets) * 2 + 1 --> oldSize = 7 , newSize = 7 * 2 + 1 = newSize = 15
Key	  Calculation	  New bucket
1001	1001 MOD 15 -- 11
1008	1008 MOD 15	-- 3
1012	1012 MOD 15	-- 7
1020	1020 MOD 15	-- 0
1033	1033 MOD 15	-- 13
1040	1040 MOD 15	-- 5
Count = 6
Size = 15

//get(1033)
b = 1033 MOD 15 , b = 13 --> Bucket 13 → [(1033, Chitra)]
pair.key = key <-- 1033 = 1033 // Chitra

// remove(1012)
b = 1012 MOD 15 , b = 7 --> Bucket 7 → [(1012, Priya)]
1012 = 1012 → TRUE --> Bucket 7 → []
count = 7 - 1 --> count = 6

```
