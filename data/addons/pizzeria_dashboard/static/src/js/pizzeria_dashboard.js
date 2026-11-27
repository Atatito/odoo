/** @odoo-module **/

import { Component } from "@odoo/owl";
import { registry } from "@web/core/registry";
import { useService } from "@web/core/utils/hooks";

export class PizzeriaDashboard extends Component {
    static template = "pizzeria_dashboard.Main";

    setup() {
        this.action = useService("action");
    }

    openPointOfSale() {
        this.action.doAction("pizzeria_dashboard.action_pizzeria_pos_config");
    }

    openOrders() {
        this.action.doAction("pizzeria_dashboard.action_pizzeria_pos_orders");
    }

    openAnalysis() {
        this.action.doAction("pizzeria_dashboard.action_pizzeria_ingredient_analysis");
    }
}

registry.category("actions").add("pizzeria_dashboard.main", PizzeriaDashboard);
