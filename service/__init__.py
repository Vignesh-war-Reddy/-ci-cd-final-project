"""Service Package"""
from flask import Flask

app = Flask(__name__)

from service import routes  # noqa: E402,F401  # pylint: disable=wrong-import-position,cyclic-import
from service.common import log_handlers  # noqa: E402  # pylint: disable=wrong-import-position

log_handlers.init_logging(app, "gunicorn.error")

app.logger.info(70 * "*")
app.logger.info(" S E R V I C E R U N N I N G ".center(70, "*"))
app.logger.info(70 * "*")
