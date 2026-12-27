A pre-built Docker image is available at [Docker Hub](https://hub.docker.com/r/makerspet/oomwoo)

`jazzy-dev` is the latest build; CI also pushes each build as `jazzy-dev-<YYYYMMDD>`, to pin or go back to.
To see which commit of each OOMWOO repo an image has:

```
docker run --rm makerspet/oomwoo:jazzy-dev cat /ros_ws/src/SOURCES.txt
```

## Re-building the Docker image
If you would like to modify and/or rebuild this image:
- change your current directory in your shell to the location of this Docker file
- optionally, edit the Dockerfile as you wish

```
docker build --no-cache -t makerspet/oomwoo:jazzy-dev .
```