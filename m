Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492184;
	b=GfjqAtwToE97k5Uf8N+ShYtZUQtf822OkStk5kT47Q6/Bqq3BDa45DfSWXq0/aPnUdrY
	 ZhgvYihYV1w49Z8yx07uGKSFNV8NBGAz0ZpcYOE/HbN/kyjpqZ+Dgp5zvU5tUZ4Yh3MBf
	 Q3zuNRJjlXIy7JuueHD1w9aT8BIZ6d7OY8ocep3bL9vEzAr/1fUCnEH77VwMnA9g7HYd6
	 1aBZW0vPr60oZ9w/yz78u97ECE5vtyicaI2fgNW/sgXGRZZlL2uU5hG8Zq9aB53p+o77O
	 ais9pkQUasMrFU8WNdQdj16lZ46MYx2wvsKHuDhVuc6LYl88K7r2su4AssXubInYq5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z8jmtLj5YOHT6xhh8lP0TbwTSeUaMwekf+OlBLT+LRs=;
	b=2TBKNW0vEosREaZBT8X9zOVgzOHvtFHV96Jlw9fjaUcrceBUZ0riJSJssOnlFYk92yuE
	 vVsvfnRRjthNN9OvauDX9jta25Oy0pKzQ33L1OcDNrIwCCmD47N5Eftyodt2lUJvPTR2L
	 VM9IWEcpkFAZDZKP/cIu1qfomC2AXFIsCM3nN88C/QOjnhpy1o+VV0FZj5wyBqRX+2nxR
	 2IDM8i+lkTOl931ZN3Q73WTj80+Xy8m7R0TuPFNnA7RecPcawKfzWCGOgpWXDa627KklX
	 OT7lwKKRJ36vdwwrY6rzdSKPYSU2XfHqVa5jX7wSnwD0k/e5/aZqjqoa87EA7Ccp6nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgdGocAj;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F533606A699
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F533606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgdGocAj
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-952968a0784so615024085a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492183; x=1799096983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z8jmtLj5YOHT6xhh8lP0TbwTSeUaMwekf+OlBLT+LRs=;
        b=mgdGocAjVITFsDYk9dV6+N4jOk0lJBV9mUi3aHQYZZ+1rP1QHRC+w0lDcdYNNRk2rM
         8ICMGwYcLJDuQEgVbdpnR5LddOzI7SDz6pcMoqO1ke070ZAUTm17hwAi5p1r8hFNTjiw
         tvy4t07NRwoyKTDh+VjpMEuyllrSG85hP0DJA6952BGZxNIEwOMDM1+cyQUd39nVZ7QZ
         qKl3fK04jw83ij8ESwPVdiiPz7d3sq8uk6OqGhVVq0OrKOsbfe8dtsxBunsoAHWGyUoM
         ounXEEXgeiZdXKJTOfG5sXmokPwgG/PuXTrwQbAZ8Lfm1hWZDy1odkadMSLxUJAK/MET
         h/bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492183; x=1799096983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z8jmtLj5YOHT6xhh8lP0TbwTSeUaMwekf+OlBLT+LRs=;
        b=wyNldAlGM1FVKXmPMyunqfVJhzB/+3lp4p5qn3IACO7iEwxkY1TSaZaOuriQ4gVbdy
         XRmZFJ4CLKOQVxDQUW4SsFWxM0Uxxyb9V0DiZ6bkkqCY8c49/aDtHwSG45wHHBBanfnF
         xS3jslGhsGEgDEn5JAMEJR03YrlQi9TIsF+vTIIUpIPDDbJMTVVuzm/9AjeLldQyfKLB
         vVssLzDQwFv01TTc4jdhlogoyC1lBt0ip1C0lIBFKtiLEkOs9XNMhCK5RV6kL6KgZjJv
         1N014t0j1ZzK8DyTzUCd3UJ017tkFUSPkbl42NgTDXjd6ESNKs2FklZN3G4CAXB4TfOk
         2oog==
X-Gm-Message-State: AB4q+uHmPj9igmq7qd8mFj64iP/V7PScuk6dyPIQB5gZbyuG965rYTwa
	qU7LZk43FgEMet9afl97TA6c1DvnwXl6spAGqHNBldR7JQ7p1ksZhTQdzR08db6G
