package utils;

import flixel.tweens.FlxTween.TweenOptions;

import Type.ValueType;

class Tween
{
    static var tweens:Map<Dynamic, Map<String, FlxTween>>;

    public static function init()
        tweens = new Map<Dynamic, Map<String, FlxTween>>();

    public static function tween(obj:Dynamic, ?props:Dynamic, ?duration:Float, ?config:TweenOptions)
    {
        if (obj == null || props == null || Type.typeof(props) != ValueType.TObject)
            return;

        for (prop in Reflect.fields(props))
            _tween(obj, prop, Reflect.field(props, prop), duration, config);
    }

    public static function cancel(obj:Dynamic, prop:String)
        tweens[obj]?.get(prop)?.cancel();

    public static function set(obj:Dynamic, props:Dynamic)
    {
        if (obj == null || props == null || Type.typeof(props) != ValueType.TObject)
            return;

        for (prop in Reflect.fields(props))
            _set(obj, prop, Reflect.field(props, prop));
    }

    static function _tween(obj:Dynamic, prop:String, value:Dynamic, duration:Float, config:TweenOptions)
        switch (Type.typeof(value))
        {
            case ValueType.TFloat, ValueType.TInt:
                final mainMap = tweens[obj] ??= new Map<String, FlxTween>();

                mainMap[prop]?.cancel();

                mainMap[prop] = FlxTween.num(Reflect.getProperty(obj, prop), value, duration, config, val -> Reflect.setProperty(obj, prop, val));
                
            case ValueType.TObject:
                for (rProp in Reflect.fields(value))
                    _tween(Reflect.field(obj, prop), rProp, Reflect.field(value, rProp), duration, config);

            default:
        }

    static function _set(obj:Dynamic, prop:String, value:Dynamic)
        switch (Type.typeof(value))
        {
            case ValueType.TFloat, ValueType.TInt:
                cancel(obj, prop);

                Reflect.setProperty(obj, prop, value);

            case ValueType.TObject:
                for (rProp in Reflect.fields(value))
                    _set(Reflect.field(obj, prop), rProp, Reflect.field(value, rProp));

            default:
        }
}