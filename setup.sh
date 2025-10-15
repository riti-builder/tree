#!/bin/bash

# Tree Data Structures Learning Environment Setup
echo "🌳 Setting up Tree Data Structures Learning Environment"
echo "=================================================="

# Create Python virtual environment
echo "📦 Creating Python virtual environment..."
python3 -m venv venv

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Install Python dependencies
echo "📚 Installing Python dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

# Create Rust workspace (for later)
echo "🦀 Setting up Rust workspace..."
cat > Cargo.toml << EOF
[workspace]
members = [
    "rust-implementations/bst",
    "rust-implementations/btree", 
    "rust-implementations/trie",
    "rust-implementations/lsm_tree",
    "rust-implementations/projects/kv_store",
    "rust-implementations/projects/http_router",
]

[workspace.dependencies]
serde = { version = "1.0", features = ["derive"] }
serde_json = "1.0"
tokio = { version = "1.0", features = ["full"] }
clap = { version = "4.0", features = ["derive"] }
criterion = "0.5"
EOF

echo ""
echo "✅ Setup complete!"
echo ""
echo "🚀 To get started:"
echo "1. Activate the environment: source venv/bin/activate"
echo "2. Start Jupyter: jupyter notebook"
echo "3. Open: notebooks/01-fundamentals.ipynb"
echo ""
echo "📖 Read the README.md for the complete learning path"
echo "🗺️  Check ROADMAP.md for detailed progress tracking"

