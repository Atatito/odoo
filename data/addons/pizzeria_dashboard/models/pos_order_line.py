from odoo import fields, models


class PosOrderLine(models.Model):
    _inherit = "pos.order.line"

    pizzeria_order_date = fields.Datetime(
        string="Fecha del pedido",
        related="order_id.date_order",
        store=True,
        index=True,
        readonly=True,
        help="Fecha de la operación del Punto de Venta, utilizada para analizar las cantidades por día o semana.",
    )
