package com.safini.app

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class BatteryStepTest {
    @Test fun onlyAndroid15AndUpNeedTheBatteryExemption() {
        // 12-14 restart on the overlay permission, below 12 nothing is restricted.
        listOf(26, 30, 31, 34).forEach { assertFalse("sdk $it", batteryMatters(it)) }
        listOf(35, 36, 37).forEach { assertTrue("sdk $it", batteryMatters(it)) }
    }
}
