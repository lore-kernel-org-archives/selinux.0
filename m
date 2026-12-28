Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492196;
	b=kzmYra9P941SWaKjYMsIxgJss/sCmjRbQaBhn3h/+wmzvhqwzf1q1RbxZ5lTu5zUZ6SJ
	 ZFdc4pA7uUAdmlfy0VJyhjaoTUeqZpSceeXpm3zKJCsfyABWA+l601EW6xyj6iVLVfTL2
	 JbYDB+6e0LvtS1LNWRc48RplMiSB16bgeulXb7OfMCLLUV/Orod1wL2fkoKofRHZJnQJ5
	 X/eXJJEOnQc1FIw90RJUDlfUhqTzS9+hshrgVjCwL5wNBPCEh3H67nzq4Ej85zSgbHjTk
	 pKRmkqrmWuey0A1KJxHNf58OVMCRqCN/8gncnXa9smUF3asw3qXNhp3ponbOTt08nrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0sJFJLIfGTypcEA6t6MBuNHtkgvplOEhhx8ygSm48AA=;
	b=unwiB5Nyffsi4GzcgYjoRRyE0YmMykzfBfhDS2MLW2k9j0G4obQ3E72wPUh0UYa4eDxz
	 rsqEg6d7+I5vU2rrXKm8bfFQX29x0aUHL7OklWPOGXcmpyeC/Q1LHPKV9jqkFItXSfyUW
	 Yijk9KARcpIfReZFLwrWq+kpzXl++e4CFMQgbAPnj7UoKbtQmBHERwMS32MI0LC+RRtDR
	 b+5kaKGL0D45xgIsIzWRVe3qgdvpFoiwBTesD6g5FQMkN+j7EwteTEfI98aqLJM6U2zAi
	 FE8UoyieToW5vuKgVijhK5yvHZlO/7HmwDpH2juVZIHBCWrTBF9wd/vXi/URRcSWCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFZ9bIh0;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F82606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F82606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFZ9bIh0
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952863b7614so887843285a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492195; x=1799096995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0sJFJLIfGTypcEA6t6MBuNHtkgvplOEhhx8ygSm48AA=;
        b=yFZ9bIh084Lt4z4sotUx1X+ZfitO8rCVkRyvlAysKin+6pVqnfHZs5MJ1zW5fPRAH1
         HH+Uh8DPOXwNl2htIT73qq9pkTlI8pNA1c51dJbDxI60YilRsfwUF95hBolEK87/HPJd
         izGN94X4LVu2bD8A6HEX3MB0b3SS0IaiuzrN/mMMZw1+oTD9Q89Ed2j/BJPfKX3UNjIJ
         Lw83YQQnE7m9GiZMNb7uhqwjfjhl9sGPwmv169vtfYMuY8bU1pZzSoTIAnIgqOnt5b29
         4gPQ7sIQvKOkhUyet6cDK2qo7M/gvJSbzo5EXko1QaTfevC/+/uFW2eUmCuA4Fgq9lU4
         rX3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492195; x=1799096995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0sJFJLIfGTypcEA6t6MBuNHtkgvplOEhhx8ygSm48AA=;
        b=a4IpCEAWWYIvikCSJ0a9lEV9bLXZUakmCeUZaM6DorWn6idYE3LBxXRj58oDg1UlG8
         XZmefpa8hqQRfSEwY1YYpnNVg9MgdAPXYsvatNBrT+Z4ZxEDBv8buqxglXAvicY2F1aG
         NEiSoS7qK63SDUn81lp7440PlnQp1mzOeER/f2TjqgISOF4dtOG119x3Ba7g2MGcUdlB
         v+9SFv7Ofrp0FdLSB/RCmD7WHZtHrQewrPlHfyNNtOJK0ffms5oOKj35cyD9PWmNds3V
         hPHBoAMj4V8YnEdoTv7B7jRtszIgKy9/W3tgl2pPrbSPSO7IuZgzGZ1eqc2orpLwQPxl
         tUoQ==
X-Gm-Message-State: AB4q+uHDsXPXo/gKsXQJ/FSKrOxZi2om4ORUyKtqIeMF0kc7qqDeKOoT
	3DfTQk0Ilqv3u7U8VK20g1JEtIzbg/ls5SYDKzlQwUds6fwPBueiB7huVanvVals
