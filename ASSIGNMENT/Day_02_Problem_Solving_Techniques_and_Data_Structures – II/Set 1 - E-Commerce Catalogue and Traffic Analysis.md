# Set 1 – E-Commerce Catalogue and Traffic Analysis

**Business Scenario**
An e-commerce platform wants faster category browsing, instant SKU look-ups, and a way to size infrastructure for peak traffic.

---

## 1. Binary Search Tree (BST) for Product Categories
Build a BST of product categories with insert and search, then print inorder, preorder, and postorder traversals for 15 sample categories.

### Insertion
1. Start.
2. Read the product category to be inserted.
3. If the current node is empty, create a new node with the category.
4. If the category is alphabetically smaller than the current node, move to the left subtree.
5. If it is alphabetically greater, move to the right subtree.
6. Repeat until an empty spot is found and insert the category (ignore duplicates).
7. Stop.

### Searching
1. Start.
2. Read the category to search for.
3. Compare it with the current node, starting from the root.
4. If both match, return "Category Found".
5. If smaller, move left; otherwise, move right.
6. Repeat until found or an empty node is reached.
7. If not found, return "Category Not Found".
8. Stop.

### Traversals
* **Inorder (Left -> Root -> Right):** Visit left subtree, print current node, visit right subtree.
* **Preorder (Root -> Left -> Right):** Print current node, visit left subtree, visit right subtree.
* **Postorder (Left -> Right -> Root):** Visit left subtree, visit right subtree, print current node.

---

## 2. Hash Table with Chaining vs Built-in HashMap for SKU Lookup
Implement a small hash table with chaining, show one collision, and compare lookup time with a built-in HashMap for 100,000 SKUs.

### Insertion
1. Start.
2. Read the SKU and product details.
3. Calculate the index using `index = SKU % tableSize`.
4. Check if the SKU already exists in that bucket.
5. If it exists, update the product details.
6. Otherwise, add the new SKU and product into the bucket using separate chaining.
7. Stop.

### Searching
1. Start.
2. Read the SKU to search for.
3. Calculate the index using `index = SKU % tableSize`.
4. Search for the SKU inside that bucket.
5. If found, return the product details; otherwise, print "Product Not Found".
6. Stop.

### Comparison with Built-in HashMap
1. Start.
2. Insert 100,000 SKUs into both the custom hash table and the built-in HashMap.
3. Record the start and end time while searching for a SKU in the custom hash table.
4. Do the same for the built-in HashMap.
5. Display and compare both lookup times.
6. Stop.

**Why HashMap?** It gives direct access using a unique SKU with an average lookup time of O(1).

---

## 3. Microservice Deployment Dependencies (Graph)
Model microservice dependencies as a directed graph, produce a valid deployment order, and detect circular dependencies.

### Algorithm (BFS / Kahn's Algorithm)
1. Start.
2. Create a directed graph of microservices and calculate the indegree of each service.
3. Push all services with indegree 0 into a Queue.
4. Remove a service from the Queue and add it to the deployment list.
5. Reduce the indegree of its neighbouring services by 1. If any neighbour's indegree becomes 0, add it to the Queue.
6. Repeat Steps 4 and 5 until the Queue is empty.
7. If all services are in the list, print the deployment order; otherwise, print "Circular Dependency Detected".
8. Stop.

---

## 4. Busiest Continuous 3-Hour Traffic Window (Sliding Window)
Given requests-per-minute for 24 hours, find the busiest 3-hour window.

### Algorithm
1. Start.
2. Read the requests-per-minute data and set the window size to 180 minutes.
3. Calculate the sum of the first 180 minutes and save it as `windowSum`.
4. Set `maxSum = windowSum` and `startIndex = 0`.
5. Slide the window forward by subtracting the outgoing element and adding the incoming element.
6. If `windowSum > maxSum`, update `maxSum` and `startIndex`.
7. Repeat until all elements are checked.
8. Print the maximum requests along with the start and end time of that window.
9. Stop.

**Why Sliding Window?** It avoids recalculating the sum for every 3-hour window, keeping time complexity at O(n).

---

## 5. Order Value Pairs for Gift Card (Two Pointers)
Given a sorted list of order values, find all pairs that add up to a gift-card value.

### Algorithm
1. Start.
2. Read the sorted order values and the target gift-card value.
3. Set `left = 0` and `right = n - 1`.
4. While `left < right`:
   * Calculate `sum = orders[left] + orders[right]`.
   * If `sum == target`, print the pair `(orders[left], orders[right])`, then do `left++` and `right--`.
   * If `sum < target`, do `left++`.
   * If `sum > target`, do `right--`.
5. Stop.

---

## Decision Table

| Problem | Data Structure / Pattern | Reason |
| :--- | :--- | :--- |
| Category browsing | Binary Search Tree (BST) | Keeps categories ordered for fast search and sorted traversal. |
| Instant SKU look-up | Hash Table / HashMap | Average O(1) direct lookup by unique SKU. |
| Deployment order & cycle check | Directed Graph (BFS / Topological Sort) | Handles service dependencies and detects circular loops. |
| Busiest 3-hour window | Sliding Window | Avoids recalculating sums; runs in O(n) time. |
| Gift-card value pairs | Two Pointers | Finds matching pairs in a sorted list in O(n) time. |