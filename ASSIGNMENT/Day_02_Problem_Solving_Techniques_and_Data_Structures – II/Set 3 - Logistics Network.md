# Set 3 – Logistics Network and Delivery Windows

**Business Scenario**
A courier company is optimizing hub-to-hub routing and delivery-window planning across a national network.

---

## 1. BST for Hub Codes
Store hub codes in a BST with insert and search, calculate tree height, and explain the effect of sorted input.

### Insertion
1. Start.
2. Read the hub code to insert.
3. If the current node is empty, create a new node.
4. If smaller, move left; if greater, move right.
5. Repeat until an empty spot is found and insert the hub code.
6. Stop.

### Searching
1. Start.
2. Read the hub code to search for.
3. Compare it with the current node starting from the root.
4. If equal, return "Hub Found".
5. If smaller, move left; otherwise, move right.
6. Repeat until found or empty. If empty, return "Hub Not Found".
7. Stop.

### Tree Height Calculation
1. Start.
2. If the current node is empty, return `0` (or `-1` if counting edges).
3. Recursively find the height of the left subtree and right subtree.
4. Return `1 + max(leftHeight, rightHeight)`.
5. Stop.

**Effect of sorted input:** Inserting hub codes in sorted order makes the BST skewed (like a linked list). The height becomes `n` and search/insert slows down to O(n).

---

## 2. Duplicate Parcel Scan Lookup (HashMap)
Track parcel numbers with a HashMap and report parcels scanned twice at the same hub.

### Algorithm
1. Start.
2. Create a HashMap with `trackingNumber` as the key and `lastScannedHub` as the value.
3. Read a scan event (`trackingNumber`, `hubCode`).
4. Check if `trackingNumber` already exists in the HashMap.
5. If it exists and `lastScannedHub == hubCode`, print "Duplicate Scan Detected at Same Hub".
6. Otherwise, add or update the entry: `trackingNumber -> hubCode`.
7. Stop.

---

## 3. Hub Routes (Adjacency List, BFS & DFS)
Represent 10 hubs and direct routes as an adjacency list. Find the route with the fewest hops (BFS) and list all hubs reachable from the central depot (DFS).

### Fewest Hops (BFS)
1. Start.
2. Read the starting hub and destination hub.
3. Add the start hub to a Queue and mark it visited.
4. Remove a hub from the Queue and visit all unvisited direct neighbours.
5. Store each neighbour's parent, mark it visited, and add it to the Queue.
6. Repeat until the destination is reached or the Queue is empty.
7. Trace back through parent pointers to print the shortest route.
8. Stop.

### Reachable Hubs (DFS)
1. Start.
2. Read the central depot hub.
3. Mark the current hub as visited and print it.
4. For each direct neighbour in the adjacency list, if unvisited, call DFS recursively.
5. Repeat until all reachable hubs are visited.
6. Stop.

---

## 4. Highest Average 4-Hour Parcel Window (Sliding Window)

### Algorithm
1. Start.
2. Read the hourly parcel counts and set window size `k = 4`.
3. Calculate the sum of the first 4 hours and save it as `windowSum`.
4. Set `maxSum = windowSum` and `startIndex = 0`.
5. Slide the window by subtracting the outgoing hour and adding the incoming hour.
6. If `windowSum > maxSum`, update `maxSum` and `startIndex`.
7. Calculate `highestAverage = maxSum / 4.0`.
8. Print `startIndex`, the 4-hour window, and `highestAverage`.
9. Stop.

---

## 5. Route Palindrome Check (Two Pointers)
Check whether a delivery route description is a palindrome of hub codes, ignoring case and separators.

### Algorithm
1. Start.
2. Read the delivery route string.
3. Convert it to lowercase and remove spaces, hyphens, or other separators.
4. Set `left = 0` and `right = length - 1`.
5. While `left < right`:
   * If the character at `left` does not match `right`, print "Not a Palindrome" and stop.
   * Otherwise, do `left++` and `right--`.
6. If the loop completes without mismatch, print "It is a Palindrome".
7. Stop.

---

## Algorithm Choice Summary

| Problem | Algorithm / Data Structure | Why it was chosen |
| :--- | :--- | :--- |
| Hub storage & lookup | Binary Search Tree (BST) | Keeps hub codes ordered for fast lookup and height checks. |
| Duplicate parcel scan check | HashMap | Fast O(1) average lookup by tracking number. |
| Fewest-hop route | BFS on Adjacency List | Finds the shortest path in unweighted graphs. |
| All reachable hubs | DFS on Adjacency List | Simple way to explore every connected hub from the depot. |
| Best 4-hour parcel window | Sliding Window | Avoids recalculating sums; runs in O(n) time. |
| Route palindrome check | Two Pointers | Compares from both ends without extra array space. |