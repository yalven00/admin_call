const mix = require('laravel-mix');
const path = require('path');
const webpack = require('webpack');

const VuetifyLoaderPlugin = require('vuetify-loader/lib/plugin');

/*
 |--------------------------------------------------------------------------
 | Mix Asset Management
 |--------------------------------------------------------------------------
 |
 | Mix provides a clean, fluent API for defining some Webpack build steps
 | for your Laravel application. By default, we are compiling the Sass
 | file for the application as well as bundling up all the JS files.
 |
 */

/*Mix.listen('configReady', config => {
    const scssRule = config.module.rules.find(r => r.test.toString() === /\.scss$/.toString())
    const scssOptions = scssRule.loaders.find(l => l.loader === 'sass-loader').options
    scssOptions.data = '@import "./resources/sass/styles.scss";'

    const sassRule = config.module.rules.find(r => r.test.toString() === /\.sass$/.toString())
    const sassOptions = sassRule.loaders.find(l => l.loader === 'sass-loader').options
    sassOptions.data = '@import "./resources/sass/styles.scss"'
})*/

mix
    .vue({
        extractVueStyles: true,
    })
    .webpackConfig({
        plugins: [new VuetifyLoaderPlugin(), new webpack.ProvidePlugin({ adapter: ['webrtc-adapter', 'default'] })],
        resolve: {
            alias: {
                '@': path.resolve(__dirname, 'resources/js/')
            }
        },
        module: {
            rules: [
                {
                    test: require.resolve('janus-gateway'),
                    loader: 'exports-loader',
                    options: {
                        exports: 'Janus',
                    },
                },
                {
                    // Matches all PHP or JSON files in `resources/lang` directory.
                    test: /resources(\\|\/)lang.+\.(php|json)$/,
                    loader: 'laravel-localization-loader',
                }
            ],
            noParse: [
                // olm takes ages for webpack to process, and it's already heavily
                // optimised, so there is little to gain by us uglifying it.
                /olm[\\/](javascript[\\/])?olm\.js$/,
            ],
        },
    })
    .js('resources/js/app.js', 'public/js')
    .sass('resources/sass/app.scss', 'public/css');
