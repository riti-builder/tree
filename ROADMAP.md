# Complete Learning Roadmap

## Phase 1: Foundation with Python

### 1.1 Tree Fundamentals
- **Concepts**: Nodes, edges, root, leaves, height, depth
- **Why trees?**: Hierarchical data, search efficiency, real-world modeling
- **Visual examples**: File systems, organization charts, DOM
- **Big O analysis**: Why trees beat arrays/lists for certain operations

### 1.2 Binary Search Trees
- **Core operations**: Search O(log n), insert, delete
- **Traversals**: Inorder, preorder, postorder, level-order
- **Balance problem**: Worst case O(n) when unbalanced
- **Real use**: In-memory caching, simple indexing

### 1.3 Self-Balancing Trees (Conceptual)
- **AVL trees**: Strict balancing, height difference ≤ 1
- **Red-Black trees**: Used in Linux kernel, C++ std::map
- **Why balance matters**: Guaranteed O(log n) operations

### 1.4 B-Trees and B+ Trees
- **Disk-aware design**: Minimize disk seeks
- **Node structure**: Multiple keys per node (100s to 1000s)
- **Database indexing**: PostgreSQL, MySQL internals
- **B+ tree optimization**: All values in leaves, linked list for scans

### 1.5 Tries (Prefix Trees)
- **String indexing**: O(m) search where m = string length
- **Applications**: Autocomplete, spell check, IP routing
- **Compressed tries**: Radix trees, PATRICIA tries
- **Real systems**: HTTP routers, network routing tables

## Phase 2: Rust Implementation

### 2.1 Rust Fundamentals + BST
- **Ownership & trees**: Recursive structures with Box<T>
- **Generics**: Generic BST<T: Ord>
- **Traits**: Implementing Iterator for tree traversals
- **Error handling**: Result types for operations

### 2.2 B-Tree in Rust
- **Vec-based nodes**: Dynamic sizing
- **Persistence**: Serialization/deserialization
- **Concurrency**: Arc<RwLock<T>> for thread-safe access
- **Benchmarking**: Compare with std::collections::BTreeMap

### 2.3 Trie in Rust
- **HashMap nodes**: Children storage
- **Generic keys**: Not just strings
- **Memory optimization**: Compressed paths
- **Thread safety**: Concurrent trie access

### 2.4 Advanced Trees

#### LSM Tree (Log-Structured Merge)
- **Write optimization**: Sequential writes, no random I/O
- **Memtable + SSTables**: In-memory + disk storage
- **Compaction**: Background merging
- **Real systems**: RocksDB, Cassandra, LevelDB

#### Red-Black Tree
- **Self-balancing**: 5 properties, rotations
- **Compared to AVL**: Less strict, faster insertions
- **Implementation**: Color tracking, rebalancing

#### Segment Tree
- **Range queries**: Sum, min, max over ranges
- **Lazy propagation**: Efficient range updates
- **Applications**: Time-series databases, interval problems

#### Merkle Tree
- **Cryptographic hashing**: Verify data integrity
- **Distributed systems**: Git, blockchain, IPFS
- **Efficient sync**: Only transfer differing branches

## Phase 3: Real Projects

### Project 1: Mini Key-Value Store
```rust
// Simple storage engine with B-tree indexing
kv_store::put("user:123", data);
kv_store::get("user:123");
kv_store::range("user:100", "user:200");
```
- B-tree index for keys
- WAL (Write-Ahead Log) for durability
- Crash recovery
- Basic compaction

### Project 2: HTTP Router
```rust
// Trie-based URL routing
router.add("/api/users/:id", handler);
router.add("/api/posts/:slug/comments", handler);
router.match_route("/api/users/123"); // O(m) lookup
```
- Path parameter extraction
- Wildcard matching
- Middleware support
- Benchmark vs hash-based routing

### Project 3: Time-Series Query Engine
```rust
// Segment tree for efficient range queries
tsdb.insert(timestamp, value);
tsdb.sum(start_time, end_time);
tsdb.max(start_time, end_time);
```
- Segment tree for aggregations
- Compression for storage
- Downsampling strategies

### Project 4: LSM-Based Storage
```rust
// Write-optimized storage engine
lsm.write(key, value); // Fast sequential write
lsm.read(key);         // May read multiple levels
lsm.compact();         // Background merging
```
- Memtable (in-memory sorted)
- SSTables (sorted string tables on disk)
- Bloom filters for existence checks
- Leveled compaction strategy

## Learning Resources

### Understanding Real Systems
- **PostgreSQL B-tree**: `src/backend/access/nbtree/`
- **Linux Red-Black tree**: `lib/rbtree.c`
- **RocksDB LSM**: Facebook's implementation
- **Rust std BTreeMap**: `library/alloc/collections/btree/`

### Key Takeaways for Each Tree

| Tree Type | Time Complexity | Space | Best For | Real Example |
|-----------|----------------|-------|----------|--------------|
| BST | O(log n) avg, O(n) worst | O(n) | Simple in-memory index | Basic caching |
| Red-Black | O(log n) guaranteed | O(n) | Frequent insertions | std::map, Linux kernel |
| B-Tree | O(log n) with high fanout | O(n) | Disk-based indexing | PostgreSQL, MySQL |
| Trie | O(m) where m=key length | O(ALPHABET_SIZE * n) | Prefix operations | Autocomplete, routing |
| LSM Tree | O(1) write, O(log n) read | O(n) with compaction | Write-heavy workloads | Cassandra, RocksDB |
| Segment Tree | O(log n) query/update | O(n) | Range queries | Time-series, analytics |
| Merkle Tree | O(log n) verify | O(n) | Data integrity | Git, blockchain |

## Progress Checklist

### Phase 1: Python (Current)
- [ ] Complete fundamentals notebook
- [ ] Complete BST notebook
- [ ] Complete B-tree notebook
- [ ] Complete Trie notebook
- [ ] Understand when to use each tree

### Phase 2: Rust
- [ ] Implement BST with generics
- [ ] Implement B-tree with persistence
- [ ] Implement Trie with optimization
- [ ] Implement LSM tree basics
- [ ] Add Red-Black tree
- [ ] Add Segment tree
- [ ] Add Merkle tree

### Phase 3: Projects
- [ ] Build key-value store
- [ ] Build HTTP router
- [ ] Build time-series engine
- [ ] Build LSM storage engine
- [ ] Performance benchmarking
- [ ] Compare with production systems

---

**Start here**: `notebooks/01-fundamentals.ipynb`


