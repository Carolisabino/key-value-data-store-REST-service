# key_value_data_store

An in-memory key-value pair data storage REST service, built with Erlang/OTP, [Cowboy](https://github.com/ninenines/cowboy) (HTTP server), and [jsx](https://github.com/talentdeficit/jsx) (JSON encoding).

Data is stored in an ETS table owned by a supervised `gen_server`, so it lives only for the lifetime of the running application — restarting the service clears the store.

```bash
Erlang/OTP 29

rebar3 3.27.0
```

## API

| Method | Path         | Description                          |
|--------|--------------|--------------------------------------|
| GET    | `/key/:key`  | Retrieve the value for `key`         |
| PUT    | `/key/:key`  | Set/overwrite the value for `key`    |
| DELETE | `/key/:key`  | Delete `key`                         |

The service listens on port **8080**.

### Examples

```bash
# Set a value
curl -X PUT localhost:8080/key/foo -d 'bar'

# Get a value
curl localhost:8080/key/foo

# Delete a value
curl -X DELETE localhost:8080/key/foo
```

## Running with Docker (recommended)

No local Erlang or rebar3 installation is required.

```bash
docker build -t key_value_data_store .
docker run -p 8080:8080 key_value_data_store
```

To run it in the background instead:
```bash
docker run -d -p 8080:8080 --name kvstore key_value_data_store
docker logs -f kvstore   # follow logs
docker stop kvstore      # stop
```

## Running locally

Requires [Erlang/OTP](https://www.erlang.org/) and [rebar3](https://rebar3.org/) installed.

```bash
rebar3 compile
rebar3 shell
```

## Testing

Unit tests (EUnit):
```bash
rebar3 eunit
```

Integration tests (Common Test):
```bash
rebar3 ct
```

## References 

* [Lern you some Erlang for great good](https://learnyousomeerlang.com/content)
* [Erlang System Documentation](https://www.erlang.org/doc/system/getting_started.html)

