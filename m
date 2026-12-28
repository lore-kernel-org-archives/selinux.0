Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492183;
	b=r+2DkzGaTMz2NQgb6upTJLwpy0KXk5IRxZxxwcWKXbW6k7mzto/dYSN9HNssx6Bh/qNw
	 5jpQzkqWkzjnKunh0DeLf3DnXmSRCpYSi1bhbfswazlgkFslgmjHwbPNfe7FBnN3H7y45
	 J6TVig+OjQHzoN2wlQYJCptiiDLdtHEhV5fqm3C9dfSoppktqEH5jbgEy5ODwvovlIKtM
	 Ae6ZmcHTUsT6XiDeCO3yCvXuhp/IZmCEjUr9LoX9CBX/jnS8UVvUlAecpJ+Nz5SGarhzH
	 wQvSlF5VDx0bSE7kFOKce5M/qfFzcvaOE+xejUU7bIdjkFdf6B6aVa45chuPw7o4qMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6lIkkUDJHPj3yQRFLnKyt5HLh0NqbQa1wnAhyVuxxKo=;
	b=d/aemT8I2hzNBMNt9PoY9OBtR64B2S/4rza3elrvgf6Ysx0J3qeEo9EqH5/ZC2hOzLYE
	 yfSpExEs8sxLuvWoJUoW92vINaq7EQE9Aol7nm7/ECuIyopuyAFQD+NPBb/NC3MYoLMy5
	 DvWG6v56LYFxALlLP0sP2Yhd0qnq+/u8IRo3tObaX8/ndDVddUyMPfGpCoDAoRYJ3d73f
	 RZIqb1gxc/YeByjNANIP4PWZtGE/2xJtTOVvi9ieBgHPj0BMCJl5T7oixWCxo/F16bigI
	 f+l5VbR14gBkg4TrJfrRfh+vHv16F5oceXFaAqewlU82cA2E2bQgMb6IvrHteIqe0GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKjdwBfC;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B52606A699
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B52606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKjdwBfC
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56076c6532dso63017481cf.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492182; x=1799096982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6lIkkUDJHPj3yQRFLnKyt5HLh0NqbQa1wnAhyVuxxKo=;
        b=KKjdwBfCFtmvNgl4M4XjaGIVQ5gQ1ZJIWuCNRjNkH3tUBy2PL2vIc3puSzKR6RiSYA
         9sQKbZOo+yAJkXLvo7FSC39di0KVm7Cq005hG+ZRytjG5hLwnJVcPinC8KVRgD1oP+XJ
         B7V7Mdln++5bdv+RltNzyc+gnVErB+E00AebbYe27PtsOlPdHuqBhHWF26Wf7eBVNOo4
         QNkamM63usPO6l/2n0xjIfNYDhVCm/Tnloytgk8hS8PMsQsXlSeP5eziTygdTDvyJSWm
         gdxh7IoEXg2T9cvDtkNnkt05lvy0voOzEfL81C0MpNIcWlgrF2vZeB67emB1Fr+umc9l
         P/GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492182; x=1799096982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6lIkkUDJHPj3yQRFLnKyt5HLh0NqbQa1wnAhyVuxxKo=;
        b=KP3gQm71wvTHmef8lryQhMKuX8SWrA9vAxIZi0MyAynd+xs8KYu1DnIsUJZWBTC9Jn
         L+piOdSzNS+9UCIt433wwnK48QTlS5xdVDRqFuALc+n3noC0NRDuJxkr50seuyXrugKv
         n3/9q98y5N72i1mWO7Spp1ev7SZBKwXvtKcrBo8bnQ1bNDYobdY3zxyVa7BLGg5kUAYv
         2lYSbe0/7npJR8JhCD7p829MNIE1vTFf14zWZGKZEHNsT7QWx1ov5EpNyHitSS6zZmyi
         2VBJ0BUD4Buz+hWNUzV+mJFHFC4R+6iNl9OHU9z77fIyV2Nb3C2vi6axy9MJNkq6Lnph
         JZkA==
X-Gm-Message-State: AB4q+uGiDq46dwYqyjDlzkc1CCgv7mNzmszwA23PUDOq1u+qO2QzKOQz
	26kXoMj6vczBfGra/nM8bgpfIKlpiWqcHE9RK9ZnYx2O7gPKIi6/Awu8NysgmCWl
