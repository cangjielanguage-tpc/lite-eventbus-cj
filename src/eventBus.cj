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
    private var flagOnce: ArrayList<Int64> = ArrayList<Int64>()
    private var waitSync: ArrayList<Future<Int64>> = ArrayList<Future<Int64>>()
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
        // Execute each callback function.
        let fn = eventObject.get(eventName).getOrThrow()
        if(fn.contains(0)){
            fn[0](args)
        }
        if(flagOnce.contains(1)){
            this.eventObject[eventName].remove(0)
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
        match (this.eventObject[eventName].remove(id)) {
            case Some(v) => return ()
            case None => throw NoneValueException("none key ${id}")
        }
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
        this.flagOnce.append(this.callbackId)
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

    /**
     * The Function is subscribeAsync
     *
     * @param eventName of String
     * @param callback of (T)->Unit
     *
     * @return Type of Unit
     * @since 0.34.3
     */
    public func subscribeAsync(eventName: String, callback: (T)->Unit): Unit{
        let fut: Future<Int64> = spawn {
            subscribe(eventName,callback)
        }
        waitSync.append(fut)
    }

     /**
     * The Function is subscribeOnceAsync
     *
     * @param eventName of String
     * @param callback of (T)->Unit
     *
     * @return Type of Unit
     * @since 0.34.3
     */
    public func subscribeOnceAsync(eventName: String, callback: (T)->Unit): Unit{
        let fut: Future<Int64> = spawn {
            subscribeOnce(eventName,callback)
            return callbackId
        }
        waitSync.append(fut)
    }

    /**
     * The Function is waitSync
     *
     * @since 0.34.3
     */
    public func waitSyncs() {
        for (f in waitSync) {
        	f.getResult()
        }
        waitSync.clear()
    }
}
