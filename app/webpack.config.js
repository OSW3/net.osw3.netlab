require('dotenv').config();
// const Encore = require('@symfony/webpack-encore');
const Encore = require('@symfony/webpack-encore').default;
const fs = require('fs');
const path = require('path');
const webpack = require('webpack');


/// Runtime environment
/// =============================================

if (!Encore.isRuntimeEnvironmentConfigured()) {
    Encore.configureRuntimeEnvironment(process.env.NODE_ENV || 'dev');
}


/// App Entries
/// =============================================

/// Symfony UI
// Encore.addStyleEntry('ui-styles', ['./assets/sass/ui/main.scss']);
// Encore.addEntry('ui-scripts', ['./assets/scripts/ui.js']);

/// Main scripts
Encore.addEntry('main', ['./assets/entries/front-office.js']);



/// Output rules
/// =============================================

/// Directory where compiled assets will be stored
Encore.setOutputPath('public/build/');

/// Public path used by the web server to access the output path
Encore.setPublicPath('/build');

/// Only needed for CDN's or subdirectory deploy
Encore.setManifestKeyPrefix('build/')



/// Copying rules
/// =============================================

/// Copy Audio files
Encore.copyFiles({from: './assets/audios/', to: 'audios/[path][name].[ext]'});

/// Copy Fonts files
Encore.copyFiles({from: './assets/fonts/', to: 'fonts/[path][name].[ext]'});

/// Copy Icons file
Encore.copyFiles({from: './assets/icons/', to: 'icons/[path][name].[ext]'});

/// Copy Images file
Encore.copyFiles({from: './assets/images/', to: 'images/[path][name].[ext]'});

/// Copy Videos file
Encore.copyFiles({from: './assets/videos/', to: 'videos/[path][name].[ext]'});

/// Copy Pdfs file
// Encore.copyFiles({from: './assets/pdfs/', to: 'pdfs/[path][name].[ext]'});



/// Chunk rules
/// =============================================

/// When enabled, Webpack "splits" your files into smaller pieces for greater optimization.
Encore.splitEntryChunks();

/// will require an extra script tag for runtime.js
/// but, you probably want this, unless you're building a single-page app
Encore.enableSingleRuntimeChunk();



/// Compilation rules
/// =============================================

/// Clean the output directory before rebuild assets
Encore.cleanupOutputBeforeBuild();

/// Enables notification of build end
Encore.enableBuildNotifications();

/// Generate .map files
Encore.enableSourceMaps(!Encore.isProduction());

/// Enables hashed filenames (e.g. app.abc123.css)
Encore.enableVersioning(Encore.isProduction());

/// uncomment to get integrity="..." attributes on your script & link tags
/// requires WebpackEncoreBundle 1.4 or higher
//Encore.enableIntegrityHashes(Encore.isProduction());



/// Babel settings
/// =============================================

Encore.configureBabel((config) => {
    // config.plugins.push('@babel/plugin-proposal-class-properties');
    // config.plugins.push('@babel/a-babel-plugin');
});

/// enables @babel/preset-env polyfills
// Encore.configureBabelPresetEnv((config) => {
//     config.useBuiltIns = 'entry'; // usage, entry
//     config.corejs = '3.38';
// });



/// Extra loaders
/// =============================================

/// Stimulus bridge
Encore.enableStimulusBridge('./assets/controllers.json');

/// Enables Sass/SCSS support
Encore.enableSassLoader();

/// Enables the CSS PostLoader
Encore.enablePostCssLoader();

/// uncomment if you use TypeScript
// Encore.enableTypeScriptLoader();

/// uncomment if you use React
// Encore.enableReactPreset();

/// uncomment if you're having problems with a jQuery plugin
// Encore.autoProvidejQuery()



/// Extra Plugins
/// =============================================

const cssClassMapPath = path.resolve(__dirname, process.env.CSS_OBFUSCATION_MAPPING);
const cssClassMap = fs.existsSync(cssClassMapPath) ? JSON.parse(fs.readFileSync(cssClassMapPath, 'utf8')) : {}

Encore.addPlugin(
    new webpack.DefinePlugin({
        'cssObfuscationEnabled': process.env.CSS_OBFUSCATION_ENABLED,
        'cssObfuscationMap': JSON.stringify(cssClassMap),
    })
);



/// Export WebPack settings
/// =============================================

module.exports = Encore.getWebpackConfig();