X-Gm-Gg: AZFdTZfI6TPbRuHUniXDeZ6wlv+D6G4XhG/H83kJyuLhUKx0vUjeLL/g9SjS2eAx8wI
	4789pwBDyhIJCdV5HtwP93iYtGbf6vcg4+hxDfoSx1RV+EKVhPtObToE1JoKJ9prTzHxz8FTXsH
	7Wtrs5B8xj0A+w4Nkhb0PYEqAe0HAdtbzTZAS5gEurtwKxFQznpOavb3rhp1vM/+5wZn6rQqeGU
	OZb5XunJKCb7hYqq3ckJbMOnIzkGtd938cpu/zu1kLAjfk14sEeWUvPi9O0Oht2+5QUj2Bh9lkd
	rOJnAPyL8qQTt0QmmrYhASONG4r36GEilExAs5MjZAvCSi7p2YEwJaDnupUujaRHaTYBbNIOL49
	HP348TTpcEK5+aRllgLpVQu/E5TMQySk/C66GsHijYb5pKkq6ylI5vPkEsOaTNGOaqx98pFg/KE
	FqjcYPLCWgRDLADVLbhHKKaP1W9/duD/Eq+k9WTBzDdWNsn5qOJ+XOcjTue9Rl4yxqY6h8Xet3N
	czMK473/h2sHXsxuTuZCClOGgPJBcWYR6UJygeZdYLClBHsjtILZAqqujC6PEXvqBk61/qHJ4Xx
	f7SyT6Zl92etWyDCnRGNLH7h8ItzBnFjk0GRm6WOJ+4HKoKdb4phcwCZEKVjH7gj58uzV3iBYiH
	SHQiP250Jf2Z4ppzz1/+jB7VURsjv/XQ4ydgIOMM9gTplH0jIeQArcVMaYM1Qg9AT27rIL/k2VV
	Vsv8vLjZpZISGFO+MWKh4/8vBOALE8YrodOwbgY5vMo+k4iy7GoXA0sRp8mJ4oNc3tNHYOzlREs
	ytyR0uZwPyu5IqGPQ==
X-Received: by 2002:a05:620a:1729:b0:964:5f62:3943 with SMTP id af79cd13be357-9645f623a76mr813832785a.66.1798492183458;
        Mon, 28 Dec 2026 13:09:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 260/423] sepolicy: gui: stay in use when the customizations cannot be read after Apply
Date: Mon, 28 Dec 2026 16:03:31 -0500
Message-ID: <20261228210648.3758819-260-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Apply reads the customizations again from the D-Bus service, with the
flag finish_init cleared around the call.  When the call fails, for
instance because its authorization is refused, the exception leaves
the flag cleared for the rest of the session.  The handlers of the
Lockdown switches and of the enforcing mode return at once while it
is: the buttons move, nothing is sent to the service, and there is no
message.  An answer of Yes to "Disable ability to run unconfined
system processes?" leaves the unconfined module enabled.

Read the customizations before the flag is cleared, show the error
when that fails, and set the flag again whatever becomes of the lists
that are filled from them.

Reference: ANT-2026-SWW8D9DU
Fixes: e6a1298e5421 ("These are massive changes involved in building new GUI.")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                |  1 +
 python/sepolicy/sepolicy/gui.py         | 19 ++++--
 python/sepolicy/tests/test_gui_apply.py | 88 +++++++++++++++++++++++++
 3 files changed, 103 insertions(+), 5 deletions(-)
 create mode 100644 python/sepolicy/tests/test_gui_apply.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index e65e027b339f..8c42a90e59de 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -35,6 +35,7 @@ test:
 	@$(PYTHON) tests/test_gui_refused_update.py -v
 	@$(PYTHON) tests/test_gui_policy_type.py -v
 	@$(PYTHON) tests/test_gui_login_mappings.py -v
+	@$(PYTHON) tests/test_gui_apply.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index 993c9e74d28b..d3cb46883428 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -2451,12 +2451,21 @@ class SELinuxGui():
             self.update_the_system()
         else:
             self.revert_data()
-        self.finish_init = False
-        self.previously_modified_initialize(self.dbus.customized())
-        self.finish_init = True
         self.reinit()
