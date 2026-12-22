# Set 1 - Retail Order Desk

An online store gets around 50,000 orders a day. Support staff need to find an order fast, the warehouse needs orders ranked by amount for dispatch, and finance wants to catch duplicate orders before payment goes through.

Here I used soft-coded names like `n`, `targetOrderId`, `refundAmount`, and `coins` so the same steps work for any input.

## 1. Linear Search and Binary Search (orders.csv, 50,000 records)

### Linear Search
1. Start.
2. Read `orders.csv` (`orderId`, `customerId`, `amount`, `createdAt`) of size `n` and read `targetOrderId`.
3. Set `i = 0` and `comparisons = 0`.
4. Add 1 to `comparisons` and check if `orders[i].orderId == targetOrderId`.
5. If it matches, return `i` and stop.
6. Otherwise, add 1 to `i`.
7. Keep repeating steps 4 to 6 while `i < n`.
8. If nothing matched, return `-1`.
9. Stop.

### Binary Search
1. Start.
2. Read `orders.csv` sorted by `orderId` (size `n`) and read `targetOrderId`.
3. Set `low = 0`, `high = n - 1`, and `comparisons = 0`.
4. Find `mid = low + (high - low) / 2`.
5. Add 1 to `comparisons` and compare `orders[mid].orderId` with `targetOrderId`.
6. If equal, return `mid` and stop.
7. If `orders[mid].orderId < targetOrderId`, set `low = mid + 1`.
8. Else, set `high = mid - 1`.
9. Repeat steps 4 to 8 while `low <= high`.
10. If not found, return `-1`.
11. Stop.

**What we notice:** Linear search checks one by one (`O(n)`), so on 50,000 orders it can take up to 50,000 checks. Binary search cuts the list in half every time (`O(log n)`), so once the orders are sorted it finds the ID in around 16 checks at most.

## 2. Sorting by Amount Descending (O(n^2) vs O(n log n) vs Built-in)

### Bubble Sort - O(n^2)
1. Start.
2. Read `n` orders (10,000 orders for testing).
3. Set `i = 0`.
4. For `j = 0` to `n - 2 - i`, compare `orders[j].amount` and `orders[j + 1].amount`.
5. If left amount is smaller than right amount, swap them.
6. Move to the next pass (`i = i + 1`). Stop early if no swap happened in a pass.
7. Print the sorted orders.
8. Stop.

### First 3 passes trace (descending)
Suppose we start with: `[1268.86, 2137.35, 1148.77, 3762.86, 3388.00, 4921.62]`

- Pass 1: `[2137.35, 1268.86, 3762.86, 3388.00, 4921.62, 1148.77]`
- Pass 2: `[2137.35, 3762.86, 3388.00, 4921.62, 1268.86, 1148.77]`
- Pass 3: `[3762.86, 3388.00, 4921.62, 2137.35, 1268.86, 1148.77]`

The smallest value keeps drifting to the right end on every pass.

### Merge Sort - O(n log n)
1. Start.
2. Take the list from `left = 0` to `right = n - 1`.
3. If `left >= right`, stop splitting (one item is already sorted).
4. Find `mid = left + (right - left) / 2`.
5. Sort the left half (`left..mid`) and right half (`mid + 1..right`).
6. Merge both halves back together, always putting the bigger amount first.
7. Stop.

### Built-in comparison
Take a copy of the same 10,000 orders, run Java's built-in sort (`Arrays.sort`) in descending order of amount, and compare the time with Bubble Sort and Merge Sort.

**Why Merge Sort / built-in wins:** On 10,000 records, Bubble Sort gets slow quickly because of `O(n^2)` comparisons, while Merge Sort and built-in TimSort stay fast at `O(n log n)`.

## 3. Finding Duplicate Orders (same customerId, amount, and minute)

1. Start.
2. Create an empty `HashMap` or `HashSet` called `seen`.
3. Loop through each order in `orders.csv`.
4. Trim `createdAt` down to the minute (`YYYY-MM-DD HH:MM`).
5. Make a key: `customerId + "|" + amount + "|" + minute`.
6. If `key` is already in `seen`, mark this order as a duplicate.
7. Otherwise, add `key` to `seen`.
8. Print all duplicate orders found.
9. Stop.

