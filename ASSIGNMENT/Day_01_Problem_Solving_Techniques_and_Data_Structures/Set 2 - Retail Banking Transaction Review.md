# Set 2 - Retail Banking Transaction Review

A bank's operations team reviews card transactions at the end of the day. Auditors need fast look-ups by transaction ID, customers need properly ordered statements, and the system has to warn them if the same transaction gets posted twice.

All steps below are soft-coded with variables (`n`, `targetId`, `windowSeconds`, etc.) so they work for any file size or input.

## 1. Binary Search vs Linear Search Comparisons (100,000 Transaction IDs)

### Binary Search
1. Start.
2. Read the sorted list of `n` transaction IDs (100,000 here) and `targetId`.
3. Set `low = 0`, `high = n - 1`, and `comparisons = 0`.
4. Find `mid = low + (high - low) / 2`.
5. Add 1 to `comparisons` and compare `txns[mid].transactionId` with `targetId`.
6. If equal, return `mid` and `comparisons`, then stop.
7. If `txns[mid].transactionId < targetId`, set `low = mid + 1`.
8. Else, set `high = mid - 1`.
9. Repeat steps 4 to 8 while `low <= high`.
10. If not found, return `-1` and `comparisons`.
11. Stop.

### Linear Search
1. Start.
2. Read the list of `n` transaction IDs and `targetId`.
3. Set `i = 0` and `comparisons = 0`.
4. Add 1 to `comparisons` and check if `txns[i].transactionId == targetId`.
5. If equal, return `i` and `comparisons`, then stop.
6. Otherwise, add 1 to `i` and repeat while `i < n`.
7. If not found, return `-1` and `comparisons`.
8. Stop.

### Comparison counts on 100,000 sorted IDs
- Binary search: best case (exact middle) = `1` comparison, average case ≈ `16` comparisons, worst case (missing ID) ≈ `17` comparisons.
- Linear search: best case (first item) = `1` comparison, average case ≈ `50,000` comparisons, worst case (last or missing) = `100,000` comparisons.

**What this shows:** Even for 100,000 IDs, Binary search checks at most ~17 items, while Linear search can end up checking every single one.

## 2. Sorting Statement by Posting Date (Insertion Sort vs Merge Sort)

### Insertion Sort
1. Start.
2. Read the `n` transactions for the customer statement.
3. For `i = 1` to `n - 1`:
   - Save `key = txns[i]` and set `j = i - 1`.
   - While `j >= 0` and `txns[j].postingDate > key.postingDate`, shift `txns[j]` one step right (`txns[j + 1] = txns[j]`) and subtract 1 from `j`.
   - Place `key` at `txns[j + 1]`.
4. Print the sorted statement.
5. Stop.

### Merge Sort
1. Start.
2. Take the range `left = 0` to `right = n - 1`.
3. If `left >= right`, stop splitting.
4. Find `mid = left + (right - left) / 2`.
5. Recursively sort the left half (`left..mid`) and right half (`mid + 1..right`).
6. Merge both halves in ascending order of `postingDate`. When timestamps tie, always pick from the left half first (`<=`).
7. Print the sorted statement.
8. Stop.

### What stability is and why it matters
A sort is **stable** if two items with the same sort key stay in the exact same order they were in before sorting.
For example, if `TXN_FIRST` (`500.00`) and `TXN_SECOND` (`250.00`) both happened at `10:00:00`, a stable sort keeps `TXN_FIRST` ahead of `TXN_SECOND`. That matters for bank statements so the running balance and audit history stay in the real order the charges arrived. Both Insertion sort and Merge sort are stable here because we only swap/pick right when the left timestamp is strictly greater.

## 3. Duplicate Postings (same account, amount, merchant within 60 seconds)

1. Start.
2. Create an empty `HashMap` called `seen` that maps a key to a list of previous transactions.
3. Read `windowSeconds` (60 seconds here) and loop through each transaction `t`.
4. Build the key: `key = t.accountId + "|" + t.amount + "|" + t.merchant`.
5. If `key` is already in `seen`, check the previous transactions stored under that key.
6. If `|t.postingDate - prev.postingDate| <= windowSeconds`, flag `t` as a duplicate posting.
7. Add `t` to `seen[key]`.
8. Print all flagged duplicates.
9. Stop.

**Why HashMap fits:** Grouping by `(account|amount|merchant)` gives `O(1)` average lookup instead of comparing every transaction with every other transaction (`O(n^2)`). Only transactions that already match on account, amount, and merchant get their timestamps checked.

## 4. Manual-Review Queue and Reverse-Adjustment Stack (no library collections)

Here both are built from scratch using simple linked nodes (`Node { value, next }`).

### Queue - Manual-review backlog (FIFO)

Enqueue:
1. Start and read the flagged transaction.
2. Create a new node with that transaction.
3. If `REAR == null`, set both `FRONT` and `REAR` to this new node.
4. Otherwise, set `REAR.next = newNode` and move `REAR = newNode`.
5. Stop.

Dequeue:
1. Start.
2. If `FRONT == null`, say "Queue Empty" and stop.
3. Save `val = FRONT.value`.
4. Move `FRONT = FRONT.next`. If `FRONT` becomes `null`, set `REAR = null`.
5. Return `val`.
6. Stop.

### Stack - Reverse last adjustment (LIFO)

Push:
1. Start and read the adjustment details.
2. Create a new node with `next` pointing to the current `TOP`.
3. Update `TOP = newNode`.
4. Stop.

Pop:
1. Start.
2. If `TOP == null`, say "Stack Empty" and stop.
3. Save `val = TOP.value`.
4. Move `TOP = TOP.next`.
5. Return `val`.
6. Stop.

FIFO makes sure the oldest review ticket gets handled first, and LIFO makes sure "reverse last adjustment" always undoes the most recent edit.

## 5. Highest and Lowest Transaction Amount (Divide-and-Conquer vs Brute-Force)

### Brute-Force Scan
1. Start.
2. Set `min = amounts[0]`, `max = amounts[0]`, and `comparisons = 0`.
3. For `i = 1` to `n - 1`:
   - Compare `amounts[i] < min` (update `min` if true), add 1 to `comparisons`.
   - Compare `amounts[i] > max` (update `max` if true), add 1 to `comparisons`.
4. Return `min`, `max`, and `comparisons` (`2n - 2`).
5. Stop.

### Divide-and-Conquer
1. Start with range `low..high`.
2. If `low == high`, return `(amounts[low], amounts[low])` (0 comparisons).
3. If `high == low + 1`, compare the two once (+1 comparison) and return `(smaller, larger)`.
4. Otherwise, find `mid = low + (high - low) / 2`.
5. Recursively find `(leftMin, leftMax)` for `low..mid` and `(rightMin, rightMax)` for `mid + 1..high`.
6. Combine them with 2 comparisons: `overallMin = min(leftMin, rightMin)` and `overallMax = max(leftMax, rightMax)`.
7. Return `(overallMin, overallMax)` and total comparisons.
8. Stop.

**Comparison:** Both take `O(n)` time, but Divide-and-Conquer does fewer comparisons overall (around `1.5n` instead of `2n - 2`), saving work on large daily files.
