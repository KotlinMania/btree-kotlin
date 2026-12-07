# Immediate Actions - High-Value Files

Based on AST analysis, here are the concrete next steps.

## Summary

- **Files Present:** 22/23 (95.7%)
- **Function parity:** 757/894 matched (target 1039) — 84.7%
- **Class/type parity:** 92/101 matched (target 180) — 91.1%
- **Combined symbol parity:** 849/995 matched (target 1219) — 85.3%
- **Average inline-code cosine:** 0.22 (function body across 22 matched files)
- **Average documentation cosine:** 0.72 (doc text across 22 matched files)
- **Cheat-zeroed Files:** 0
- **Critical Issues:** 22 files with <0.60 function similarity
- **Needs Review:** 0 files with 0.60-0.84 function similarity
- **Excellent:** 0 files with >=0.85 function similarity

## Priority 1: Fix Incomplete High-Dependency Files

No incomplete high-dependency files detected.

## Priority 2: Port Missing High-Value Files

Critical missing files (>10 dependencies):

No missing high-value files detected.

## Detailed Work Items

Every matched file is listed below with function and type symbol parity.

### 1. borrow

- **Target:** `btree.Borrow`
- **Similarity:** 0.03
- **Dependents:** 5
- **Priority Score:** 5000509.5
- **Functions:** 4/4 matched
- **Missing functions:** _none_
- **Types:** 1/1 matched
- **Missing types:** _none_

### 2. navigate

- **Target:** `btree.Navigate`
- **Similarity:** 0.16
- **Dependents:** 1
- **Priority Score:** 1105808.4
- **Functions:** 44/54 matched (target 53)
- **Missing functions:** `is_empty`, `next_checked`, `next_back_checked`, `full_range`, `full_range`, `next_kv`, `next_unchecked`, `next_back_unchecked`, `next_unchecked`, `next_back_unchecked`
- **Types:** 4/4 matched (target 13)
- **Missing types:** _none_

### 3. dedup_sorted_iter

- **Target:** `btree.DedupSortedIter`
- **Similarity:** 0.17
- **Dependents:** 1
- **Priority Score:** 1010408.2
- **Functions:** 2/2 matched (target 6)
- **Missing functions:** _none_
- **Types:** 1/2 matched
- **Missing types:** `Item`

### 4. mem

- **Target:** `btree.Mem`
- **Similarity:** 0.40
- **Dependents:** 1
- **Priority Score:** 1000405.9
- **Functions:** 3/3 matched (target 9)
- **Missing functions:** _none_
- **Types:** 1/1 matched (target 4)
- **Missing types:** _none_

### 5. map.tests

- **Target:** `btree.MapTests`
- **Similarity:** 0.23
- **Dependents:** 0
- **Priority Score:** 630707.7
- **Functions:** 142/201 matched (target 152)
- **Missing functions:** `test_all_refs`, `try_from`, `partial_cmp`, `cmp`, `eq`, `borrow`, `eq`, `partial_cmp`, `cmp`, `assert_covariance`, `map_key`, `map_val`, `iter_key`, `iter_val`, `into_iter_key`, `into_iter_val`, `into_keys_key`, `into_keys_val`, `into_values_key`, `into_values_val`, `range_key`, `range_val`, `keys_key`, `keys_val`, `values_key`, `values_val`, `assert_sync`, `map`, `into_iter`, `into_keys`, `into_values`, `extract_if`, `iter`, `iter_mut`, `keys`, `values`, `values_mut`, `range`, `range_mut`, `entry`, `occupied_entry`, `vacant_entry`, `assert_send`, `map`, `into_iter`, `into_keys`, `into_values`, `extract_if`, `iter`, `iter_mut`, `keys`, `values`, `values_mut`, `range`, `range_mut`, `entry`, `occupied_entry`, `vacant_entry`, `rand_data`
- **Types:** 4/6 matched
- **Missing types:** `Error`, `CompositeKey`
- **Tests:** 115/115 matched

### 6. set.tests

- **Target:** `btree.SetTests`
- **Similarity:** 0.19
- **Dependents:** 0
- **Priority Score:** 388308.1
- **Functions:** 43/81 matched (target 47)
- **Missing functions:** `eq`, `partial_cmp`, `cmp`, `assert_covariance`, `set`, `iter`, `into_iter`, `range`, `assert_sync`, `set`, `iter`, `into_iter`, `range`, `extract_if`, `difference`, `intersection`, `symmetric_difference`, `union`, `assert_send`, `set`, `iter`, `into_iter`, `range`, `extract_if`, `difference`, `intersection`, `symmetric_difference`, `union`, `assert_derives`, `hash`, `eq`, `ne`, `cmp`, `min`, `max`, `clamp`, `partial_cmp`, `rand_data`
- **Types:** 2/2 matched (target 3)
- **Missing types:** _none_
- **Tests:** 31/31 matched

### 7. map

