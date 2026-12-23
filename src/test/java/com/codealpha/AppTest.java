package com.codealpha;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class AppTest {
    @Test
    void healthReportsOk() {
        assertEquals("{\"status\":\"ok\"}", App.healthJson());
    }
}
