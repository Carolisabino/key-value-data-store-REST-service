FROM erlang:29-alpine AS builder

WORKDIR /build 

COPY . .

RUN rebar3 as prod release

FROM erlang:29-alpine

COPY --from=builder /build/_build/prod/rel/key_value_data_store /key_value_data_store

WORKDIR /key_value_data_store

EXPOSE 8080

CMD ["bin/key_value_data_store", "foreground"]
