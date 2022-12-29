// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

// list.insert(index: Int64, element: T):index取得边界索引时，插入的元素位置不符预期
// https://gitee.com/HW-PLLab/eventbus/issues/I5NA66?from=project-issue

from eventbus import eventbus.*

main() {
    let a = LinkedList<Int64>()
    a.append(1)
    a.append(2)
    a.append(3)
    a.append(4)
    a.append(5)
    a.append(6)
    a.insert(5, 100)
    if  (a.get(6) != 100) {
        return 1
    }
    return 0
}


