=begin
    FORMATS A WHOLE NUMBER WITH THE THOUSANDS SEPARATOR OF THE PAGE LANGUAGE

    {{ site.kimai_customers | number_format }}        => "7,500" (en), "7.500" (de), "7500" (es)
    {{ site.cloud_timesheets | number_format: 'fr' }} => "8 500 000" (with a narrow no-break space)
    {{ site.vc_funding | currency_format }}           => "€0" (en), "0 €" (de), "€ 0" (nl)

    The rules per language are in "number_format" of _config.yml, English is the fallback.
    Input that is not a whole number is returned unchanged.
=end
module Jekyll
  module NumberFormatFilter
    def number_format(input, lang = nil)
      digits = input.to_s.strip
      return input unless digits.match?(/\A-?\d+\z/)

      sign = digits.start_with?("-") ? "-" : ""
      digits = digits.delete("-")

      rules = number_format_rules(lang)
      return sign + digits if digits.length < rules[:min_digits]

      groups = [digits[-3..]]
      head = digits[0...-3]
      until head.empty?
        groups.unshift(head.length > rules[:size] ? head[-rules[:size]..] : head)
        head = head[0...-groups.first.length]
      end

      sign + groups.join(rules[:separator])
    end

    # an amount in Euro, the number is formatted with number_format
    def currency_format(input, lang = nil)
      number_format_rules(lang)[:currency].sub("%n", number_format(input, lang).to_s)
    end

    private

    def number_format_rules(lang)
      if lang.nil? || lang.to_s.strip.empty?
        page = @context.registers[:page] || @context["page"] || {}
        lang = page["lang"]
      end

      formats = @context.registers[:site].config["number_format"] || {}
      format = formats[lang.to_s] || formats["en"] || {}

      {
        separator: (format["separator"] || ",").to_s,
        min_digits: (format["min_digits"] || 4).to_i,
        size: format["indian"] ? 2 : 3,
        currency: (format["currency"] || "€%n").to_s,
      }
    end
  end
end

Liquid::Template.register_filter(Jekyll::NumberFormatFilter)
