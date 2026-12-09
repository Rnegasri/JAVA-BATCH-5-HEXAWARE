**TRY IT YOURSELF**

## TASK 1 : Write a Node class and a recursive insert, then insert the seven course categories.

```
CLASS Node

    FUNCTION Node(name)
        this.name ← name
        this.left ← NULL
        this.right ← NULL

FUNCTION insert(node, name)
    IF node = NULL THEN
        RETURN NEW Node(name)
    IF name < node.name THEN
        node.left ← insert(node.left, name)
    ELSE IF name > node.name THEN
        node.right ← insert(node.right, name)
    RETURN node

FUNCTION count_nodes(node)
    IF node = NULL THEN
        RETURN 0
    RETURN 1 + count_nodes(node.left) + count_nodes(node.right)

FUNCTION height(node)
    IF node = NULL THEN
        RETURN -1
    RETURN 1 + MAX(height(node.left), height(node.right))
root ← NULL
categories ← ["Java", "Cloud", "Python", "AI",
              "Data", "Mobile", "Web"]

FOR EACH c IN categories
    root ← insert(root, c)

PRINT root.name
PRINT root.left.name
PRINT root.right.left.name
PRINT count_nodes(root)
PRINT height(root)
```
## Dry Run
<img width="2368" height="4065" alt="task 1 tree" src="https://github.com/user-attachments/assets/9a33ff2c-4ae4-4466-a151-e04b1b4b36e5" />

## TASK 2 : Implement preorder, inorder and postorder recursively on the category BST.
```
FUNCTION preorder(node)
    IF node = NULL THEN
        RETURN
    PRINT node.name
    preorder(node.left)
    preorder(node.right)
preorder(root)

FUNCTION inorder(node)
    IF node = NULL THEN
        RETURN
    inorder(node.left)
    PRINT node.name
    inorder(node.right)
inorder(root)

FUNCTION postorder(node)
    IF node = NULL THEN
        RETURN
    postorder(node.left)
    postorder(node.right)
    PRINT node.name
postorder(root)
```
## Dry Run
<img width="2865" height="4051" alt="taskk 2 tree" src="https://github.com/user-attachments/assets/8afdf407-75ed-4ab7-9d79-55d0232f3e50" />

## TASK 3 : Search the BST for capstone categories, then insert the new ones — no duplicates.
```
FUNCTION search(node, name)
    IF node = NULL THEN
        RETURN FALSE
    IF name = node.name THEN
        RETURN TRUE
    IF name < node.name THEN
        RETURN search(node.left, name)
    RETURN search(node.right, name)
PRINT search(root, "Data")
PRINT search(root, "DevOps")
FOR EACH c IN ["DevOps", "Testing", "Java"]
    IF search(root, c) THEN
        PRINT c, "already exists"
    ELSE
        root ← insert(root, c)
        PRINT c, "inserted"
PRINT "Inorder Traversal:"
inorder(root)
```
## Dry Run
<img width="3893" height="2752" alt="tree" src="https://github.com/user-attachments/assets/1e355283-dc14-4edd-b9b0-bdf0f373228e" />