**Complexity:** Time is `O(n)` on average (checking the hash table is `O(1)` each time). Space is `O(n)` to store the keys. Comparing every pair of orders without hashing would take `O(n^2)` which is too slow for 50,000 orders.

## 4. Custom Stack (Undo) and Custom Queue (Dispatch Line)

### Stack - Undo last order edit (LIFO)

Push:
1. Start and read the edit details.
2. If `TOP == capacity - 1`, say "Stack Full" (or grow the array).
3. Add 1 to `TOP`.
4. Save the edit at `stack[TOP]`.
5. Stop.

Pop (undo):
1. Start.
2. If `TOP == -1`, say "Stack Empty" and stop.
3. Read the edit at `stack[TOP]`.
4. Subtract 1 from `TOP`.
5. Return that edit.
6. Stop.

### Queue - Dispatch line (FIFO)

Enqueue:
1. Start and read the order ID.
2. If `size == capacity`, say "Queue Full" (or grow the array).
3. Put the order at `queue[REAR]`.
4. Set `REAR = (REAR + 1) % capacity` and add 1 to `size`.
5. Stop.

Dequeue:
1. Start.
2. If `size == 0`, say "Queue Empty" and stop.
3. Read the order at `queue[FRONT]`.
4. Set `FRONT = (FRONT + 1) % capacity` and subtract 1 from `size`.
5. Return that order.
6. Stop.

### Built-in version comparison
If we swap both with Java's `ArrayDeque` (`push`/`pop` for undo, `offer`/`poll` for dispatch), the time complexity is still `O(1)` per operation. Writing them by hand helps understand how `TOP`, `FRONT`, and `REAR` work, while `ArrayDeque` is easier and safer for real apps.

## 5. Minimum Coins/Notes for a Refund (Greedy vs DP)

### Greedy
1. Start.
2. Read `refundAmount` and sort `coins` from biggest to smallest.
3. Set `remaining = refundAmount` and `count = 0`.
4. For each coin, keep picking it while `remaining >= coin`, subtracting it from `remaining` and adding 1 to `count`.
5. If `remaining == 0`, print `count` and the coins used. Else print "Not possible".
6. Stop.

### Example where Greedy fails
With coins `{1, 3, 4}` and refund `6`:
- Greedy takes `4`, then `1`, then `1` = 3 coins.
- Best answer is `3 + 3` = 2 coins.

### Dynamic Programming (DP)
1. Start.
2. Read `refundAmount` and `coins`.
3. Create array `DP[0..refundAmount]` filled with infinity, and set `DP[0] = 0`.
4. For each value `a` from `1` to `refundAmount`, check every `coin <= a`.
5. Update `DP[a] = min(DP[a], 1 + DP[a - coin])`.
6. If `DP[refundAmount]` is still infinity, print "Not possible".
7. Else print `DP[refundAmount]` (and backtrack to show which coins were picked).
8. Stop.

**Conclusion:** Greedy is quick for normal money notes, but DP actually guarantees the smallest number of coins even on tricky sets like `{1, 3, 4}`.

## Short Note on Complexity and Why Each Choice Fits

- Task 1 (Search): Binary search (`O(log n)`, space `O(1)`) beats linear search (`O(n)`) once orders are sorted by ID.
- Task 2 (Sort): Merge sort and built-in sort (`O(n log n)`, space `O(n)`) are much faster than Bubble sort (`O(n^2)`, space `O(1)`) for 10,000+ orders.
- Task 3 (Duplicates): HashMap/HashSet (`O(n)` avg time, `O(n)` space) catches duplicate orders in a single pass.
- Task 4 (Undo & Dispatch): Stack fits undo because the last edit comes off first; Queue fits dispatch because the first order goes out first (`O(1)` per op, `O(n)` space).
- Task 5 (Refunds): Greedy (`O(k)`) is fast but can fail; DP (`O(amount * k)` time, `O(amount)` space) always gives the minimum coins.