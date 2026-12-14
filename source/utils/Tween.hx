package utils;

import flixel.tweens.FlxTween.TweenOptions;
import flixel.tweens.FlxEase.EaseFunction;
import flixel.util.typeLimit.OneOfTwo;

import Type.ValueType;

class Tween
{
    static var tweens:Map<Dynamic, Map<String, FlxTween>>;

    public static function init()
        tweens = new Map<Dynamic, Map<String, FlxTween>>();

    public static function tween(obj:Dynamic, ?props:Dynamic, ?duration:Float, ?config:OneOfTwo<EaseFunction, TweenOptions>)
    {
        if (obj == null || props == null || Type.typeof(props) != TObject)
            return;

        duration ??= Conductor.secCrochet;

        for (prop in Reflect.fields(props))
            _tween(obj, prop, Reflect.field(props, prop), duration, Type.typeof(config) == TFunction ? {ease: config} : config);
    }

    public static function cancel(obj:Dynamic, prop:String)
        tweens[obj]?.get(prop)?.cancel();

    public static function set(obj:Dynamic, props:Dynamic)
    {
        if (obj == null || props == null || Type.typeof(props) != TObject)
            return;

        for (prop in Reflect.fields(props))
            _set(obj, prop, Reflect.field(props, prop));
    }

    public static function check(obj:Dynamic, prop:String):Bool
    {
        final tween = tweens[obj]?.get(prop);

        return tween != null && !tween.finished;
    }

    public static function cancelOf(obj:Dynamic)
    {
        final map = tweens[obj];

        if (map == null)
            return;

        for (tween in map)
            tween?.cancel();
    }

    static function _tween(obj:Dynamic, prop:String, value:Dynamic, duration:Float, config:TweenOptions)
        switch (Type.typeof(value))
        {
            case TFloat, TInt:
                final mainMap = tweens[obj] ??= new Map<String, FlxTween>();

                mainMap[prop]?.cancel();

                mainMap[prop] = FlxTween.num(Reflect.getProperty(obj, prop), value, duration, config, val -> Reflect.setProperty(obj, prop, val));
                
            case TObject:
                for (rProp in Reflect.fields(value))
                    _tween(Reflect.field(obj, prop), rProp, Reflect.field(value, rProp), duration, config);

            default:
        }

    static function _set(obj:Dynamic, prop:String, value:Dynamic)
        switch (Type.typeof(value))
        {
            case TFloat, TInt:
                cancel(obj, prop);

                Reflect.setProperty(obj, prop, value);

            case TObject:
                for (rProp in Reflect.fields(value))
                    _set(Reflect.field(obj, prop), rProp, Reflect.field(value, rProp));

            default:
        }
}