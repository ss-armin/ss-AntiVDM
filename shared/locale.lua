function L(key, ...)
    local lang = Locales[Config.Locale] or Locales['en']
    local str = lang[key] or Locales['en'][key] or key

    if select('#', ...) > 0 then
        return str:format(...)
    end

    return str
end
