{
    "name": "Panel de gestión de pizzería",
    "version": "19.0.1.0.0",
    "category": "Point of Sale",
    "summary": "Panel sencillo para pedidos y análisis de ingredientes vendidos",
    "description": "Añade un panel de gestión al Punto de Venta y análisis de líneas de pedido por producto y semana, reutilizando los pedidos y productos existentes.",
    "author": "Personalización local",
    "license": "LGPL-3",
    "depends": ["point_of_sale"],
    "data": [
        "views/pizzeria_dashboard_views.xml",
    ],
    "assets": {
        "web.assets_backend": [
            "pizzeria_dashboard/static/src/js/pizzeria_dashboard.js",
            "pizzeria_dashboard/static/src/xml/pizzeria_dashboard.xml",
            "pizzeria_dashboard/static/src/scss/pizzeria_dashboard.scss",
        ],
    },
    "installable": True,
    "application": False,
}