X-Gm-Gg: AZFdTZdWCFu4xZTTHAtxiYclkz42JyfvLwsrogOYVD6uISmzb/MU9CJwi/Pv4UjmqD/
	b/v0tfvMwJsbFhaCqjMWJRIDEu4AwkGv2ZbF3VG4+wtxkvjvop8aewcHGvkGTiGWn9GVWMrvUwO
	gI3l852L0xzFoqy3sgLUjBBnaCLIsn7ecoT35yOcvJF1yJ/+GiyOkLCPwggaUMZAHwrejAGjLba
	4cSVkMSiLTucHJ8AKezLd0n5rokgyqkz9Z8X57Nc20sZfHErbuC9+o47z7CAzN3gKzrmlCAGJUh
	hFNWW3VoCf8o91gifNP4rTtprwBwqeLwFPdgCOt5/n2JE11+OLgePGUHepl4uWpkqJlNbqFs0nR
	yS5XBBoJDR09WvDpxN2MoSkFl/YDx7+7wksIdgSo7oaylB102GQzqFJyglOzFPmrzOc5dC02TH1
	8zGbsSyLxoo2Zar0h8FTVq5t95fvvGs0dOFYIjphOKl0Nd7lwmqXb/05hYNI9yHg56/h/mUhXj2
	jhF04WgqmR7VZiSF58LU3Gx+OmoTt9R/4E5AeQl26gFbj7fsBYZjuVRu4TydHK3LqTgkk8M4Syl
	7YepGYMPaUULhzs9HNj6RN76Yu2v97lheJNhxc8XQnkc9vrITaLp+fdN+d3U2ZVl0xki+ioqaac
	BC6ErU8C1XDV5Shdb1cZXPRLuj+/PzJjnigoL+sRH4uAgwlRrVAaWTR6LP5/TPM8JZRng39GCiA
	ozXJh7Qe23xSiFFgRPfhBUP4dhDgL++GrUTmZ9amXpsNil2A12ao2py04ylRABw4u4NbnZWH46X
	m7vzoCmsOqY4WSksw==
X-Received: by 2002:a05:620a:2848:b0:955:3565:6e7 with SMTP id af79cd13be357-9562ac99be5mr3828468085a.36.1798492181759;
        Mon, 28 Dec 2026 13:09:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 257/423] sepolicy: gui: do not change the policy type without a relabel
Date: Mon, 28 Dec 2026 16:03:28 -0500
Message-ID: <20261228210648.3758819-257-stephen.smalley.work@gmail.com>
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

A change of the policy type in the system page makes two calls to the
D-Bus service, each with an authorization of its own: one writes the
new type to the configuration, the other asks for a relabel at the
next boot.  When the second one is refused, say because its password
prompt is dismissed, the type is changed and no relabel is asked for,
with no message, since the exception is not caught.  The page goes on
with the type from before as the one in use: selecting it again to
undo the change does nothing, and the system starts the next time
with the new policy on files that are not labeled for it.

Ask for the relabel first, and change the type only after that.  When
either call fails, show the error and put the type that is configured
back in the list.  A relabel may then be asked for with no change of
type, which is the safe side.

Reference: ANT-2026-SLMF05ZR
Fixes: e6a1298e5421 ("These are massive changes involved in building new GUI.")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                      |   1 +
 python/sepolicy/sepolicy/gui.py               |  12 +-
 python/sepolicy/tests/test_gui_policy_type.py | 134 ++++++++++++++++++
 3 files changed, 145 insertions(+), 2 deletions(-)
 create mode 100644 python/sepolicy/tests/test_gui_policy_type.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index d594fb690bcf..f475fac04ff6 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -33,6 +33,7 @@ test:
 	@$(PYTHON) tests/test_gui_format_update.py -v
 	@$(PYTHON) tests/test_gui_review.py -v
 	@$(PYTHON) tests/test_gui_refused_update.py -v
+	@$(PYTHON) tests/test_gui_policy_type.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index 92a6d1ed4256..90818bd2af98 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -2657,8 +2657,16 @@ class SELinuxGui():
             self.system_policy_type_combobox.set_active(self.typeHistory)
             return None
 
-        self.dbus.change_default_policy(self.combo_get_active_text(self.system_policy_type_combobox))
-        self.dbus.relabel_on_boot(True)
+        # Both calls are authorized separately and each may fail. Request the
+        # relabel before the policy type is rewritten, so that a new type can
+        # never be configured without a relabel pending.
+        try:
+            self.dbus.relabel_on_boot(True)
+            self.dbus.change_default_policy(self.combo_get_active_text(self.system_policy_type_combobox))
+        except dbus.exceptions.DBusException as e:
+            self.system_policy_type_combobox.set_active(self.typeHistory)
+            self.error(e)
+            return None
         self.typeHistory = self.system_policy_type_combobox.get_active()
 
     def change_default_mode(self, button):
