/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights resvered.
 */

/**
 * @file
 * This file is about eventbus.
 */
package eventbus4cj
from std import collection.*



/**
 * The class is EventBus<T>
 * @author Thanksyjj
 * @since 0.29.3
 */
public class EventBus<T> {

    // Store event list.
    private var eventArray: ArrayList<(T)->Unit> = ArrayList<(T)->Unit>()
    private var NameArray: ArrayList<String> = ArrayList<String>()

    private var eventId: Int64 = 0
    private var flagOnceBool: Bool = false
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
    public func publish(eventID: Int64, args: T): Unit{
        // Execute each callback function.
        let fn = eventArray.get(eventID).getOrThrow()
        fn(args)
        if(flagOnceBool) {
            if(flagOnce.contains(NameArray[eventID])){
                this.eventArray.remove(eventID)
                this.NameArray.remove(eventID)
            }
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

        // Store subscriber's callback function.
        if(flagOnce.contains(eventName)) {
            throw IllegalArgumentException("eventName is one-time subscription ")
        }
        NameArray.append(eventName)
        this.eventArray.append(callback)
        eventId ++
        return eventId-1
        
    }

    /*
     * The Function is unsubscribe from events
     *
     * @param eventName of Event name
     * @param id of the unsubscribed event
     *
     * @since 0.29.3
     */
   public func unSubscribe(eventID: Int64): Unit{
       this.eventArray.remove(eventID)
       this.NameArray.remove(eventID)
   }

    /*
     * The Function is subscribe only once
     *
     * @param eventName of Event name
     * @param callback of Event callbacks
     *
     * @since 0.29.3
     */
    public func subscribeOnce(eventName: String, callback: (T)-> Unit): Int64{
        flagOnceBool = true
        this.flagOnce.append(eventName)
        NameArray.append(eventName)
        this.eventArray.append(callback)
        eventId ++
        return eventId-1
    }

    /*
     * The Function is clear
     *
     * @param eventName of Event name
     *
     * @since 0.29.3
     */
    public func clear(eventName: String,eventID: Int64): Unit{
        // No event name is provided. All events are cleared by default.
        if(!this.NameArray.contains(eventName)){
            this.NameArray.clear()
            this.eventArray.clear()
            return
        }

        // Clear specified events.
        this.NameArray.remove(eventID)
        this.eventArray.remove(eventID)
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
    public func subscribeAsync(eventName: String, callback: (T)->Unit): Int64{
        let fut: Future<Unit> = spawn {
            subscribe(eventName,callback)
            return
        }
        waitSync.append(fut)
        return eventId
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
    public func subscribeOnceAsync(eventName: String, callback: (T)->Unit): Int64{
        let fut: Future<Unit> = spawn {
            subscribeOnce(eventName,callback)
            return
        }
        waitSync.append(fut)
        return eventId
    }

    /**
     * The Function is waitSync
     *
     * @since 0.34.3
     */
    public func waitSyncs() {
        for (f in waitSync) {
        	f.get()
        }
        waitSync.clear()
    }
}

