FROM odoo:17

USER root
RUN apt-get update && apt-get install -y nano python3-pip git wget

RUN mkdir -p /mnt/extra-addons
RUN chown -R odoo:odoo /mnt/extra-addons

COPY odoo.conf /etc/odoo/odoo.conf
RUN chown odoo:odoo /etc/odoo/odoo.conf

USER odoo
CMD ["odoo", "-c", "/etc/odoo/odoo.conf"]
