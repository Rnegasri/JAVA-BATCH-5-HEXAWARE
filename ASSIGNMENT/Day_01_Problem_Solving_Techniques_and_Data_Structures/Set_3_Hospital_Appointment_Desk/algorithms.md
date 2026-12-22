# Set 3 - Hospital Appointment Desk

A multi-speciality hospital runs its appointment desk on a shared roster. Receptionists need to search for patients quickly, doctors need the day's list sorted by urgency and arrival time, and the desk must stop the same patient from being double-booked in the same slot.

All steps below are soft-coded with variables (`n`, `targetPatientId`, `lookupCount`, `capacity`, etc.) so they work for any dataset size.

## 1. Linear Search and Binary Search (20,000 patients, 1,000 look-ups)

### Linear Search
1. Start.
2. Read the patient records of size `n` (20,000 here) and the `targetPatientId` to search.
3. Set index `i = 0`.
4. Compare `patients[i].patientId` with `targetPatientId`.
5. If both are equal, return `i` and stop.
6. Otherwise, add 1 to `i`.
7. Repeat steps 4 to 6 while `i < n`.
8. If not found, return `-1`.
9. Stop.

### Binary Search
1. Start.
2. Read the patient records sorted by `patientId` (size `n`) and `targetPatientId`.
3. Set `low = 0` and `high = n - 1`.
4. Find `mid = low + (high - low) / 2`.
5. Compare `patients[mid].patientId` with `targetPatientId`.
6. If equal, return `mid` and stop.
7. If `patients[mid].patientId < targetPatientId`, set `low = mid + 1`.
8. Otherwise, set `high = mid - 1`.
9. Repeat steps 4 to 8 while `low <= high`.
10. If not found, return `-1`.
11. Stop.

### Measuring 1,000 look-ups
Pick `lookupCount` (1,000) patient IDs, record start time, run all 1,000 searches with Linear Search, and record total time. Do the exact same thing with Binary Search and compare.

**Conclusion:** Binary search is much faster because it drops half of the remaining patient records on every step (`O(log n)`), whereas Linear search checks records one by one (`O(n)`). Across 1,000 look-ups, that gap becomes very noticeable.

## 2. Sorting Appointments by Urgency and Arrival Time (Selection Sort vs Quick Sort)

Priority rule: lower urgency number comes first (most urgent). If two appointments have the same urgency, the earlier arrival time comes first.

### Selection Sort
1. Start.
2. Read the `n` appointments and set `swaps = 0`.
3. For `i = 0` to `n - 2`, treat index `i` as the current best (`minIndex = i`).
4. Compare `appointments[minIndex]` with every remaining appointment `j` from `i + 1` to `n - 1`.
5. If `appointments[j]` has higher urgency (or same urgency and earlier arrival time), update `minIndex = j`.
6. If `minIndex != i`, swap `appointments[i]` and `appointments[minIndex]`, and add 1 to `swaps`.
7. Display the sorted list and total `swaps`.
8. Stop.

### Quick Sort
1. Start.
2. Read the `n` appointments and set `swaps = 0`.
3. Pick the last appointment (`high`) as the `pivot`.
4. Set `i = low - 1`. For `j = low` to `high - 1`, compare `appointments[j]` with `pivot` using urgency then arrival time.
5. If `appointments[j]` has higher or equal priority than `pivot`, add 1 to `i`, swap `appointments[i]` and `appointments[j]` (if `i != j`), and add 1 to `swaps`.
6. Place `pivot` at `i + 1` by swapping `appointments[i + 1]` and `appointments[high]` (if different), and add 1 to `swaps`.
7. Recursively repeat for the left partition (`low..p - 1`) and right partition (`p + 1..high`).
8. Display the sorted list and total `swaps`.
9. Stop.

### Comparison
Selection sort makes very few swaps (at most `n - 1` swaps total), but it always checks every remaining item (`O(n^2)` time). Quick sort does more swaps in practice, yet it finishes much faster on larger rosters because of `O(n log n)` average time.

### Paper Trace - Selection Sort (small sample)
Using `(id, urgency, arrival)`:
`[(A1, 3, 20), (A2, 1, 15), (A3, 2, 10), (A4, 1, 5), (A5, 4, 30)]`

- Pass 1 (`i = 0`): Highest priority is `(A4, 1, 5)` at index 3. Swap with index 0 →
  `[(A4, 1, 5), (A2, 1, 15), (A3, 2, 10), (A1, 3, 20), (A5, 4, 30)]`
