package com.safini.app

import org.junit.Assert.*
import org.junit.Test

class SpacesTest {
    @Test fun samsungSpacesByTheirFixedUserIds() {
        assertEquals("secure_folder", Spaces.kind(null, false, 150, "samsung"))
        assertEquals("secure_folder", Spaces.kind("android.os.usertype.profile.MANAGED", false, 150, "samsung"))
        assertEquals("clone", Spaces.kind(null, false, 95, "samsung"))
        assertEquals("other", Spaces.kind(null, false, 150, "Google"))
    }

    @Test fun xiaomiDualApps() {
        assertEquals("clone", Spaces.kind(null, false, 999, "Xiaomi"))
        assertEquals("clone", Spaces.kind(null, false, 999, "POCO"))
        assertEquals("other", Spaces.kind(null, false, 999, "samsung"))
    }

    @Test fun androidUserTypes() {
        assertEquals("private", Spaces.kind("android.os.usertype.profile.PRIVATE", false, 11, "Google"))
        assertEquals("clone", Spaces.kind("android.os.usertype.profile.CLONE", false, 10, "Google"))
        assertEquals("work", Spaces.kind("android.os.usertype.profile.MANAGED", false, 10, "samsung"))
    }

    @Test fun aHiddenProfileIsPrivateSpace() {
        assertEquals("private", Spaces.kind(null, true, 11, "Google"))
    }

    @Test fun anythingElseIsStillASpace() {
        assertEquals("other", Spaces.kind(null, false, 10, "OnePlus"))
        assertEquals("other", Spaces.kind(null, false, null, "samsung"))
    }

    @Test fun userIdFromTheHandle() {
        assertEquals(150, Spaces.userId("UserHandle{150}"))
        assertEquals(0, Spaces.userId("UserHandle{0}"))
        assertNull(Spaces.userId("UserHandle"))
    }
}
