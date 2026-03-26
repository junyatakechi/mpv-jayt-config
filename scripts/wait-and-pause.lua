mp.register_event("file-loaded", function()
    -- 最初はミュートして再生（デコード初期化）
    mp.set_property_bool("mute", true)
    mp.set_property_bool("pause", false)

    -- 1秒後に先頭に戻して一時停止、ミュート解除
    mp.add_timeout(1, function()
        mp.commandv("seek", "0", "absolute")
        mp.set_property_bool("pause", true)
        mp.set_property_bool("mute", false)
    end)
end)