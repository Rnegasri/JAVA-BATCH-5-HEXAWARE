**TRY IT YOURSELF**
## TASK 1: Order all seven courses so every prerequisite comes before the course that needs it — with BFS and with DFS.
```
//BFS
FUNCTION learning_path_bfs(graph)
    indegree ← empty map
    FOR EACH course IN graph
        indegree[course] ← 0
    FOR EACH course IN graph
        FOR EACH neighbour IN graph[course]
            indegree[neighbour] ← indegree[neighbour] + 1
    queue ← empty queue
    FOR EACH course IN graph
        IF indegree[course] = 0
            ENQUEUE course INTO queue
    order ← empty list
    WHILE queue is not empty
        current ← DEQUEUE queue
        APPEND current TO order
        FOR EACH neighbour IN graph[current]
            indegree[neighbour] ← indegree[neighbour] - 1
            IF indegree[neighbour] = 0
                ENQUEUE neighbour INTO queue
    RETURN order
//DFS 
FUNCTION learning_path_dfs(graph)
    visited ← empty set
    finished ← empty list
    FOR EACH course IN graph
        IF course NOT IN visited
            dfs_visit(course)
    REVERSE finished
    RETURN finished
FUNCTION dfs_visit(course)
    ADD course TO visited
    FOR EACH neighbour IN graph[course]
        IF neighbour NOT IN visited
            dfs_visit(neighbour)
    APPEND course TO finished
```
## Dry Run
<img width="808" height="1280" alt="WhatsApp Image 2026-12-10 at 23 39 28" src="https://github.com/user-attachments/assets/7357f092-d247-4218-84dc-05eecaf3eb35" />

## TASK 2: A new rule says Data Structures needs the Capstone (Capstone → DS). Detect the loop and report it.
```
// WHITE <-- Not visited yet, GREY <-- Currently visiting, BLACK <-- Completely visited
FUNCTION find_cycle(graph)
  colour ← map: every course → WHITE
  path ← empty list // current DFS path
  FOR EACH c IN graph
    IF colour[c] = WHITE THEN
      loop ← visit(c)
      IF loop ≠ NULL THEN RETURN loop
  RETURN NULL
FUNCTION visit(u)
  colour[u] ← GREY, APPEND u TO path
  FOR EACH v IN graph[u]
    IF colour[v] = GREY THEN
      RETURN path from v to the end + [v] // the loop
      IF colour[v] = WHITE THEN
        loop ← visit(v)
        IF loop ≠ NULL THEN RETURN loop
    colour[u] ← BLACK, REMOVE LAST FROM path
  RETURN NULL
```
## Dry Run
<img width="2329" height="3783" alt="image" src="https://github.com/user-attachments/assets/08e637ab-a224-4112-bf94-19d31a33bef5" />

## TASK 3: Build a directed adjacency list from the prerequisite pairs.

```
graph ← empty map // course → list
FUNCTION add_course(c)
  IF NOT (c IN graph) THEN graph[c] ← empty list
FUNCTION add_prerequisite(before, after)
  add_course(before)
  add_course(after)
  APPEND after TO graph[before] // one way only
FUNCTION in_degree(c)
  count ← 0
  FOR EACH u IN graph
    IF c IN graph[u] THEN count ← count + 1
  RETURN count
FUNCTION starting_courses()
  RETURN every c IN graph with in_degree(c) = 0
FOR EACH (b, a) IN prerequisites
  add_prerequisite(b, a)
PRINT graph["Basics"], in_degree("Web"), starting_courses()
```

