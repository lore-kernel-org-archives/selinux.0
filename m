Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492183;
	b=1uUUmUuWLLFLQE7VKhl3cV8fSjV0XwOYA1PZK+6pfjeHpks5V9v8gXD1x66KucFrFYN8
	 Co7ZcGWzJfoTbAH8siuD+vHCtC8EQ+Kw6bCQprn+S2PIf13K8NnoDg5r4A+YeRSeXdQqH
	 cBb8bcjretqwi9juXe8cSRqX3OFirAtr9Ra+wWaVlAZzwknd5o24n+vF0OHSNxu/p9WoL
	 G7F1bbtgZAY1stNg0DlkGQTIYsFCSnlTaaWMUrEHDLZOjFkCv5GN1HI3eDP0tLZs08hYO
	 6ETkQr6yp4AHnHwYqCek0Hi7Zk2gc16ivEacExFFv5yYOlNa3p9TDxzjTLtmK0HJ3fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t5QrrrdUKf+KwPBXSxx31+MWKeC/W/nGoPe4kkUfWGo=;
	b=ZQSGicIfQHuCYXxjIVkjY9Wuvu/GcZTWPYl5wvypeA6D1CNrlhAB6d6/FeChZ6sIHV8h
	 pqBBUOqPkCfHCX0RLwdjG9vJyINY8V0dm/crUHp9aoKt4TvbZcL1fz7jeg8MBh6nrq5du
	 HlCjMmSfoD8e1PlEYdddJ0vxmnk0tDAvXt3yHNeLARYkO0KJhj4UNh+H8Y6kAhrShJ1Ce
	 ZS2eA3qiFK6DxdnuZEXqZZ7t4QtX38MEarF1zyfDNLtuHaRO+M/WcH7Zbhi35GLxc1jJh
	 twajx8SHLywqk12GM7AjRbGSDVv7bBlGaMsYk0ZAJF0XW8UpoB7og6GtOHlLTS2nXMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTfzHwKS;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BB6606A69A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BB6606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTfzHwKS
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-95270c9b52eso632480485a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492182; x=1799096982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5QrrrdUKf+KwPBXSxx31+MWKeC/W/nGoPe4kkUfWGo=;
        b=CTfzHwKS9+OVVO5yqph9oR5e2T45BlIvHfKLXWLLhL2xvsHX3vHvyFYymM20rh2e+U
         AKLpG6GTD59H/kPmiZAm5dQhUOXZZlQIsxzVzR9VNfEOnfVe09HnnjMaJiXnJxYe8sB8
         6Wc8vILsWpjSEWJhgOhNwlKUsQ7ZPsVRtGIA4LlLrBL/R0teykAcXjEGi8bcZ6UAS4eH
         VtDfj6RsqvL6LZ7i3jMxKHeTxP9Lgvo9rt3TPZKXDjVYC8mgx8hLxv+8tlCBfj2w3q+d
         WQUZ+o15FRFgR68Nf7Kb/c2UC/ieV1MbRNIoGRnPXyfRph97b9dQ7j7vXPLJggkgUawk
         OVSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492182; x=1799096982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t5QrrrdUKf+KwPBXSxx31+MWKeC/W/nGoPe4kkUfWGo=;
        b=nZ43Aczc25as0AxP7bu9WckDDzrZMgrkQ4rANPPzcU5k1vgH8NjzMZYn37pTK1nUh7
         80bP7vqBgAjAJKAdtCttppnWvBQ1qRJR2xQiKOVDOL8Jo34v66g4RegfGqy+SjZh38Rj
         Cc32MD3nOmLLBWNCWIW6V/YawzV4sUgtXcfSjSLri7e0wDPbSD7IuERLKlHmT8QT6Ozu
         iic4kkPEz/ftZs8reaQ84rofzZdYEK2qDeEvcDQo79M9EPkYs6bDC9RSMwIx+kvCvvAG
         HnnHjmlImCgsdyLPd47nqYrXLznzsaPiXb73qUl1AhbLcnfnBjTpqBTXwsXWtVzP3RmL
         adfg==