- Pass 2 (`i = 1`): Highest priority in `1..4` is `(A2, 1, 15)` already at index 1. No swap.
- Pass 3 (`i = 2`): Highest priority in `2..4` is `(A3, 2, 10)` already at index 2. No swap.
- Pass 4 (`i = 3`): Highest priority in `3..4` is `(A1, 3, 20)` already at index 3. No swap.

Total swaps for this sample: `1`.

## 3. Detecting Double-Booked Slots (same patient and slot)

1. Start.
2. Create an empty `HashSet` called `bookingSet`.
3. Read `patientId` and `slot`.
4. Combine them into a unique key: `key = patientId + "|" + slot`.
5. Check if `key` is already inside `bookingSet`.
6. If it exists, display `"Already Booked"` (double-booked conflict).
7. Otherwise, add `key` into `bookingSet` and display `"Appointment Booked"`.
8. Repeat for every booking request.
9. Stop.

**Why a list scan is not acceptable:** Scanning a plain list checks every existing booking one by one (`O(n)` per new booking, or `O(n^2)` overall). At a busy multi-speciality hospital roster, a `HashSet` handles each check in `O(1)` average time (`O(n)` total).

## 4. Walk-in Token Queue and Recent Patients Viewed Stack (from scratch)

### Queue - Walk-in Token Line (FIFO)
Start with `FRONT = 0`, `REAR = 0`, `size = 0`, and array size `capacity`.

Enqueue:
1. Start and read the walk-in patient token details.
2. If `size == capacity`, display `"Queue Full"` and stop.
3. Store patient details at `queue[REAR]`.
4. Set `REAR = (REAR + 1) % capacity` and add 1 to `size`.
5. Stop.

Dequeue:
1. Start.
2. If `size == 0`, display `"Empty Queue"` and stop.
3. Read patient details from `queue[FRONT]`.
4. Set `FRONT = (FRONT + 1) % capacity` and subtract 1 from `size`.
5. Return the retrieved patient details.
6. Stop.

### Stack - Recent Patients Viewed (LIFO)
Start with `TOP = -1` and array size `capacity`.

Push:
1. Start and read the patient details just viewed.
2. If `TOP == capacity - 1`, display `"Stack Full"` and stop.
3. Add 1 to `TOP`.
4. Store patient details at `stack[TOP]`.
5. Stop.

Pop:
1. Start.
2. If `TOP == -1`, display `"No Data Present"` and stop.
3. Read patient details from `stack[TOP]`.
4. Subtract 1 from `TOP`.
5. Return the retrieved patient details.
6. Stop.

## 5. Maximum Appointments in a Shift (DP vs Greedy)

### Dynamic Programming (DP)
1. Start.
2. Read the `n` appointments and sort them by `endTime` in ascending order.
3. For each appointment `i` (1 to `n`), find the latest earlier appointment that ends at or before `startTime` of `i`, and store its index in `previous[i]` (store `0` if none exists).
4. Set `DP[0] = 0`.
5. For `i = 1` to `n`:
   - `include = 1 + DP[previous[i]]`
   - `exclude = DP[i - 1]`
   - `DP[i] = max(include, exclude)`
6. Display `DP[n]` as the maximum number of non-overlapping appointments.
7. Stop.

### Greedy Approach (comparison)
1. Start.
2. Read the `n` appointments and sort them by `endTime` in ascending order.
3. Set `count = 0` and `lastEndTime` to the shift start time (or minimum possible value).
4. For each appointment, if `startTime >= lastEndTime`:
   - Add 1 to `count`.
   - Set `lastEndTime = endTime`.
5. Display `count` as the maximum number of appointments.
6. Stop.

**Conclusion:** When every appointment counts equally (value = 1), sorting by earliest finish time in Greedy gives the same optimal count as DP and is simpler. (Picking by earliest *start* time fails when a long early appointment blocks shorter ones.) DP is also better if appointments ever have different priority weights later on.

## Short Note on Complexity and Data-Structure Choice

- Task 1 (Patient search): Binary search (`O(log n)`, space `O(1)`) is much faster than Linear search (`O(n)`) for 1,000 look-ups over 20,000 sorted records.
- Task 2 (Sorting): Selection sort (`O(n^2)`) uses fewer swaps; Quick sort (`O(n log n)` avg, space `O(log n)`) runs faster overall.
- Task 3 (Double booking): `HashSet` (`O(n)` avg total time, `O(n)` space) avoids slow `O(n^2)` list scans.
- Task 4 (Walk-in & history): Circular array Queue (FIFO) and array Stack (LIFO) both run in `O(1)` per operation and `O(n)` space.
- Task 5 (Shift scheduling): Greedy by earliest end time runs in `O(n log n)` and matches DP (`O(n log n)` with binary search for `previous[i]`, space `O(n)`).