package core.macros;

import haxe.macro.Context;
import haxe.macro.Compiler;

class ImportsMacro
{
	public static function init()
	{
        #if ALLOW_ALL_CLASSES
        var packs:Array<String> = [
            'sys',
            'sys.io',

            'lime.app',
            'lime.graphics',
            'lime.math',
            'lime.media',
            'lime.net',
            'lime.system',
            'lime.text',
            'lime.ui',
            'lime.utils',
            
            'openfl',
            'openfl.desktop',
            'openfl.display',
            'openfl.display3D',
            'openfl.errors',
            'openfl.events',
            'openfl.external',
            'openfl.filesystem',
            'openfl.filters',
            'openfl.geom',
            'openfl.globalization',
            'openfl.media',
            'openfl.net',
            'openfl.permissions',
            'openfl.printing',
            'openfl.profiler',
            'openfl.security',
            'openfl.sensors',
            'openfl.system',
            'openfl.text',
            'openfl.ui',
            'openfl.utils',

            'flixel.util',
            'flixel.ui',
            'flixel.tweens',
            'flixel.tile',
            'flixel.text',
            'flixel.sound',
            'flixel.path',
            'flixel.math',
            'flixel.input',
            'flixel.group',
            'flixel.graphics',
            'flixel.effects',
            'flixel.effects.particles',
            'flixel.animation',

            'flixel.addons.api',
            'flixel.addons.display',
            'flixel.addons.display.shapes',
            'flixel.addons.effects',
            'flixel.addons.ui',
            'flixel.addons.plugin',
            'flixel.addons.text',
            'flixel.addons.transition',
            'flixel.addons.util',
            'flixel.addons.editors.ogmo',

            'utils',

            'com.yagp',

            'foxlite',
            'foxlite.animation',
            'foxlite.animation.data',
            'foxlite.animation.layering',
            'foxlite.color',
            'foxlite.culling',
            'foxlite.environment',
            'foxlite.extras',
            'foxlite.flixel',
            'foxlite.group',
            'foxlite.instancing',
            'foxlite.lights',
            'foxlite.lights.uniform',
            'foxlite.loaders',
            'foxlite.macro',
            'foxlite.material',
            'foxlite.math',
            'foxlite.mesh',
            'foxlite.polyfill',
            'foxlite.post',
            'foxlite.renderer',
            'foxlite.skin',
            'foxlite.sky',
            'foxlite.stencil',
            'foxlite.system',
            'foxlite.texture',

            'hxdiscord_rpc',

            'flixel.sound.filters',
            'flixel.sound.filters.effects',

            'flixel.away3d',

            'animate',

            'away3d.animators',
            'away3d.animators.data',
            'away3d.animators.nodes',
            'away3d.animators.states',
            'away3d.animators.transitions',
            'away3d.bounds',
            'away3d.cameras',
            'away3d.cameras.lenses',
            'away3d.containers',
            'away3d.controllers',
            'away3d.core.base',
            'away3d.core.partition',
            'away3d.core.pick',
            'away3d.core.render',
            'away3d.core.sort',
            'away3d.debug',
            'away3d.entities',
            'away3d.events',
            'away3d.library',
            'away3d.library.assets',
            'away3d.lights',
            'away3d.lights.shadowmaps',
            'away3d.loaders',
            'away3d.loaders.misc',
            'away3d.loaders.parsers',
            'away3d.materials',
            'away3d.materials.compilation',
            'away3d.materials.methods',
            'away3d.materials.passes',
            'away3d.primitives',
            'away3d.textures',
            'away3d.tools.helpers',

            'ale.ui',
            'ale.foxlite',
            'ale.foxlite.flixel',

            'haxe.crypto',
            'haxe.display',
            'haxe.exceptions',
            'haxe.extern',
            'haxe.ds',
            'haxe.sys',
            'haxe.sys.io',
            'haxe.runtime',

            'funkin.vis',

            'utils',

            'core.input.touch',

            'funkin.visuals.objects',
            'funkin.visuals.shaders',
            'funkin.visuals.game',
            'funkin.visuals',
            'funkin.substates',
            'funkin.states',
            
            'scripting.haxe'
        ];

        for (pack in packs)
            Compiler.include(pack);
        #end
	}
}