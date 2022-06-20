/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about eventbus.
 */
package eventbus

/**
 * The class is EventBus<T>
 * @author Thanksyjj
 * @since 0.29.3
 */
public class EventBus<T> {

    // Store event list.
    private let eventObject = LinkedHashMap<String, HashMap<Int64,(T)->Unit>>()

    // ID of the callback function list.
    private var callbackId: Int64 = 0

    // Subscribe only once flag.
    private var flagOnce: HashMap<Int64, Bool> = HashMap<Int64, Bool>()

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
            for(id in flagOnce){
                if(id[1]){
                    this.eventObject[eventName].remove(id[0])
                }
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
        this.flagOnce.put(this.callbackId, false)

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

    /*
     * The Function is subscribe only once
     *
     * @param eventName of Event name
     * @param callback of Event callbacks
     *
     * @since 0.29.3
     */
    public func subscribeOnce(eventName: String, callback: (T)-> Unit): Unit{
        if(!this.eventObject.contains(eventName)){
            let list = HashMap<Int64,(T)->Unit>()
            list.put(callbackId, callback)
            this.eventObject.put(eventName, list)
        }

        this.callbackId ++
        this.flagOnce.put(this.callbackId, true)

        // Store subscriber's callback function.
        this.eventObject[eventName].put(this.callbackId, callback)
    }

    /*
     * The Function is clear
     *
     * @param eventName of Event name
     *
     * @since 0.29.3
     */
    public func clear(eventName: String): Unit{
        // No event name is provided. All events are cleared by default.
        if(!this.eventObject.contains(eventName)){
            this.eventObject.clear()
            return
        }

        // Clear specified events.
        this.eventObject.remove(eventName)
    }
}