- **Target:** `btree.Map`
- **Similarity:** 0.17
- **Dependents:** 0
- **Priority Score:** 200608.3
- **Functions:** 170/186 matched (target 256)
- **Missing functions:** `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `clone`, `fmt`, `fmt`, `fmt`, `fmt`
- **Types:** 18/20 matched (target 26)
- **Missing types:** `Item`, `Output`

### 8. set

- **Target:** `btree.Set`
- **Similarity:** 0.17
- **Dependents:** 0
- **Priority Score:** 144908.3
- **Functions:** 122/133 matched (target 191)
- **Missing functions:** `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`, `fmt`
- **Types:** 14/16 matched (target 26)
- **Missing types:** `Item`, `Output`

### 9. node

- **Target:** `btree.Node`
- **Similarity:** 0.24
- **Dependents:** 0
- **Priority Score:** 24007.6
- **Functions:** 116/117 matched (target 122)
- **Missing functions:** `force`
- **Types:** 23/23 matched (target 42)
- **Missing types:** _none_

### 10. map.entry

- **Target:** `btree.MapEntry`
- **Similarity:** 0.26
- **Dependents:** 0
- **Priority Score:** 22907.4
- **Functions:** 24/25 matched (target 29)
- **Missing functions:** `fmt`
- **Types:** 3/4 matched (target 5)
- **Missing types:** `OccupiedError`

### 11. range

- **Target:** `btree.Range`
- **Similarity:** 0.09
- **Dependents:** 0
- **Priority Score:** 13209.1
- **Functions:** 25/25 matched (target 62)
- **Missing functions:** _none_
- **Types:** 6/7 matched (target 15)
- **Missing types:** `Range`

### 12. node.tests

- **Target:** `btree.NodeTests`
- **Similarity:** 0.31
- **Dependents:** 0
- **Priority Score:** 10506.9
- **Functions:** 4/5 matched (target 4)
- **Missing functions:** `test_sizes`
- **Types:** 0/0 matched (target 1)
- **Missing types:** _none_
- **Tests:** 2/2 matched

### 13. testing.ord_chaos

- **Target:** `testing.OrdChaos`
- **Similarity:** 0.12
- **Dependents:** 0
- **Priority Score:** 1508.8
- **Functions:** 11/11 matched (target 18)
- **Missing functions:** _none_
- **Types:** 4/4 matched (target 7)
- **Missing types:** _none_

### 14. testing.crash_test

- **Target:** `testing.CrashTest`
- **Similarity:** 0.14
- **Dependents:** 0
- **Priority Score:** 1508.6
- **Functions:** 12/12 matched (target 21)
- **Missing functions:** _none_
- **Types:** 3/3 matched
- **Missing types:** _none_

### 15. search

- **Target:** `btree.Search`
- **Similarity:** 0.24
- **Dependents:** 0
- **Priority Score:** 1207.6
- **Functions:** 9/9 matched (target 26)
- **Missing functions:** _none_
- **Types:** 3/3 matched (target 15)
- **Missing types:** _none_

### 16. fix

- **Target:** `btree.Fix`
- **Similarity:** 0.36
- **Dependents:** 0
- **Priority Score:** 1006.4
- **Functions:** 10/10 matched
- **Missing functions:** _none_
- **Types:** 0/0 matched (target 3)
- **Missing types:** _none_

### 17. merge_iter

- **Target:** `btree.MergeIter`
- **Similarity:** 0.19
- **Dependents:** 0
- **Priority Score:** 708.1
- **Functions:** 5/5 matched (target 8)
- **Missing functions:** _none_
- **Types:** 2/2 matched (target 4)
- **Missing types:** _none_

### 18. set_val

- **Target:** `btree.SetVal`
- **Similarity:** 0.33
- **Dependents:** 0
- **Priority Score:** 406.7
- **Functions:** 2/2 matched (target 6)
- **Missing functions:** _none_
- **Types:** 2/2 matched
- **Missing types:** _none_

### 19. testing.rng

- **Target:** `testing.Rng`
- **Similarity:** 0.16
- **Dependents:** 0
- **Priority Score:** 308.4
- **Functions:** 2/2 matched (target 7)
- **Missing functions:** _none_
- **Types:** 1/1 matched (target 2)
- **Missing types:** _none_

### 20. remove

- **Target:** `btree.Remove`
- **Similarity:** 0.29
- **Dependents:** 0
- **Priority Score:** 307.1
- **Functions:** 3/3 matched
- **Missing functions:** _none_
- **Types:** 0/0 matched
- **Missing types:** _none_

### 21. split

- **Target:** `btree.Split`
- **Similarity:** 0.34
- **Dependents:** 0
- **Priority Score:** 306.6
- **Functions:** 3/3 matched (target 4)
- **Missing functions:** _none_
- **Types:** 0/0 matched
- **Missing types:** _none_

### 22. append

- **Target:** `btree.Append`
- **Similarity:** 0.34
- **Dependents:** 0
- **Priority Score:** 106.6
- **Functions:** 1/1 matched
- **Missing functions:** _none_
- **Types:** 0/0 matched
- **Missing types:** _none_

## Success Criteria

For each file to be considered "complete":
- **Similarity ≥ 0.85** (Excellent threshold)
- All public APIs ported
- All tests ported
- Documentation ported
- port-lint header present

