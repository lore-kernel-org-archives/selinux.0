Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492186;
	b=1hfOw9fnrIY+YjZk1eHF+TqFmxb5vO+Ao55ToVRc/AtVCviqh7qeT/sL65OnJeMMZkWS
	 RVrCYpIG6UpjvJ5nJ7XzOMPps1eOBoLGz0t1wp1mItdBpvWDw8beDDHlm5B7C3S+G6rLV
	 mBghY0H1d1I+0V/ff2dKQXNL9COCpwkHPV9MvF+nHWZFrRCPQXj8X/01MJr0uVodG0Kas
	 4kZZC/9MzLsS9FFv1ZgburH7oHanokNfc1/vb/WwHe3k+zL3UQjmd1xiYHI77XEVBfE3r
	 ie43+FXhfJAputvo56xhhDgSO3pP1FmhhFTOBaqfjZ5Cxr43Gn8XPUFio/sjy6Iz22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rBd+ZQLU1YZITf1dpc+mBwXUyqT0ba5oGkLyqT7SsN0=;
	b=0SA6q9Lj/zHO4PS4sMuwn/zf3kd43DqmOIdjb2ygcX+VeUGh6sm11+Vl3VuGnTDwHzpi
	 kFltRzLft5FopnwUHZyiVyF1vK3QBgPDdqMUh8KwCpX5uaMzP6I4NI6ttj+CKfFjuLv72
	 SLv/1zjefetRAsez9BWKRaAFSkJtUgeIVlZlvmnkjfwM+qqunI0VYEMLpv3unITNK42NO
	 PMkKb1Qr+vqZTp/VJefmmzOFR27f7AX3itGxF9/tExS1MvXdiaqNr3x97jf5lbtd6xNlE
	 gZUuXRKy6KBTZXgR9By+loT28t4del4qmg6osUSNeWF22mCTc4CALzD2RE0DTmxwI3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwO3EoIV;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F2C606A699
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F2C606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwO3EoIV
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952e66f8555so694993185a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492184; x=1799096984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rBd+ZQLU1YZITf1dpc+mBwXUyqT0ba5oGkLyqT7SsN0=;
        b=wwO3EoIVCPWzOsL3IWIICgE9hixKV6qhP1ICUqV8CSTaM9x1q0CT0zH7NTOWlROqME
         t/IBZQXjN867Xf28gYTJehz/BJm/GbRodDeNHDSvv7Kzn8v9lWuhtidHNdkTV5a6Wubt
         rSWWzL5ZZtV9iD2cx5jjXUc5D0G0rdHWuZUuF6qNwbcbRE0vZZRL335BMuFlRruFbQ+n
         fXiM2owt43wCE/VtwNkaINUe9WdNBhx0TPpa7VVwAGAT6tnsagl7NtgC+BWXzqLm/gSN
         XSlYqqKwyczdXjXjszzkxuJR6jD8FtWX5BgkwdzviDHxPKRKXBZbD4st+oHU4HwP5sKo
         9c8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492184; x=1799096984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rBd+ZQLU1YZITf1dpc+mBwXUyqT0ba5oGkLyqT7SsN0=;
        b=Us5ZEm+WCBf5Iw15B+z+mI61Qk4cfQugP92B3niPH1sQtOUBnNx8/9/7cQ/xF4wAhX
         Jm9vmUX2vIFVamOAPtD35SyeXng2QUvWbMbWBT8myD+hFP8CdORqoqZ0UpxvhL+UyoMB
         d5rQ46KM2rlL9tMLn7dHAehox2b0Z8Wi56np88zFAP6MHU18Yws/jE8HUTVgPJd6iZ+j
         mXH9j206xxWTGWpc0nsvqnQ+gyuC0lEiibIupg91I6Uoo/HK2dj5bZQuLRrDl11MvUj4
         eLp2IReyNaXvqpH9o0d/7ZgVKbJltbxGEpbYRuus6fIviykg8BHBJWKuGdaKpoYSj97Y
         0mhg==
X-Gm-Message-State: AB4q+uFV9DKL7MBaK3rbJK5jxu+Oj82Bs7E9+mw0JFi1dB6LErK8fJQR
	3uU9SmID3WNrchKwaxoRd8cQkwVzRmmmHW8pNunYNKnFkrSX+ZNwM5+lrJLC/HWC
