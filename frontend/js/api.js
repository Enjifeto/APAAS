/*
 * File: frontend/js/api.js
 * Purpose: Central API communication module for APAAS.
 */

const API_BASE_URL = "http://localhost:8080/api";

const API = {
    async request(endpoint, options = {}) {
        const url = `${API_BASE_URL}${endpoint}`;

        const config = {
            method: options.method || "GET",
            headers: {
                "Content-Type": "application/json",
                ...(options.headers || {})
            },
            credentials: "include"
        };

        if (options.body !== undefined) {
            config.body = JSON.stringify(options.body);
        }

        try {
            const response = await fetch(url, config);

            const contentType = response.headers.get("content-type");
            let data = null;

            if (contentType && contentType.includes("application/json")) {
                data = await response.json();
            } else {
                const text = await response.text();
                data = text ? { message: text } : null;
            }

            if (!response.ok) {
                throw new Error(
                    data?.message || `Request failed: ${response.status}`
                );
            }

            return data;
        } catch (error) {
            console.error("API Error:", error);
            throw error;
        }
    },

    get(endpoint) {
        return this.request(endpoint);
    },

    post(endpoint, data) {
        return this.request(endpoint, {
            method: "POST",
            body: data
        });
    },

    put(endpoint, data) {
        return this.request(endpoint, {
            method: "PUT",
            body: data
        });
    },

    delete(endpoint) {
        return this.request(endpoint, {
            method: "DELETE"
        });
    }
};