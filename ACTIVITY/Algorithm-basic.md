**TRY IT YOURSELF**

## TASK 1: Write count_pairs(numbers, target) that returns how many pairs add up to the target.

```
Function count_pairs(num,tareget)
  count = 0
  for i = 0 to len(num)-1
    for j = i+1 to len(num)-1
      if num[i] + num[j] == target then
        count = count + 1
      end if
    end for
  end for
return count
```

## TASK 2: Allocate 8 learners to X = 3, Y = 2, Z = 2 seats with first-fit, and keep a waitlist.

```
batches = [3, 2, 2]
allocation = [0, 0, 0]
waitlist = []

FOR learner = 1 TO 8
    placed = FALSE
    FOR i = 0 TO 2
        IF allocation[i] < batches[i]
            allocation[i] = allocation[i] + 1
            placed = TRUE
            BREAK
        END IF
    END FOR
    IF placed == FALSE
        ADD learner TO waitlist
    END IF
END FOR

PRINT allocation
PRINT waitlist
```

## TASK 3: Write count_steps(ids, target) that returns (index, number of iterations) using binary search.

```
FUNCTION count_steps(ids, target)

      low = 0
      high = LENGTH(ids) - 1
      steps = 0

      WHILE low <= high

          steps = steps + 1
          mid = FLOOR((low + high) / 2)

          IF ids[mid] == target
              RETURN (mid, steps)

         ELSE IF ids[mid] < target
             low = mid + 1

         ELSE
             high = mid - 1

     END WHILE

     RETURN (-1, steps)

 END FUNCTION
``` 
