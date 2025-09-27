const path = require('path');

//Preferences | Languages & Frameworks | JavaScript | Webpack

module.exports = {
  resolve: {
    alias: {
      '@': path.resolve(__dirname, 'js')
    }
  }
};
