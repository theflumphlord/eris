# the server built in ruby is a publicly available gem

go to [here](https://github.com/theflumphlord/ErisRubyBackend) for the public repo of the gem

to install, install ruby [here](https://www.ruby-lang.org/en/documentation/installation/)
then run
> gem install ErisRubyBackend

and

> irb

and in irb, execute the following commands:

>require "ErisRubyBackend"

>s = ErisRubyBackend.new_server(8899)

then, to close the server run

> s.kill_server

and to create a new one run

> s.run_server

watch here for more info: [link](https://www.youtube.com/watch?v=dQw4w9WgXcQ)
