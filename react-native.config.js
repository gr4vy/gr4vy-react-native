// React Native's Swift Package Manager autolinking (React Native 0.87 and
// later) links ios/Package.swift by this name. React Native 0.88 reads
// `swiftpmConfig` in package.json instead and warns about this block, but 0.87
// reads only this block.
module.exports = {
  spm: {
    name: 'Gr4vyEmbedReactNative',
  },
}