X-Gm-Gg: AZFdTZdG5oMHIgyOFfhuiKMzO599lVIm5/O6BJDxFx+VvwKvVD3T8Dzrnz8BI6OaxiH
	QpW41EolpHLS6Ch/OTmKsjV/WdVj8Vh/U8MBOnB5P/cXjxmDJbXfBwA7e83zvfvFrGaa1jFOLvu
	DQvA4cZ2ksCB2Z2WYbLViweIeATzkVOQzH8M4E7uU/ui4ifxiT9+OWVdDSMwtocL6n8Oe6jtff3
	mm1UT6gRwNYO5XVEUoUuIxrb+aR5vtxN5h0T9aXHAh64TFKsEtGH2bx8scsrm1ULoiY8HZxe2Vf
	pggrruFtEjH/Kce8odk3OxNPynIP2ptvFtcK23YFtD64DemnrVCpQiyzazanOqZY/B1IINd0XiV
	KQzHacVjhqBvgrzO98Dey8LTZNDnulR1w2ISezw/5RFHbUiHBIT8iYRspRd0R9stbE4tL0DGLRg
	FEU9TgB596DljUVCLNUAeNLsjXKLqrkhI7XPLJ/a7b7C+F82OwQKpIMRHCBMx5W0w0dBS8v95Gb
	PfB95SDRbhBD5s7+EA0DLKsFTOAeR8VcLnxmsJEU2DPW2osiHXej/2E4bS5t+X7sfG0pu1MAGLm
	kmLEFuWngeN4c2Jx6GKbBbvJo8jfMQ3g8EglwylRj3RXn7f2nlzfLImtD1NkAd/7kncK8N3quSX
	T9NPnfLk66Y3iz0Cyr9mvSxraMXGnhKkpQmYKy69047z0MY4oWXFWPPNZ3u+Lu1BFeBhG+5evyZ
	r2hCFSMFf7ipf7m/0WXXirPwRqdUqmFg9+4MoGpqQ06A8KHbQQMXzJRJSv6nWY4pRJnff/
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id af79cd13be357-9562b5548f1mr4139057985a.27.1798492195064;
        Mon, 28 Dec 2026 13:09:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 280/423] gui: ask before SELinux is disabled, and relabel when it is enabled as enforcing
Date: Mon, 28 Dec 2026 16:03:51 -0500
Message-ID: <20261228210648.3758819-280-stephen.smalley.work@gmail.com>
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

On the Status page of system-config-selinux, with SELINUX=disabled in
the configuration, the choice of Enforcing as the default mode is saved
without the question about the relabel and without /.autorelabel.  The
choice of Permissive asks and schedules the relabel.  In the other
direction, the choice of Disabled on an enabled system is saved without
the question that the code has for it.

enabled_changed() compares the number of the selected row with the
constants for the modes.  The rows are Disabled, Permissive and
Enforcing, 0 to 2, and the modes are -1 to 1.  No row is DISABLED, and
"enabled < 2" is true for Disabled and Permissive.  After a No, the row
is set back with a mode for its number.

Take the mode from the row at the start of the function and use it
throughout.  Setting the row back calls the function again: return at
once when the mode is the one that is saved.

Reference: ANT-2026-LRRI8U2C
Fixes: 514af85b89ff ("policycoreutils: gui: system-config-selinux gui")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 gui/Makefile                  |   1 +
 gui/statusPage.py             |  14 +--
 gui/tests/test_status_page.py | 163 ++++++++++++++++++++++++++++++++++
 3 files changed, 173 insertions(+), 5 deletions(-)
 create mode 100644 gui/tests/test_status_page.py

diff --git a/gui/Makefile b/gui/Makefile
index cd856db287ba..cdbf428bf28f 100644
--- a/gui/Makefile
+++ b/gui/Makefile
@@ -66,6 +66,7 @@ relabel:
 test:
 	$(PYTHON) tests/test_fcontext_page.py -v
 	$(PYTHON) tests/test_booleans_page.py -v