X-Gm-Message-State: AB4q+uGi4rOzAGz31igqFAjej/O4JicT1aHvBAqB014gvXwG3i3XcnyH
	jduVcID0/1G45O6rR+wOSnUwE2fMAeCS/tbSum0VSw+wsWHtPtjk06g8+S/yJ/S8
X-Gm-Gg: AZFdTZdy9FxrtF7Lf2lfKC2/eoNtXX4zFRAUdSSS2THjSLD6w3Z40ncPvO6bqTXvREP
	mGJC7dDHMLO31/73wN499BfcsQxSpd5GTEXppl18Dg+ab6v+NFWasI9BO8RdsP3PdP6KWB0guSZ
	aM2hJH11V2AP8HiY4a3pKJlSaE6/WjX2leAkz2MfwU4mf5BJAOwsnwCILe9qa1CTvhiGgyL61bL
	/lYYTbCU/hu518EhQR5LPgTdzURRCT++FGwgufAccA0E/5MXxQeyBEcl5fQfeNtVgTZLmyxmHuD
	hh6pKzIUYXO6q0ST0G3Qoabpb+wM6AFQJM96kshlBG4ZILGRa4kstWoFzTB4Wdmnp0alMHqgkc3
	5Q3Jkc9k32CqYCc3QhiHPHzPNVw3PRmqK1Xa7tnNWuKN2Ta7xnzepdJaI1voCYD/JgkQaRORUGO
	SHUNuJvPBoF9WTEUeud/HV2jCLwAoRYtcpxBCowhBmCHQ8h78LeHNI64RbM93Dii+Y4sCeLxocy
	vYw6anSh9LoPq8TcAw2eShDNKDsuaLXGct3JxIfjzwYCkebq7ESoIXbLPtdqB23e7zssg6IzEPH
	hWeP8TVFQV3XcQD7zUYx6sseLBANyzKmFHkU0AN4QqmBOXSsBdMKVuD33/vhgMjAGpBraZ0zfnP
	RtkXAIhHDFqytYTQafYveecdwMVH71QFrMDW5l5sZf96MJ835HSU4/GQda0e+4A0GUVEfsftJXJ
	QpcRMYyjjCTI88/Ta1XEnnOF2zLB+dwVdxeE0CSGyY893Vp1ADMQ2A2SJR1RaJlSHuBgNd
X-Received: by 2002:a05:620a:4611:b0:94b:3ed7:1ff9 with SMTP id af79cd13be357-9562ba34213mr4082962985a.64.1798492182444;
        Mon, 28 Dec 2026 13:09:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 258/423] sepolicy: gui: read the state of the system again after Apply
Date: Mon, 28 Dec 2026 16:03:29 -0500
Message-ID: <20261228210648.3758819-258-stephen.smalley.work@gmail.com>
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

After Apply in the Users page, the page goes on with the login
mappings that were read before the change.  When only the range of a
login is changed later, the SELinux user from before is sent with the
new range: a login that was just moved from unconfined_u to staff_u is
back at unconfined_u.

sepolicy keeps the login mappings that it has read, and only reinit()
drops them.  Apply leaves that to application_selected(), which
returns before it gets there when no application is selected, as is
always so in the Users page.

Call reinit() where the changes are applied, before the lists are
filled again.

Not changed: an import of a configuration does not read the state
again either.

Reference: ANT-2026-GY3QCZ9Z
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                      |   1 +
 python/sepolicy/sepolicy/gui.py               |   1 +
 .../sepolicy/tests/test_gui_login_mappings.py | 179 ++++++++++++++++++
 3 files changed, 181 insertions(+)
 create mode 100644 python/sepolicy/tests/test_gui_login_mappings.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index f475fac04ff6..e65e027b339f 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -34,6 +34,7 @@ test:
 	@$(PYTHON) tests/test_gui_review.py -v
 	@$(PYTHON) tests/test_gui_refused_update.py -v
 	@$(PYTHON) tests/test_gui_policy_type.py -v
