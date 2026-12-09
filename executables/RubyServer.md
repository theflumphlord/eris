#the server built in ruby is a publicly available gem

go to [here](https://github.com/theflumphlord/ErisRubyBackend) for the public repo of the gem

to install, install ruby [here](https://www.ruby-lang.org/en/documentation/installation/)
then run
> gem install ErisRubyBackend

and

> irb

and in irb, execute the following commands:

> irb(main):001> require "ErisRubyBackend"
>=> true
>irb(main):002> s = ErisRubyBackend.new_server(8899)
>=>
>#<ErisRubyBackend::Server:0x00000225b24490b0

then, to close the server run

> s.kill_server

and to create a new one run

> s.run_server

watch here for more info: [link](https://www.youtube.com/watch?v=dQw4w9WgXcQ)
