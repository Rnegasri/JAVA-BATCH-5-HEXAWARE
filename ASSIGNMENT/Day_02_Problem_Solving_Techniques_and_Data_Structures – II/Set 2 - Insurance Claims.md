# Set 2 – Insurance Claims Processing

**Business Scenario**
An insurer needs to route claims through approval stages, detect duplicate claim submissions, and monitor claim spikes after a regional event.

---

## 1. BST of Claim IDs
Create a BST of claim IDs with insert and search, show all three traversals, and explain which gives sorted order.

### Insertion
1. Start.
2. Read the claim ID to be inserted.
3. If the current node is empty, create a new node with the claim ID.
4. If smaller than the current node, move left; if greater, move right.
5. Repeat until an empty spot is found and insert it (ignore duplicates).
6. Stop.

### Searching
1. Start.
2. Read the claim ID to search for.
3. Compare it with the current node starting from the root.
4. If equal, return "Claim Found".
5. If smaller, move left; otherwise, move right.
6. Repeat until found or an empty node is reached.
7. If not found, return "Claim Not Found".
8. Stop.

### Traversals
* **Inorder (Left -> Root -> Right):** Prints claim IDs in **sorted ascending order**.
* **Preorder (Root -> Left -> Right):** Visits the root first, then left, then right.
* **Postorder (Left -> Right -> Root):** Visits left, then right, then the root.

---

## 2. Duplicate / Near-Duplicate Claim Detection (Hashing)
Detect claims with the same policy number and incident date (ignoring letter case and spacing) and explain collision handling.

### Algorithm
1. Start.
2. Create an empty HashSet to store normalized claim keys.
3. For each claim, convert the policy number and incident date to lowercase and trim extra spaces.
4. Combine them into one key (e.g., `policyNumber + "-" + incidentDate`).
5. Check if the key already exists in the HashSet.
6. If it exists, print "Duplicate or Near-Duplicate Claim Detected".
7. Otherwise, insert the key into the HashSet.
8. Stop.

**How collisions are handled:** When two different keys map to the same index, collisions are handled using **separate chaining** (storing multiple entries in a linked list/bucket at that index).

---

## 3. Claim Approval Stages (Directed Graph)
Model approval stages (registration, assessment, surveyor, settlement) as a directed graph. Find the shortest path using BFS and detect loops using DFS.

### Shortest Path (BFS)
1. Start.
2. Read the source stage and destination stage.
3. Add the source stage to a Queue and mark it as visited.
4. Remove the front stage and inspect its neighbours.
5. For each unvisited neighbour, store its parent, mark it visited, and add it to the Queue.
6. Repeat until the destination is reached or the Queue is empty.
7. Trace back through parent pointers to display the shortest path.
8. Stop.

### Loop Detection (DFS)
1. Start.
2. Keep two sets: `visited` and `recursionStack`.
3. For each unvisited stage, start DFS and add it to both sets.
4. For each neighbour, if it is already in `recursionStack`, print "Loop Detected" and stop.
5. If unvisited, recursively run DFS on the neighbour.
6. Remove the stage from `recursionStack` after exploring its neighbours.
7. If no loop is found, print "No Loop Detected".
8. Stop.

---

## 4. Longest Run of Consecutive Days with > 100 Claims (Sliding Window)

### Algorithm
1. Start.
2. Read the daily claim counts into an array.
3. Initialize `currentCount = 0` and `maxCount = 0`.
4. Loop through each day's count.
5. If claims > 100, increment `currentCount` and update `maxCount = max(maxCount, currentCount)`.
6. Otherwise, reset `currentCount = 0`.
7. Display `maxCount`.
8. Stop.

---

## 5. Merge Two Sorted Claim Lists (Two Pointers)
Merge two sorted lists from regional offices into one sorted list without extra sorting.

### Algorithm
1. Start.
2. Read `list1` and `list2`, and create an empty `mergedList`.
3. Set `i = 0` (for `list1`) and `j = 0` (for `list2`).
4. While `i < list1.length` and `j < list2.length`:
   * If `list1[i] <= list2[j]`, add `list1[i]` to `mergedList` and do `i++`.
   * Else, add `list2[j]` to `mergedList` and do `j++`.
5. Add any remaining elements from `list1` to `mergedList`.
6. Add any remaining elements from `list2` to `mergedList`.
7. Display `mergedList`.
8. Stop.

---

## Complexity Table

| Task | Time Complexity (Average) | Space Complexity |
| :--- | :--- | :--- |
| 1. BST Insert / Search / Traversal | O(log n) insert/search, O(n) traversal | O(n) |
| 2. Hashing Duplicate Detection | O(n) | O(n) |
| 3. Graph BFS Shortest Path & DFS Loop Check | O(V + E) | O(V + E) |
| 4. Sliding Window (Consecutive Days > 100) | O(n) | O(1) |
| 5. Two-Pointer Merge of Sorted Lists | O(n + m) | O(n + m) |