diff --git a/python/sepolicy/tests/test_gui_policy_type.py b/python/sepolicy/tests/test_gui_policy_type.py
new file mode 100644
index 000000000000..634da384abda
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_policy_type.py
@@ -0,0 +1,134 @@
+#!/usr/bin/python3
+#
+# Exercise the handler behind the policy type combo box of "sepolicy gui":
+# the policy type must never be changed unless a relabel has been scheduled,
+# and when either of the two D-Bus calls is refused the combo box must go
+# back to the configured type. GTK, D-Bus and the policy are all replaced by
+# stand-ins, so this needs neither a display, root nor an SELinux enabled
+# system.
+
+import importlib.util
+import os
+import sys
+import unittest
+from unittest import mock
+
+GUI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "sepolicy", "gui.py")
+TYPES = ["mls", "targeted"]
+
+
+class DBusException(Exception):
+    pass
+
+
+def load_gui():
+    modules = {name: mock.MagicMock() for name in (
+        "dbus", "gi", "gi.repository", "selinux", "sepolicy",
+        "sepolicy.manpage", "sepolicy.network", "sepolicy.sedbus")}
+    modules["dbus"].exceptions.DBusException = DBusException
+    spec = importlib.util.spec_from_file_location("gui", GUI)
+    gui = importlib.util.module_from_spec(spec)
+    sys.dont_write_bytecode = True
+    with mock.patch.dict(sys.modules, modules):
+        spec.loader.exec_module(gui)
+    return gui
+
+
+class Service:
+    """Stand-in for the org.selinux service; methods named in self.refused are denied by polkit."""
+
+    def __init__(self):
+        self.policy = "targeted"
+        self.relabel = False
+        self.refused = set()
+
+    def authorize(self, method):
+        if method in self.refused:
+            raise DBusException("Not authorized")
+
+    def change_default_policy(self, value):
+        self.authorize("change_default_policy")
+        self.policy = value
+
+    def relabel_on_boot(self, value):
+        self.authorize("relabel_on_boot")
+        self.relabel = value
+
+
+class ComboBox:
+
+    def __init__(self, active, changed):
+        self.active = active
+        self.changed = changed
+
+    def get_active(self):
+        return self.active
+
+    def set_active(self, index):
+        if index != self.active:
+            self.active = index
+            self.changed(self)
+
+
+class PolicyTypeTests(unittest.TestCase):
+
+    @classmethod
+    def setUpClass(cls):
+        cls.module = load_gui()
+        cls.gui_class = cls.module.SELinuxGui
+
+    def setUp(self):
+        # SELinuxGui.__init__() would build the whole window, so skip it and
+        # provide only what the handler uses.
+        self.gui = object.__new__(self.gui_class)
+        self.gui.dbus = self.service = Service()
+        self.gui.typeHistory = TYPES.index(self.service.policy)
+        self.gui.system_policy_type_combobox = self.combobox = ComboBox(
+            self.gui.typeHistory, self.gui.change_default_policy)
+        self.gui.combo_get_active_text = lambda combobox: TYPES[combobox.get_active()]
+        # the question about the relabel is answered with Yes
+        self.gui.verify = mock.Mock(return_value=self.module.Gtk.ResponseType.YES)
+        self.gui.error = mock.Mock()
+
+    def choose(self, policy):
+        self.combobox.set_active(TYPES.index(policy))
+
+    def shown(self):
+        return TYPES[self.combobox.get_active()]
+
+    def test_change(self):
+        "Verify the policy type is changed and a relabel is scheduled"
+        self.choose("mls")
+        self.assertEqual(self.service.policy, "mls")
+        self.assertTrue(self.service.relabel)
+        self.assertEqual(self.shown(), "mls")
+        self.gui.error.assert_not_called()
+
+        self.choose("targeted")
+        self.assertEqual(self.service.policy, "targeted")
+        self.assertEqual(self.shown(), "targeted")
+
+    def assertRefused(self, method):
+        self.service.refused.add(method)
+        self.choose("mls")
+        self.assertEqual(self.service.policy, "targeted")
+        self.assertEqual(self.shown(), "targeted")
+        self.gui.error.assert_called_once()
+
+        self.service.refused.clear()
+        self.choose("mls")
+        self.assertEqual(self.service.policy, "mls")
+        self.assertTrue(self.service.relabel)
+        self.assertEqual(self.shown(), "mls")
+
+    def test_relabel_refused(self):
+        "Verify the policy type is left alone when scheduling the relabel is refused"
+        self.assertRefused("relabel_on_boot")
+
+    def test_change_refused(self):
+        "Verify the configured policy type is shown again when changing it is refused"
+        self.assertRefused("change_default_policy")
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

