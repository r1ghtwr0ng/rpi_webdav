# WebDAV server for Raspberry Pi

Simple Docker setup for running a WebDAV server on your Raspberry Pi (but it works just fine on other devices too).

Tired of hunting dependencies and writing configs? This repo’s meant to be straightforward: create a user, pick a port and backup directory, and you’re good to go.

## Usage

### Quick setup
Run the `setup.sh` script (read it first - it's short and you really shouldn't run random scripts blindly).

```bash
git clone https://github.com/r1ghtwr0ng/rpi_webdav.git
cd alpine-webdav
./setup.sh
```

That’ll guide you through creating credentials, choosing a port, and setting up a backup directory.
You don’t need root as long as your user is in the `docker` group.

### Manual setup

Prefer to do it by hand? Build the image yourself:
```bash
docker build -t alpine-webdav .
```

Run the container with your own settings:
```bash
docker run -d --name webdav \
  -p 8080:80 \
  -v /local/backup/dir:/www/dav \
  -v ./webdav.user:/config/webdav.user:ro \
  alpine-webdav
docker run -d --name webdav \
  -p 8080:80 \
  -v /local/backup/dir:/www/dav \
  -v ./webdav.user:/config/webdav.user:ro \
  alpine-webdav
```

And Bob's your uncle.

### Testing
Check if auth works. You should see a 301 redirect (instead of 401):
```bash
curl -u <user>:<pass> http://localhost:8080/dav
```

## PRs welcome
