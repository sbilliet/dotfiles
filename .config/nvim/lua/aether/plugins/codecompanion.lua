-- AI coding assistant (CodeCompanion), backed by a local llama-server
return {
    'olimorris/codecompanion.nvim',
    event = 'VeryLazy',
    dependencies = {
        'nvim-lua/plenary.nvim',
    },
    opts = {
        adapters = {
            http = {
                ['llama-server'] = function()
                    return require('codecompanion.adapters').extend('openai_compatible', {
                        env = {
                            url = 'http://localhost:9931',
                            api_key = 'NONE',
                        },
                        schema = {
                            model = {
                                default = 'local', --arbitrary
                            },
                        },
                    })
                end,
            },
        },
        interactions = {
            chat    = { adapter = 'llama-server' },
            inline  = { adapter = 'llama-server' },
            cmd     = { adapter = 'llama-server' },
        },
    },
}
