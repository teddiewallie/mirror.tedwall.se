FROM archlinux:latest
RUN yes | pacman -Syy rsync
ADD mirror.sh /
ADD exclude.txt /
RUN chmod +x /mirror.sh
CMD ["/mirror.sh"]