X-Gm-Gg: AZFdTZdaoIyVcROKN7v/p0FcFSLIYu+md2ISltNXS4/buYz//Nnr2cqyBmDeNKR9yMH
	H4sr+NPHUXlPmv6tJffTgxd/dGa/mObrPFU9r1W+jcfUmJTKj9RbYsFM1vaeL3FOOKdBjVIOCmO
	tpUkx4PsB/shb5B0Ihu+tD2h4UWm1QySSxJt/zMjuYgC6OlIgQ/IBX0giN9xyg+Izev01fvUS1+
	BuATuFs9jDh3wqc8kuO9sVnsqFVgop6ZHHIK7TahYoOAOmcmKUeefqvL/o7+JAtu4TZpUZmQQ0d
	Iyl7PU7ByGgT3i28ibim8N4HMJ7CafHNfQGvp32MKFAGCtMejOwj1WIBKeMNWjlFBifEYIutice
	OLqpU2pXH6cEyMLpg89FgNU+s8uCNKEDC55ZtpIqmTA2V47oBvp2jMa3vmNYT/13queJ2LsQFWe
	cQVQGlhcUoK3BKI0uvGgHxH1976lQkjF6vIG7MUPNhD2+SA6rXLLgmNDDaGghzKdljcDwb3/rAZ
	qgso5QPjYQsrPD3fun1WcJDv+wfiLeCBj7lQM86zD2Us2Rq7z/iaBHgoW3BmkaMU0ZxcBm0qvQE
	Il3Q0wlHX5RGh6iMXtxQFMgQKCUYZNf79XvbfS+q0O81eFeSxUxOFehzDrEBVUwy/dFjehIdoJz
	Q0cadjOuT/FesKTH2rCflfEfJBCXjovltHTvMaHzKBkwJL23UY99dpTYB7KRF5Lp9RDzoaTAw9v
	zOmW30i+zHfmOlVJEWp59dZ4LfFt4shBX3HYnZg/0rMgLNUUQCcxhNCZjzSkrKpmntTHMH
X-Received: by 2002:a05:620a:f06:b0:952:eb7c:8b38 with SMTP id af79cd13be357-9562c4dab48mr3561857685a.32.1798492184574;
        Mon, 28 Dec 2026 13:09:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 262/423] sepolicy: gui: say so when a switch of the Lockdown page fails
Date: Mon, 28 Dec 2026 16:03:33 -0500
Message-ID: <20261228210648.3758819-262-stephen.smalley.work@gmail.com>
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

The switches for the unconfined module and for the permissive domains
send the change to the D-Bus service after the button has moved, and
do not catch the exception of a change that is refused or fails, for
instance when the password prompt is dismissed.  The page shows the
new answer for the rest of the session and the module is as it was,
with no message, and the busy cursor stays.

Catch the exception as the handler of the ptrace switch does: show the
error and select the answer from before again, without running the
handler a second time.

Reference: ANT-2026-H58VSSRU
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                   |   1 +
 python/sepolicy/sepolicy/gui.py            |  42 +++++--
 python/sepolicy/tests/test_gui_lockdown.py | 132 +++++++++++++++++++++
 3 files changed, 167 insertions(+), 8 deletions(-)
 create mode 100644 python/sepolicy/tests/test_gui_lockdown.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index 89c87aaa8629..383bac6ad518 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -37,6 +37,7 @@ test:
 	@$(PYTHON) tests/test_gui_login_mappings.py -v
 	@$(PYTHON) tests/test_gui_apply.py -v
 	@$(PYTHON) tests/test_reinit.py -v
+	@$(PYTHON) tests/test_gui_lockdown.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index d3cb46883428..f3eabd33cf68 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -2817,20 +2817,46 @@ class SELinuxGui():
         if not self.finish_init:
             return
         self.wait_mouse()
-        if self.enable_unconfined_button.get_active():
-            self.dbus.semanage("module -e unconfined")
-        else:
-            self.dbus.semanage("module -d unconfined")
+        try:
+            if self.enable_unconfined_button.get_active():
+                self.dbus.semanage("module -e unconfined")
+            else:
+                self.dbus.semanage("module -d unconfined")
+        except dbus.exceptions.DBusException as e:
+            self.error(str(e))
+            # The change was refused or failed: select the previous answer
+            # again, without running this handler a second time.
+            self.finish_init = False
+            try:
+                if self.enable_unconfined_button.get_active():
+                    self.disable_unconfined_button.set_active(True)
+                else:
+                    self.enable_unconfined_button.set_active(True)
+            finally:
+                self.finish_init = True
         self.ready_mouse()
 
     def permissive_toggle(self, *args):
         if not self.finish_init:
             return
         self.wait_mouse()
-        if self.enable_permissive_button.get_active():
-            self.dbus.semanage("module -e permissivedomains")
-        else:
-            self.dbus.semanage("module -d permissivedomains")
+        try:
+            if self.enable_permissive_button.get_active():
+                self.dbus.semanage("module -e permissivedomains")
+            else:
+                self.dbus.semanage("module -d permissivedomains")
+        except dbus.exceptions.DBusException as e:
+            self.error(str(e))
+            # The change was refused or failed: select the previous answer
+            # again, without running this handler a second time.
+            self.finish_init = False
+            try:
+                if self.enable_permissive_button.get_active():
+                    self.disable_permissive_button.set_active(True)
+                else:
+                    self.enable_permissive_button.set_active(True)
+            finally:
+                self.finish_init = True
         self.ready_mouse()
 
     def confirmation_close(self, button, *args):
