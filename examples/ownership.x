```
title: Arx ownership syntax
summary: Exercise borrow operators, class copies, and weak class handles.
```

import (copy, weak, downgrade, upgrade) from stdlib.memory

class Counter:
  value: i32 = 3

  fn __copy__(self) -> Counter:
    result: Counter = Counter()
    result.value = self.value
    return result

fn append_one(values: &&list[i32]) -> none:
  values.append(1)

fn main() -> i32:
  values: list[i32] = [3]
  append_one(&&values)
  backup: auto = copy(values)
  first: &i32 = &backup[0]

  counter: Counter = Counter()
  duplicate: Counter = copy(counter)
  observer: weak[Counter] = downgrade(duplicate)
  live: Counter | none = upgrade(observer)
  assert first == 3 and len(backup) == 2
  if is_null(live):
    return 1
  assert cast(live, Counter).value == first
  return 0
