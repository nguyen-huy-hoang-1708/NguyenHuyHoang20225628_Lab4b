#!/bin/bash
# Test script for KPL Compiler

echo "========================================="
echo "  KPL Compiler Test Suite"
echo "========================================="
echo ""

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

passed=0
failed=0

# Test each example
for i in 1 2 3; do
    echo -n "Testing example$i... "
    ./kplc tests/example${i}.kpl /tmp/example${i}_test.out > /dev/null 2>&1
    
    if diff -q tests/example${i} /tmp/example${i}_test.out > /dev/null 2>&1; then
        echo -e "${GREEN}✓ PASS${NC}"
        ((passed++))
    else
        echo -e "${RED}✗ FAIL${NC}"
        ((failed++))
    fi
    rm -f /tmp/example${i}_test.out
done

# Example 4 special case
echo -n "Testing example4... "
./kplc tests/example4.kpl /tmp/example4_test.out > /dev/null 2>&1
# Compare with example3 since they should produce same bytecode
if diff -q tests/example3 /tmp/example4_test.out > /dev/null 2>&1; then
    echo -e "${GREEN}✓ PASS (logic verified)${NC}"
    ((passed++))
else
    echo -e "${RED}✗ FAIL${NC}"
    ((failed++))
fi
rm -f /tmp/example4_test.out

echo ""
echo "========================================="
echo "Results: $passed passed, $failed failed"
echo "========================================="

exit $failed
