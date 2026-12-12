/*
 * update-classes.j
 *
 * Regenerates the list of Foundation and AppKit classes highlighted as types
 * in languages/objective-j/highlights.scm. The names come from the runtime
 * (objj_getClassList) after loading the frameworks that objj resolves, so
 * build and install Cappuccino first (jake install).
 *
 * Usage: objj Tools/zed-objective-j/scripts/update-classes.j
 */

@import <Foundation/Foundation.j>
@import <AppKit/AppKit.j>

var FS = require("fs"),
    PATH = require("path");

var BEGIN_MARKER = "; BEGIN GENERATED CLASSES",
    END_MARKER = "; END GENERATED CLASSES";

function main(args)
{
    var highlightsPath = PATH.resolve(PATH.dirname(args[0]), "../languages/objective-j/highlights.scm"),
        source = FS.readFileSync(highlightsPath, "utf8"),
        begin = source.indexOf(BEGIN_MARKER),
        end = source.indexOf(END_MARKER);

    if (begin === -1 || end === -1 || end < begin)
        throw new Error("Markers not found in " + highlightsPath);

    var classes = [];
    objj_getClassList(classes); // No length: every registered class.

    var names = classes.map(function(aClass) { return class_getName(aClass); }).sort(),
        section = [
            BEGIN_MARKER + " (scripts/update-classes.j, " + names.length + " classes)",
            "((identifier) @type",
            "  (#any-of? @type"
        ];

    names.forEach(function(aName, anIndex)
    {
        section.push("    \"" + aName + "\"" + (anIndex === names.length - 1 ? "))" : ""));
    });

    var endOfSection = source.indexOf("\n", end);

    if (endOfSection === -1)
        endOfSection = source.length;

    source = source.slice(0, begin) + section.join("\n") + "\n" + END_MARKER + source.slice(endOfSection);

    FS.writeFileSync(highlightsPath, source);
    print("Wrote " + names.length + " classes to " + highlightsPath);
}