diff --git a/python/sepolicy/tests/test_gui_lockdown.py b/python/sepolicy/tests/test_gui_lockdown.py
new file mode 100644
index 000000000000..dae338dea7ab
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_lockdown.py
@@ -0,0 +1,132 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# Regression test for the Lockdown page of "sepolicy gui": when the request to
+# enable or disable the unconfined or permissivedomains module fails, the
+# error has to be shown and the page has to go back to the previous answer.
+#
+# Only the two "toggled" handlers of sepolicy/gui.py are run. GTK, D-Bus,
+# setools and libselinux are replaced by stand-ins, so the test needs neither
+# a display nor a SELinux system.
+
+import importlib.util
+import os
+import sys
+import unittest
+from unittest import mock
+
+
+class DBusException(Exception):
+    pass
+
+
+def load_gui():
+    # gui.py is read from the source tree; do not leave a __pycache__ there
+    sys.dont_write_bytecode = True
+    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "sepolicy", "gui.py")
+    spec = importlib.util.spec_from_file_location("sepolicy_gui_under_test", path)
+    module = importlib.util.module_from_spec(spec)
+
+    dbus = mock.MagicMock()
+    dbus.exceptions.DBusException = DBusException
+    standins = {"dbus": dbus}
+    for name in ["gi", "gi.repository", "selinux", "sepolicy", "sepolicy.sedbus", "sepolicy.network",
+                 "sepolicy.manpage"]:
+        standins[name] = mock.MagicMock()
+    with mock.patch.dict(sys.modules, standins):
+        spec.loader.exec_module(module)
+    return module
+
+
+gui = load_gui()
+
+
+class RadioButton:
+    """One of the two radio buttons (Yes/No) of a question on the page."""
+
+    def __init__(self, active):
+        self.active = active
+        self.other = None
+        self.toggled = None
+
+    def get_active(self):
+        return self.active
+
+    def set_active(self, active):
+        # As in GTK: a radio button is only released by pressing the other one
+        # of its group, and both then emit "toggled".
+        if not active or self.active:
+            return
+        self.active = True
+        self.other.active = False
+        for button in (self.other, self):
+            if button.toggled:
+                button.toggled(button)
+
+
+class LockdownToggleTests(unittest.TestCase):
+    # handler of the "toggled" signal of enable_<name>, and the module it manages
+    questions = [("unconfined", "unconfined_toggle", "unconfined"),
+                 ("permissive", "permissive_toggle", "permissivedomains")]
+
+    def lockdown_page(self, name, handler, module_enabled):
+        window = gui.SELinuxGui.__new__(gui.SELinuxGui)
+        window.finish_init = True
+        window.dbus = mock.Mock()
+        window.error = mock.Mock()
+        window.wait_mouse = mock.Mock()
+        window.ready_mouse = mock.Mock()
+        enable = RadioButton(module_enabled)
+        disable = RadioButton(not module_enabled)
+        enable.other, disable.other = disable, enable
+        # sepolicy.glade connects the handler to the enable_<name> button only
+        enable.toggled = getattr(window, handler)
+        setattr(window, "enable_%s_button" % name, enable)
+        setattr(window, "disable_%s_button" % name, disable)
+        return window, enable, disable
+
+    def test_failed_disable_is_reported_and_not_shown(self):
+        for name, handler, module in self.questions:
+            with self.subTest(module=module):
+                window, enable, disable = self.lockdown_page(name, handler, module_enabled=True)
+                window.dbus.semanage.side_effect = DBusException("Not authorized")
+
+                disable.set_active(True)
+
+                window.dbus.semanage.assert_called_once_with("module -d %s" % module)
+                window.error.assert_called_once_with("Not authorized")
+                self.assertTrue(enable.get_active())
+                self.assertFalse(disable.get_active())
+                self.assertTrue(window.finish_init)
+                window.ready_mouse.assert_called_once_with()
+
+    def test_failed_enable_is_reported_and_not_shown(self):
+        for name, handler, module in self.questions:
+            with self.subTest(module=module):
+                window, enable, disable = self.lockdown_page(name, handler, module_enabled=False)
+                window.dbus.semanage.side_effect = DBusException("Not authorized")
+
+                enable.set_active(True)
+
+                window.dbus.semanage.assert_called_once_with("module -e %s" % module)
+                window.error.assert_called_once_with("Not authorized")
+                self.assertFalse(enable.get_active())
+                self.assertTrue(disable.get_active())
+                self.assertTrue(window.finish_init)
+                window.ready_mouse.assert_called_once_with()
+
+    def test_successful_change_is_kept(self):
+        for name, handler, module in self.questions:
+            with self.subTest(module=module):
+                window, enable, disable = self.lockdown_page(name, handler, module_enabled=True)
+
+                disable.set_active(True)
+
+                window.dbus.semanage.assert_called_once_with("module -d %s" % module)
+                window.error.assert_not_called()
+                self.assertFalse(enable.get_active())
+                self.assertTrue(disable.get_active())
+                window.ready_mouse.assert_called_once_with()
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

