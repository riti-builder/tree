# Tree Data Structures: A Practical Guide for Backend Engineers

> Learn trees through real systems, not leetcode grinding

## Why This Guide?

As a backend engineer, you've probably used systems built on trees without realizing it:
- **Databases** use B-trees for indexing (PostgreSQL, MySQL)
- **Key-value stores** use LSM trees (RocksDB, Cassandra, LevelDB)
- **Web frameworks** use tries for URL routing (Express, FastAPI)
- **Linux kernel** uses red-black trees for process scheduling
- **Distributed systems** use Merkle trees for data verification

This guide teaches you trees by building these real components, not by solving abstract problems.

## Learning Path

### Phase 1: Foundation (Python) 📚
**Current Phase** - Interactive notebooks with visualizations

1. **Fundamentals** - `notebooks/01-fundamentals.ipynb`
   - What are trees and why do they matter?
   - Tree terminology and properties
   - Visual examples of real-world tree usage

2. **Binary Search Trees** - `notebooks/02-bst-basics.ipynb`
   - Search, insert, delete operations
   - When BSTs work and when they fail
   - Real use case: in-memory indexing

3. **B-Trees** - `notebooks/03-btree-internals.ipynb`
   - Why databases use B-trees not BSTs
   - Disk-friendly data structures
   - PostgreSQL/MySQL indexing internals

4. **Tries** - `notebooks/04-trie-routing.ipynb`
   - Prefix-based searching
   - Autocomplete and routing tables
   - IP routing and URL matching

### Phase 2: Production Implementation (Rust) 🦀
**Coming Next** - Real implementations with proper error handling

- Implement each tree in Rust with generics, traits, iterators
- Learn Rust ownership while building real data structures
- Performance benchmarking and optimization

### Phase 3: Real Projects 🚀
**Practical Applications**

1. **Mini Key-Value Store** - B-tree based storage engine
2. **HTTP Router** - Trie-based path matching
3. **Time-Series DB** - Segment tree for range queries
4. **LSM Storage Engine** - Write-optimized persistence

## Quick Start

### Python Setup (Current)
```bash
# Create virtual environment
python3 -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Start Jupyter
jupyter notebook
```

### Rust Setup (Later)
```bash
# Build all implementations
cargo build --release

# Run tests
cargo test

# Run benchmarks
cargo bench
```

## Project Structure

```
tree/
├── README.md                    # You are here
├── ROADMAP.md                   # Complete learning roadmap
├── requirements.txt             # Python dependencies
├── notebooks/                   # Python learning notebooks
│   ├── 01-fundamentals.ipynb
│   ├── 02-bst-basics.ipynb
│   ├── 03-btree-internals.ipynb
│   └── 04-trie-routing.ipynb
├── rust-implementations/        # Rust code (later)
│   ├── bst/
│   ├── btree/
│   ├── trie/
│   └── projects/
└── Cargo.toml                   # Rust workspace (later)
```

## Philosophy

- **No Leetcode** - Only real system scenarios
- **Understand Why** - Not just how, but when and why to use each tree
- **Production Quality** - Proper error handling, performance considerations
- **System Design** - Learn from real systems (PostgreSQL, Linux, RocksDB)

## Progress Tracking

- [x] Project setup
- [x] Roadmap and README
- [ ] Phase 1: Python fundamentals (in progress)
- [ ] Phase 2: Rust implementations
- [ ] Phase 3: Real projects

---

**Next Step**: Open `notebooks/01-fundamentals.ipynb` to start learning!


