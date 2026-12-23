Codebase Overview - jQuery 1.12.4
Repository: https://github.com/jquery/jquery (tag 1.12.4)
Language: JavaScript (AMD modules, built with Grunt)
Purpose: Cross-browser library for DOM manipulation, events, animation and Ajax
Age
First commit in the repository: March 2006
Version 1.0 tagged: August 2006
Version 1.12.4 (last 1.x release): May 2016
The 1.x line is end-of-life and receives no upstream patches
Size
Area	Files	Code	Comments	Blank	Total lines
src/	95	6,323	1,452	1,719	9,494
test/unit/	24	17,061	877	4,219	22,157

Counted with cloc. Third-party code in external/ and built files in dist/ are excluded.

Largest source files (total lines):

File	Lines
src/event.js	1,134
src/ajax.js	842
src/effects.js	640
src/manipulation.js	585
src/css.js	563
src/core.js	529
Main Dependencies
Runtime: no npm dependencies. The Sizzle 2.2.1 selector engine (about 2,100 lines) is bundled into the build.
Build: Grunt 0.4.5, Babel (grunt-babel 5.0.1), UglifyJS, RequireJS 2.1.17
Quality and testing: QUnit 1.17.1, Sinon 1.12.2, JSHint, JSCS, jsdom 5.6.1, TestSwarm
Known Issues and Pain Points
Security
CVE	Problem	Fixed upstream in
CVE-2015-9251	Cross-domain Ajax responses can be executed as script	3.0.0
CVE-2019-11358	Prototype pollution through jQuery.extend(true, ...)	3.4.0
CVE-2020-11022	XSS through htmlPrefilter in DOM manipulation methods	3.5.0
CVE-2020-11023	XSS when parsing HTML containing <option> elements	3.5.0
Technical debt
Legacy browser support: 80 Support: comments in src/ mark browser-specific workarounds, many for old Internet Explorer.
Large, complex modules: event.js and ajax.js combine many responsibilities and are risky to change.
Shared internal state: modules such as events, data and manipulation rely on private data stored through jQuery._data, which couples them.
Outdated toolchain: the build and test tools are many major versions behind and may not install cleanly on a current Node.js.
Obsolete tooling: JSCS is no longer maintained.
Upgrade cost: moving to 3.x or later introduces breaking changes for applications that depend on 1.x behavior.
Sources
Metrics: repository clone, cloc, wc and grep at tag 1.12.4
Vulnerabilities: https://github.com/ctcpip/jquery-security and https://tuxcare.com/blog/jquery-vulnerabilities/
