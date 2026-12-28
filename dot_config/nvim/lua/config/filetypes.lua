-- Helm charts: mark chart templates as `helm` so helm_ls attaches instead of yamlls
-- (templates contain {{ }} and are not valid YAML). Only applies inside a dir tree with Chart.yaml.
local function in_chart(path)
  return vim.fs.root(path, 'Chart.yaml') ~= nil
end

vim.filetype.add {
  pattern = {
    ['.*/templates/.*%.ya?ml'] = {
      function(path)
        return in_chart(path) and 'helm' or nil
      end,
      { priority = 10 },
    },
    ['.*/templates/.*%.tpl'] = {
      function(path)
        return in_chart(path) and 'helm' or nil
      end,
      { priority = 10 },
    },
    -- chart values files: helm_ls understands them, plain yamlls also stays happy
    ['.*/values[^/]*%.ya?ml'] = {
      function(path)
        return in_chart(path) and 'yaml.helm-values' or nil
      end,
      { priority = 10 },
    },
  },
}
