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
    private let eventObject = HashMap<String, (T)->Unit>()


    // Subscribe only once flag.
    private var flagOnce: ArrayList<String> = ArrayList<String>()
    private var waitSync: ArrayList<Future<Unit>> = ArrayList<Future<Unit>>()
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
        fn(args)
        if(flagOnce.contains(eventName)){
            this.eventObject.remove(eventName)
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
    public func subscribe(eventName: String, callback: (T)->Unit): Unit{

        // Store subscriber's callback function.
        if(flagOnce.contains(eventName)) {
            throw IllegalArgumentException("eventName is one-time subscription ")
        }
        this.eventObject.put(eventName,callback)
        
    }

    /*
     * The Function is unsubscribe from events
     *
     * @param eventName of Event name
     * @param id of the unsubscribed event
     *
     * @since 0.29.3
     */
    public func unSubscribe(eventName: String): Unit{
        match (this.eventObject.remove(eventName)) {
            case Some(v) => return ()
            case None => throw NoneValueException("none key ")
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
        this.flagOnce.append(eventName)
        // Store subscriber's callback function.
        this.eventObject.put(eventName,callback)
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
        let fut: Future<Unit> = spawn {
            subscribe(eventName,callback)
            return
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
        let fut: Future<Unit> = spawn {
            subscribeOnce(eventName,callback)
            return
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