+	$(PYTHON) tests/test_status_page.py -v
 	$(PYTHON) tests/test_config_fallback.py -v
 	$(PYTHON) tests/test_write_config.py -v
 	$(PYTHON) tests/test_modules_page.py -v
diff --git a/gui/statusPage.py b/gui/statusPage.py
index 214e65da5597..e756e540e804 100644
--- a/gui/statusPage.py
+++ b/gui/statusPage.py
@@ -150,21 +150,25 @@ class statusPage:
         self.typeHistory = menu.get_active()
 
     def enabled_changed(self, combo):
-        enabled = combo.get_active()
+        # Rows are in modearray order: the active row is the mode plus one
+        enabled = combo.get_active() - 1
+        # Restoring the row after a "No" fires "changed" a second time
+        if enabled == self.enabled:
+            return None
         type = self.get_type()
 
         if self.initEnabled != DISABLED and enabled == DISABLED:
             if self.verify(_("Changing to SELinux disabled requires a reboot.  It is not recommended.  If you later decide to turn SELinux back on, the system will be required to relabel.  If you just want to see if SELinux is causing a problem on your system, you can go to permissive mode which will only log errors and not enforce SELinux policy.  Permissive mode does not require a reboot    Do you wish to continue?")) == Gtk.ResponseType.NO:
-                combo.set_active(self.enabled)
+                combo.set_active(self.enabled + 1)
                 return None
 
-        if self.initEnabled == DISABLED and enabled < 2:
+        if self.initEnabled == DISABLED and enabled != DISABLED:
             if self.verify(_("Changing to SELinux enabled will cause a relabel of the entire file system on the next boot. Relabeling takes a long time depending on the size of the file system.  Do you wish to continue?")) == Gtk.ResponseType.NO:
-                combo.set_active(self.enabled)
+                combo.set_active(self.enabled + 1)
                 return None
             self.relabel_checkbutton.set_active(True)
 
-        self.write_selinux_config(modearray[enabled], type)
+        self.write_selinux_config(modearray[enabled + 1], type)
         self.enabled = enabled
 
     def write_selinux_config(self, enforcing, type):
