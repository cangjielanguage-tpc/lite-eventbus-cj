// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

// public operator func [](key: K, value!: V)::操作添加一个entry后map.size()没有更新
// https://gitee.com/HW-PLLab/eventbus/issues/I5N870?from=project-issue

from eventbus import eventbus.*

main() {
    let map = LinkedHashMap<Int64, Int64>()
    map.put(0,0)
    map.put(-1,-1)
    map[1] = 1
    map[2] = 2
    if (map.size != 4) {
        return 1
    }
    return 0
}


