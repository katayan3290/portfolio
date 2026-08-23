const { EleventyRenderPlugin } = require("@11ty/eleventy");

module.exports = function(eleventyConfig) {
  // RenderPlugin を有効化（ファイル読み込み用）
  eleventyConfig.addPlugin(EleventyRenderPlugin);

  eleventyConfig.ignores.add("_site");

  return {
    dir: {
      input: "src",
      output: "_site"
    }
  };
};