diff --git a/gui/tests/test_status_page.py b/gui/tests/test_status_page.py
new file mode 100644
index 000000000000..c2c787f7c2af
--- /dev/null
+++ b/gui/tests/test_status_page.py
@@ -0,0 +1,163 @@
+#!/usr/bin/python3
+#
+# Regression test for the "System Default Enforcing Mode" menu on the Status
+# page.  Stand-ins take the place of GTK and of the selinux bindings, and
+# every file lives in a temporary directory, so that no root privileges, no
+# display and no SELinux enabled system are required.
+
+import os
+import sys
+import tempfile
+import unittest
+from unittest import mock
+from xml.etree import ElementTree
+
+GUIDIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
+# Do not leave a __pycache__ directory behind in gui/
+sys.dont_write_bytecode = True
+sys.path.insert(0, GUIDIR)
+
+YES = -8
+NO = -9
+
+gi = mock.MagicMock()
+gi.repository.Gtk.ResponseType.YES = YES
+gi.repository.Gtk.ResponseType.NO = NO
+selinux = mock.MagicMock()
+with mock.patch.dict(sys.modules, {"gi": gi, "gi.repository": gi.repository,
+                                   "selinux": selinux}):
+    import statusPage
+
+# Keep the messages untranslated whatever catalogues are installed
+statusPage._ = str
+
+# What selinux_getenforcemode() reports for each SELINUX= setting
+MODES = {"disabled": -1, "permissive": 0, "enforcing": 1}
+
+
+def mode_menu_rows():
+    ui = ElementTree.parse(os.path.join(GUIDIR, "system-config-selinux.ui"))
+    model = ui.findtext(".//object[@id='enabledOptionMenu']/property[@name='model']")
+    return [col.text.lower() for col in
+            ui.findall(".//object[@id='%s']/data/row/col" % model)]
+
+
+class Widget(mock.MagicMock):
+    """Stands in for a combo box or a check button.  Like GTK, set_active()
+    runs the connected handler before it returns if the value changed."""
+
+    active = None
+    handler = None
+
+    def connect(self, signal, handler):
+        self.handler = handler
+
+    def get_active(self):
+        return self.active
+
+    def set_active(self, active):
+        if active != self.active:
+            self.active = active
+            if self.handler:
+                self.handler(self)
+
+
+class DefaultModeTests(unittest.TestCase):
+
+    def start(self, mode):
+        directory = tempfile.TemporaryDirectory()
+        self.addCleanup(directory.cleanup)
+        root = directory.name + "/"
+        self.config = root + "config"
+        self.relabel = root + ".autorelabel"
+        os.makedirs(root + "targeted/policy")
+        with open(self.config, "w") as f:
+            f.write("SELINUX=%s\nSELINUXTYPE=targeted\n" % mode)
+
+        selinux.is_selinux_enabled.return_value = mode != "disabled"
+        selinux.security_getenforce.return_value = MODES[mode]
+        selinux.selinux_getenforcemode.return_value = [0, MODES[mode]]
+        selinux.selinux_getpolicytype.return_value = [0, "targeted"]
+        selinux.selinux_path.return_value = root
+        statusPage.SELINUX_CONFDIRS = (root,)
+        statusPage.RELABELFILE = self.relabel
+
+        widgets = {}
+        xml = mock.MagicMock()
+        xml.get_object = lambda name: widgets.setdefault(name, Widget())
+        self.page = statusPage.statusPage(xml)
+        self.menu = widgets["enabledOptionMenu"]
+        self.rows = mode_menu_rows()
+
+    def choose(self, mode, answer):
+        """Select mode in the menu, reply answer; return the questions asked"""
+        # Only one answer is on offer: asking twice raises StopIteration
+        self.page.verify = mock.Mock(side_effect=[answer])
+        self.menu.set_active(self.rows.index(mode))
+        return [call[0][0] for call in self.page.verify.call_args_list]
+
+    def check(self, mode, relabel):
+        with open(self.config) as f:
+            self.assertEqual(f.read(), "SELINUX=%s\nSELINUXTYPE=targeted\n" % mode)
+        self.assertEqual(self.menu.get_active(), self.rows.index(mode))
+        self.assertEqual(os.path.exists(self.relabel), relabel)
+
+    def test_enable_asks_and_relabels(self):
+        for mode in ("permissive", "enforcing"):
+            with self.subTest(mode=mode):
+                self.start("disabled")
+                questions = self.choose(mode, YES)
+                self.assertEqual(len(questions), 1)
+                self.assertIn("SELinux enabled", questions[0])
+                self.check(mode, True)
+
+    def test_enable_declined(self):
+        for mode in ("permissive", "enforcing"):
+            with self.subTest(mode=mode):
+                self.start("disabled")
+                self.assertEqual(len(self.choose(mode, NO)), 1)
+                self.check("disabled", False)
+
+    def test_disable_asks(self):
+        for mode in ("permissive", "enforcing"):
+            with self.subTest(mode=mode):
+                self.start(mode)
+                questions = self.choose("disabled", YES)
+                self.assertEqual(len(questions), 1)
+                self.assertIn("SELinux disabled", questions[0])
+                self.check("disabled", False)
+
+    def test_disable_declined(self):
+        for mode in ("permissive", "enforcing"):
+            with self.subTest(mode=mode):
+                self.start(mode)
+                self.assertEqual(len(self.choose("disabled", NO)), 1)
+                self.check(mode, False)
+
+    def test_no_question_while_enabled(self):
+        self.start("enforcing")
+        self.assertEqual(self.choose("permissive", NO), [])
+        self.check("permissive", False)
+        self.assertEqual(self.choose("enforcing", NO), [])
+        self.check("enforcing", False)
+
+    def test_declined_after_accepted(self):
+        self.start("disabled")
+        self.choose("permissive", YES)
+        self.assertEqual(len(self.choose("enforcing", NO)), 1)
+        self.check("permissive", True)
+
+        self.start("enforcing")
+        self.choose("permissive", YES)
+        self.assertEqual(len(self.choose("disabled", NO)), 1)
+        self.check("permissive", False)
+
+    def test_back_to_disabled(self):
+        self.start("disabled")
+        self.choose("permissive", YES)
+        self.assertEqual(self.choose("disabled", NO), [])
+        self.check("disabled", True)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