-        self.clear_filters()
-        self.application_selected()
+        try:
+            customized = self.dbus.customized()
+        except dbus.exceptions.DBusException as e:
+            # The customizations could not be read again: say so, and
+            # leave the window as it is and in use
+            self.error(str(e))
+        else:
+            self.finish_init = False
+            try:
+                self.previously_modified_initialize(customized)
+            finally:
+                self.finish_init = True
+            self.clear_filters()
+            self.application_selected()
         self.new_updates()
         self.update_treestore.clear()
 
diff --git a/python/sepolicy/tests/test_gui_apply.py b/python/sepolicy/tests/test_gui_apply.py
new file mode 100644
index 000000000000..3d5cfa8265f9
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_apply.py
@@ -0,0 +1,88 @@
+# Apply in "sepolicy gui" is followed by a refresh from the D-Bus service.
+# Whatever becomes of that refresh, a later click on a Lockdown switch must
+# still be sent to the service. All modules imported by gui.py are stand-ins,
+# so no GTK, D-Bus, setools or SELinux enabled system is required.
+
+import importlib.util
+import os
+import sys
+import unittest
+from unittest.mock import MagicMock
+
+
+class DBusException(Exception):
+    pass
+
+
+for name in ["gi", "gi.repository", "dbus", "selinux", "sepolicy",
+             "sepolicy.sedbus", "sepolicy.network", "sepolicy.manpage"]:
+    sys.modules[name] = MagicMock()
+sys.modules["dbus"].exceptions.DBusException = DBusException
+
+sys.dont_write_bytecode = True
+spec = importlib.util.spec_from_file_location(
+    "gui", os.path.join(os.path.dirname(os.path.abspath(__file__)),
+                        "..", "sepolicy", "gui.py"))
+gui = importlib.util.module_from_spec(spec)
+spec.loader.exec_module(gui)
+
+
+class ApplyTests(unittest.TestCase):
+
+    def setUp(self):
+        # __init__() creates the window and enters Gtk.main(); go around it.
+        self.gui = object.__new__(gui.SELinuxGui)
+        for name in ["dbus", "window", "busy_cursor", "ready_cursor",
+                     "current_popup", "update_treestore", "update_button",
+                     "revert_button", "enable_unconfined_button",
+                     "disable_unconfined_button", "disable_permissive_button",
+                     "idle_func", "error", "clear_filters",
+                     "application_selected"]:
+            setattr(self.gui, name, MagicMock())
+        self.gui.init_cur()
+        self.gui.update = True
+        self.gui.finish_init = True
+
+    def assertLockdownWorks(self):
+        self.gui.dbus.semanage.reset_mock()
+        self.gui.enable_unconfined_button.get_active.return_value = False
+        self.gui.unconfined_toggle()
+        self.gui.dbus.semanage.assert_called_once_with("module -d unconfined")
+
+    def refresh_refused(self):
+        self.gui.dbus.customized.side_effect = DBusException("Not authorized")
+        self.gui.apply_changes_button_press()
+        self.gui.error.assert_called_once()
+        # it would only request the refused data a second time
+        self.gui.application_selected.assert_not_called()
+        self.gui.update_button.set_sensitive.assert_called_once_with(False)
+        self.gui.update_treestore.clear.assert_called_once()
+        self.assertLockdownWorks()
+
+    def test_update_refresh_refused(self):
+        self.refresh_refused()
+
+    def test_revert_refresh_refused(self):
+        self.gui.update = False
+        self.refresh_refused()
+
+    def test_refresh_not_understood(self):
+        self.gui.dbus.customized.return_value = "login"
+        with self.assertRaises(IndexError):
+            self.gui.apply_changes_button_press()
+        self.assertLockdownWorks()
+
+    def test_refresh_sends_nothing(self):
+        self.gui.update = False
+        self.gui.dbus.customized.return_value = "module -d unconfined"
+        self.gui.disable_unconfined_button.set_active.side_effect = self.gui.unconfined_toggle
+        self.gui.apply_changes_button_press()
+        self.gui.disable_unconfined_button.set_active.assert_called_once()
+        self.gui.dbus.semanage.assert_not_called()
+        self.gui.error.assert_not_called()
+        self.gui.application_selected.assert_called_once()
+        self.assertLockdownWorks()
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