+	@$(PYTHON) tests/test_gui_login_mappings.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index 90818bd2af98..993c9e74d28b 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -2454,6 +2454,7 @@ class SELinuxGui():
         self.finish_init = False
         self.previously_modified_initialize(self.dbus.customized())
         self.finish_init = True
+        self.reinit()
         self.clear_filters()
         self.application_selected()
         self.new_updates()
diff --git a/python/sepolicy/tests/test_gui_login_mappings.py b/python/sepolicy/tests/test_gui_login_mappings.py
new file mode 100644
index 000000000000..3abcef480765
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_login_mappings.py
@@ -0,0 +1,179 @@
+#!/usr/bin/python3
+#
+# Check that the Users page of "sepolicy gui" lists the login mappings that
+# are in effect once changes were applied, and not the ones that sepolicy
+# cached before. A stale list is what the Modify dialog is filled from, so a
+# later change of the range alone would bring the old SELinux user back.
+#
+# This needs neither a display, the org.selinux D-Bus service nor an SELinux
+# enabled system: the widgets are placeholders and the mappings are read from
+# a throw-away seusers file.
+
+import os
+import shutil
+import sys
+import tempfile
+import unittest
+from unittest import mock
+
+import selinux
+
+# Test the sepolicy module of the source tree, without leaving files there
+sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
+sys.dont_write_bytecode = True
+
+# Only the logic of the GUI is exercised, so PyGObject and dbus-python are
+# replaced with placeholders, whether they are installed or not.
+gi = mock.MagicMock()
+sys.modules["gi"] = gi
+sys.modules["gi.repository"] = gi.repository
+dbus = mock.MagicMock()
+dbus.exceptions.DBusException = type("DBusException", (Exception,), {})
+sys.modules["dbus"] = dbus
+sys.modules["dbus.service"] = dbus.service
+sys.modules["dbus.mainloop"] = dbus.mainloop
+sys.modules["dbus.mainloop.glib"] = dbus.mainloop.glib
+
+# sepolicy imports setools at module level, but reading the login mappings
+# does not use it. Provide placeholders when setools is not available, e.g.
+# in CI.
+try:
+    import setools  # noqa: F401
+except ImportError:
+    setools = mock.MagicMock()
+    sys.modules["setools"] = setools
+    for name in ("boolquery", "portconquery", "policyrep", "objclassquery", "rbacrulequery",
+                 "rolequery", "terulequery", "typeattrquery", "typequery", "userquery"):
+        sys.modules["setools." + name] = getattr(setools, name)
+
+import sepolicy
+import sepolicy.gui
+
+# No events are ever pending for SELinuxGui.idle_func()
+sepolicy.gui.Gtk.events_pending.return_value = False
+
+
+class FakeListStore(object):
+    """The part of Gtk.ListStore that SELinuxGui.login_initialize() uses"""
+
+    def __init__(self):
+        self.rows = []
+
+    def clear(self):
+        self.rows = []
+
+    def append(self):
+        self.rows.append({})
+        return len(self.rows) - 1
+
+    def set_value(self, iter, column, value):
+        self.rows[iter][column] = value
+
+    def logins(self):
+        return [(row[0], row[1], row[2]) for row in self.rows]
+
+
+class FakeSELinuxDBus(object):
+    """Stands in for the org.selinux service: applies "login -m" to seusers"""
+
+    def __init__(self, seusers):
+        self.seusers = seusers
+
+    def customized(self):
+        return ""
+
+    def semanage(self, buf):
+        with open(self.seusers) as fd:
+            mappings = [line.strip().split(":", 2) for line in fd]
+        for command in buf.splitlines():
+            # login -m -s SEUSER -r RANGE NAME
+            rec = command.split()
+            for mapping in mappings:
+                if mapping[0] == rec[6]:
+                    mapping[1] = rec[3]
+                    mapping[2] = rec[5]
+        with open(self.seusers, "w") as fd:
+            for mapping in mappings:
+                fd.write(":".join(mapping) + "\n")
+
+
+class FakeSELinuxGui(sepolicy.gui.SELinuxGui):
+    """SELinuxGui without its window, on the Users page"""
+
+    def __init__(self, seusers):
+        self.dbus = FakeSELinuxDBus(seusers)
+        self.login_liststore = FakeListStore()
+        self.update_treestore = []
+        # No application is selected on the Users page
+        self.completion_entry.get_text.return_value = ""
+        self.opage = sepolicy.gui.LOGIN_PAGE
+        self.init_cur()
+
+    def __getattr__(self, name):
+        # Every other widget is a placeholder
+        widget = mock.MagicMock()
+        setattr(self, name, widget)
+        return widget
+
+    def modify_login_and_apply(self, name, seuser, mls_range):
+        """Modify dialog, Update and Apply"""
+        self.cur_dict["login"][name] = {"action": "-m", "seuser": seuser, "range": mls_range}
+        self.update = True
+        self.apply_changes_button_press()
+
+
+class LoginMappingsTests(unittest.TestCase):
+
+    def setUp(self):
+        self.tmpdir = tempfile.mkdtemp()
+        self.addCleanup(shutil.rmtree, self.tmpdir)
+        seusers = os.path.join(self.tmpdir, "seusers")
+        with open(seusers, "w") as fd:
+            fd.write("__default__:unconfined_u:s0-s0:c0.c1023\n")
+            fd.write("bob:unconfined_u:s0-s0:c0.c1023\n")
+
+        # SELinuxGui.reinit() also reads the file contexts of the installed
+        # policy, which are of no interest here
+        for target, attribute, value in ((selinux, "selinux_usersconf_path", seusers),
+                                         (sepolicy, "get_fcdict", {}),
+                                         (sepolicy, "get_local_file_paths", [])):
+            patcher = mock.patch.object(target, attribute, return_value=value)
+            patcher.start()
+            self.addCleanup(patcher.stop)
+
+        # Do not hand cached values to the next test
+        sepolicy.reinit()
+        self.addCleanup(sepolicy.reinit)
+        self.gui = FakeSELinuxGui(seusers)
+
+    def test_users_page_after_apply(self):
+        "Verify that the Users page lists a login mapping as it is after Apply"
+        self.gui.login_initialize()
+        self.assertIn(("bob", "unconfined_u", "s0-s0:c0.c1023"), self.gui.login_liststore.logins())
+
+        self.gui.modify_login_and_apply("bob", "staff_u", "s0-s0:c0.c1023")
+
+        # Another page was looked at, then Users again: show_users_page()
+        self.gui.login_initialize()
+        self.assertIn(("bob", "staff_u", "s0-s0:c0.c1023"), self.gui.login_liststore.logins())
+        self.assertNotIn(("bob", "unconfined_u", "s0-s0:c0.c1023"), self.gui.login_liststore.logins())
+
+    def test_show_modified_only_after_apply(self):
+        "Verify that the list filled again when Apply resets the filters is the one after Apply"
+        self.gui.login_initialize()
+        self.assertIn(("bob", "unconfined_u", "s0-s0:c0.c1023"), self.gui.login_liststore.logins())
+
+        # With "Show modified only" ticked, clear_filters() unticks it and its
+        # "toggled" handler fills the list again
+        checkbutton = self.gui.show_modified_only
+        checkbutton.get_active.return_value = False
+        checkbutton.set_active.side_effect = lambda active: self.gui.on_show_modified_only(checkbutton)
+
+        self.gui.modify_login_and_apply("bob", "staff_u", "s0-s0:c0.c1023")
+
+        self.assertIn(("bob", "staff_u", "s0-s0:c0.c1023"), self.gui.login_liststore.logins())
+        self.assertNotIn(("bob", "unconfined_u", "s0-s0:c0.c1023"), self.gui.login_liststore.logins())
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

