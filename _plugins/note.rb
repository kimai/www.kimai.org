module Jekyll
    # {% note "Super title!" %} Some info message. Markdown is supported! {% endnote %}
    #
    # Add "collapsed" after the title to render a collapsible box, which is closed by default
    # and opens when the title is clicked:
    # {% note "Super title!" collapsed %} Hidden until the title is clicked. {% endnote %}

    class NoteBlock < Liquid::Block
        Syntax = /\"(?<title>[^\"]*)\"(?<options>.*)/im

        def initialize(tag_name, markup, tokens)
            if markup =~ Syntax
                @title = $~[:title]
                @collapsed = $~[:options].split.include?('collapsed')
            else
                raise SyntaxError.new("Syntax Error in 'note' - Valid syntax: note \"title\" [collapsed]")
            end
            super
        end

        def render(context)
            site      = context.registers[:site]
            converter = site.find_converter_instance(Jekyll::Converters::Markdown)
            output = converter.convert(super(context))
            icon = "<i class=\"bx bxs-info-circle ms-2 me-2 text-primary fs-5\"></i>"

            unless @collapsed
                return "<div class=\"card border-primary mb-3\">
                       <p class=\"card-title bg-faded-primary p-1 mb-1\"><strong>#{icon}#{@title}</strong></p>
                       <div class=\"card-body card-note m-0 pt-3 px-3\">#{output}</div>
                   </div>"
            end

            # registers are created per rendered document, so the counter gives page-unique IDs
            context.registers[:note_counter] = (context.registers[:note_counter] || 0) + 1
            id = "note-collapse-#{context.registers[:note_counter]}"

            return "<div class=\"card border-primary mb-3 card-note-collapsible\">
                       <p class=\"card-title bg-faded-primary p-0 mb-0\"><button type=\"button\" class=\"card-note-toggle collapsed\" data-bs-toggle=\"collapse\" data-bs-target=\"##{id}\" aria-expanded=\"false\" aria-controls=\"#{id}\"><strong>#{icon}#{@title}</strong><i class=\"bx bx-chevron-down card-note-toggle-icon fs-4 ms-auto me-2\" aria-hidden=\"true\"></i></button></p>
                       <div id=\"#{id}\" class=\"collapse\"><div class=\"card-body card-note m-0 pt-3 px-3\">#{output}</div></div>
                   </div>"
        end

    end

end

Liquid::Template.register_tag('note', Jekyll::NoteBlock)
