FROM busybox

ENV APP_HOME=/app

WORKDIR $APP_HOME

COPY ./binary $APP_HOME/binary

WORKDIR $APP_HOME/binary

CMD ["./mini-rv32ima", "-f", "DownloadedImage"]

# docker build -t tiny_container .
# docker run -it tiny_container

# -- connect to containers stdio
# socat EXEC:"docker attach <container>",pty STDIO

# -- forward to tcp
# socat EXEC:"docker attach <container>",pty TCP-LISTEN:7977,bind=127.0.0.1,fork
# -- connect to port
# nc 127.0.0.1 7977

