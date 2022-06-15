/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about eventbus.
 */
package eventbus

public class EventBus<T> {

    // Store event list.
    private let eventObject = LinkedHashMap<String, HashMap<Int64,(T)->Unit>>()

    // ID of the callback function list
    private var callbackId: Int64 = 0

    /*
     * The Function is init constructor
     *
     * @since 0.29.3
     */
    public init(){}

    /*
     * The Function is publish events
     *
     * @param eventName of Event name
     * @param args of Event content
     *
     * @since 0.29.3
     */
    public func publish(eventName: String, args: T): Unit{
        try {
            // Execute each callback function.
            for(fn in this.eventObject[eventName]){
                fn[1](args)
            }
        }
        catch (e: Exception) {
            println(e)
            println(eventName + "Not found!")
        }

    }

    /*
     * The Function is subscribe to events
     *
     * @param eventName of Event name
     * @param callback of Event callbacks
     *
     * @since 0.29.3
     */
    public func subscribe(eventName: String, callback: (T)->Unit): Int64{

        if(!this.eventObject.contains(eventName)){
            let list = HashMap<Int64,(T)->Unit>()
            list.put(callbackId, callback)
            this.eventObject.put(eventName, list)
            return callbackId
        }

        this.callbackId ++

        // Store subscriber's callback function.
        this.eventObject[eventName].put(this.callbackId, callback)

        return this.callbackId
        
    }

    /*
     * The Function is unsubscribe from events
     *
     * @param eventName of Event name
     * @param id of the unsubscribed event
     *
     * @since 0.29.3
     */
    public func unSubscribe(eventName: String, id: Int64): Unit{
        this.eventObject[eventName].remove(id)
    }
}
