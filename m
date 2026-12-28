Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492190;
	b=d+d1lFFYFViG7R1jEGmhg3RGaTgN+GlH+BrbnRspLIgrU88wfiz4snMuniBP6ztOqot6
	 JzntSXu3ncCaFj6UKLe1U7uI3tvSdrQGZ+7BorNq1Cz9rmGMkCsvZnu2FhCNAPfkKsK3l
	 qUILlY/OXhbqyHhur0PhKWsvf5+hUZcrag2h+354erBLqwq/FyvUZyJRYYPUm3zgM0O18
	 nrksKuo5LJSoKZJceKLMSYApqVG7fGbG6h6wAD0QNUsEbS0GofQaOW+SWN0jO4Lf60BaM
	 T/g1PSRpsIQpTRpdybEOJ3ZgoMObntUOEIxjzZ6dOZvBsF/DT0QzMmNV2iB95YIkgbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fitxrlmKAkO7RM2NM9/Xj7VhVNJABJxUGlka7Jvv2as=;
	b=pQwE2iKaQ9shVT9OglBwBPInloFCfdLTcSEnGC049yZuNyeAJfCM0Gg9R/bvmH4BrgCw
	 5B7MkSxIwueSXNI00BgTqw25CKA7bnTKLtGuKnhWtA3zcL5zOvCKJbT8Kj5cxRoE3O1qI
	 94JQIUkrDEPWwIKASSQ8yDjYb4hfu5ZzArO1S7PXZhuQSrXWneBClKGYQMjsByOoZBy8V
	 trGyZuiOgfOOWcS/FHB2xdXqm6aSRAVQsduJdthwc4J8Dycy62iY0+eUZA+2lg82SNaKu
	 f6HBxJk9FXldvKapUoxfnP2qYIp9fvf23i14SOAxoYpA+V+j7gCFquNQBrHUzKrQ7yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9vewxsK;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A031D606A699
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A031D606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9vewxsK
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94b0361b7cfso551697785a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492189; x=1799096989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fitxrlmKAkO7RM2NM9/Xj7VhVNJABJxUGlka7Jvv2as=;
        b=W9vewxsKMaSibAGfdTTy42W35V1nVXJFA7bi5ro/WpqyjBEKf3DzH6v2Hv/gSuNs9I
         fu65s3iIV87tb4tT2e6c6YDUslQQSYqYz4r4exA8W2ZvwI+97u5WfutUgB6/fcQoF2in
         1V+5akVHDwPcxWr0RsrLga0sP04r+jSJydrMx9aU/waN8Qqo5qyVckRjP8FyHuQvESPd
         gTxlt2vJmTo83s9FJCjMeGhdG0k5+YLO8HOMxqsrII1IZk6DprXMgj+tTnSPug8xMlvv
         EeqkjGGEgkXrXDhC4B4+nnoFRugcIzhhma1EN7BdV+hJ/Qp04djsAeHgXYwsf00jvHKw
         6Dbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492189; x=1799096989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fitxrlmKAkO7RM2NM9/Xj7VhVNJABJxUGlka7Jvv2as=;
        b=OGCRm3d4cQ5PcnmOnB+L/P51iqHrY+DUKPgsTs4bEOZJEVL2kNKh/ggnl37dCmHQh9
         el+E9WC7jO3NGoe4YNHwzn75ghLfmjKTLtI/xjJkAkQ7fBHYYv4RNY1inu7kLkJzzLBt
         W7ShGHDFuM2uUrpHGpozR8t1gC1FxWyA1Q2ShKlOos0ll7MB/J5nzErKy77Ykc8Hjx90
         dhIWD5cII/YEMn4922+VzBep2YuIcarhRxhQRooW6lZiDONtoQpLZichRBEYycEAPRYS
         FRqfU6i6zXSHpfk2OO3kketUdCY7xLyXHQar5o7YpoC/xNXtdzSrwvTRz+TgOaXJA7Py
         RtjQ==
X-Gm-Message-State: AB4q+uGW2DWLMd+NoND6h4/YuQxE9bW6M8KvNWibFgbohGhh6xufs2r5
	b55/hkb9NbH1652nViVEwWR+g6fqMux5xxKQJqTLzx8TAhRUkh5dFHd31eGZrrNo
X-Gm-Gg: AZFdTZdOk69DUgjkTpB+LQpOmfn0YjvkTs/8Kss3CgoSI6DnJiqsprceUGEXdmp+5dr
	KW8ONoLJaiXu2Ys+Lc07+ZKFqR6WIHPAFJIMyKApoV3b7gHGH/31V1YaWa268Fq+CoHduy7GB6O
	eHZB6l7npbicwtRDImOUEk8wFoLEbY5q0MeYutP1GNIo+PQ4uZWcLEf35pxcVLmEbgEySHl4Nuu
	W0i45wFiLWJqYwQib+PQMsRv9mY4AevGHAxTvQvnesGybFoYgSey8YQYFkmpnIH/6HxvNkZPRib
	1Xo30N8cfh+hImzFTm7GMrPZ09XWxGjuPHlfkqRJxWnZvvL/7r+t9YNkZrAoj8arz2iuIXV0uhF
	RoIz3ZCzHRkk4Ypy3mCBoVbD6J44iwByS05MbHm6UYXOd05+trbTLTrC6Av1IR5upZ8uKaKagym
	gVqW8muUpUBb4+MESI4sp2Rhe0x08rD4qnat7geE8FkfHwdN0HxN8hoFcp3cVoTmTQAfve9Ds0c
	cm1jjOEE6icCjdkae18a6wis517nDJ4Mt8hkLo+8aRI/Kep1TMl6l//iGo60muZyfyyvq2y6nCt
	OSFPGH67iYPrFmeFYEClw1Tq3M1MnpJ8feeUykR/WsQBTfhU4NjC0V47fAxJ1awbtwjkBZd4IvR
	V77u4hk84O2yp9gVu1+l8qXnpXf+8vSaQkhBvF7WEUfOD6ZdpmKNOnBa62HWTqpIIZITjXkuEAB
	LOqStt3CDfX9nssg8B6igvb5PEE3MA3rL6qJjkONmOwqiqAg+du92N3AhqvSDeOc2+CrkZzJiGs
	NQxeLRQ7kE/YWK6iw==
X-Received: by 2002:a05:620a:2587:b0:94e:9214:31e0 with SMTP id af79cd13be357-95627d1617emr3694325085a.4.1798492188675;
        Mon, 28 Dec 2026 13:09:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 269/423] sepolicy: gui: let Cancel close the file chooser
Date: Mon, 28 Dec 2026 16:03:40 -0500
Message-ID: <20261228210648.3758819-269-stephen.smalley.work@gmail.com>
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

The Cancel button of the file chooser that Import, Export and Browse
open does nothing.  It is connected for the "delete-event" signal,
which a button never emits, and to the handler that closes the popup
under the chooser.  The dialog itself has the same handler for its
close button, so that closing it hides the popup instead.

Connect the "clicked" signal of the button and the "delete-event"
signal of the dialog to the handler that hides the file chooser, and
have that handler return True, so that GTK does not destroy a dialog
that is shown again later.

Fixes: e6a1298e5421 ("These are massive changes involved in building new GUI.")
Reference: ANT-2026-TKRC3T1K
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                      |  1 +
 python/sepolicy/sepolicy/gui.py               |  1 +
 python/sepolicy/sepolicy/sepolicy.glade       |  4 +-
 .../sepolicy/tests/test_gui_file_chooser.py   | 87 +++++++++++++++++++
 4 files changed, 91 insertions(+), 2 deletions(-)
 create mode 100644 python/sepolicy/tests/test_gui_file_chooser.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index 383bac6ad518..e53b9dfd0ce9 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -30,6 +30,7 @@ test:
 	@$(PYTHON) tests/test_gui_update.py -v
 	@$(PYTHON) tests/test_generate_spec.py -v
 	@$(PYTHON) tests/test_gui_file_equiv.py -v
+	@$(PYTHON) tests/test_gui_file_chooser.py -v
 	@$(PYTHON) tests/test_gui_format_update.py -v
 	@$(PYTHON) tests/test_gui_review.py -v
 	@$(PYTHON) tests/test_gui_refused_update.py -v
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index 03951885ecfd..033194002ee2 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -2660,6 +2660,7 @@ class SELinuxGui():
 
     def close_config_window(self, *args):
         self.file_dialog.hide()
+        return True
 
     def change_default_policy(self, *args):
         if self.typeHistory == self.system_policy_type_combobox.get_active():
diff --git a/python/sepolicy/sepolicy/sepolicy.glade b/python/sepolicy/sepolicy/sepolicy.glade
index a9e4cb3a809c..de6d2d5595ba 100644
--- a/python/sepolicy/sepolicy/sepolicy.glade
+++ b/python/sepolicy/sepolicy/sepolicy.glade
@@ -159,7 +159,7 @@
     <property name="modal">True</property>
     <property name="type_hint">normal</property>
     <property name="action">save</property>
-    <signal name="delete-event" handler="on_cancel_popup_clicked" swapped="no"/>
+    <signal name="delete-event" handler="on_cancel_button_browse_clicked" swapped="no"/>
     <child internal-child="vbox">
       <object class="GtkBox" id="filechooserdialog-vbox1">
         <property name="can_focus">False</property>
@@ -200,7 +200,7 @@
                 <property name="visible">True</property>
                 <property name="can_focus">True</property>
                 <property name="receives_default">True</property>
-                <signal name="delete-event" handler="on_cancel_popup_clicked" swapped="no"/>
+                <signal name="clicked" handler="on_cancel_button_browse_clicked" swapped="no"/>
               </object>
               <packing>
                 <property name="expand">False</property>
diff --git a/python/sepolicy/tests/test_gui_file_chooser.py b/python/sepolicy/tests/test_gui_file_chooser.py
new file mode 100644
index 000000000000..82dac25a7c14
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_file_chooser.py
@@ -0,0 +1,87 @@
+# Make sure the one file chooser "sepolicy gui" uses for Import, Export and
+# Browse is only hidden when dismissed. Each signal is looked up in
+# sepolicy.glade and passed to the handler gui.py registers under that name.
+# The modules gui.py imports are mocks: no GTK, D-Bus or SELinux is required.
+
+import collections
+import os
+import runpy
+import sys
+import unittest
+import xml.etree.ElementTree as ElementTree
+from unittest import mock
+
+TESTS = os.path.dirname(os.path.abspath(__file__))
+SEPOLICY = os.path.join(TESTS, "..", "sepolicy")
+
+
+class FileChooserTests(unittest.TestCase):
+
+    def setUp(self):
+        self.widgets = collections.defaultdict(mock.MagicMock)
+
+        gi = mock.MagicMock()
+        gi.repository.Gtk.events_pending.return_value = False
+        builder = gi.repository.Gtk.Builder.return_value
+        builder.get_object.side_effect = self.widgets.__getitem__
+        selinux = mock.MagicMock()
+        selinux.selinux_path.return_value = TESTS
+        selinux.DISABLED, selinux.PERMISSIVE, selinux.ENFORCING = -1, 0, 1
+        selinux.selinux_getenforcemode.return_value = [0, selinux.ENFORCING]
+        sepolicy = mock.MagicMock()
+        sepolicy.sedbus.SELinuxDBus.return_value.customized.return_value = ""
+
+        with mock.patch.dict(sys.modules, {
+            "dbus": mock.MagicMock(),
+            "gi": gi,
+            "gi.repository": gi.repository,
+            "selinux": selinux,
+            "sepolicy": sepolicy,
+            "sepolicy.manpage": sepolicy.manpage,
+            "sepolicy.network": sepolicy.network,
+            "sepolicy.sedbus": sepolicy.sedbus,
+        }):
+            module = runpy.run_path(os.path.join(SEPOLICY, "gui.py"))
+
+        self.gui = module["SELinuxGui"]()
+        self.handlers = builder.connect_signals.call_args[0][0]
+        self.glade = ElementTree.parse(os.path.join(SEPOLICY, "sepolicy.glade"))
+        self.chooser = self.widgets["add_path_dialog"]
+
+    def emit(self, widget, signal):
+        element = self.glade.find(".//object[@id='%s']/signal[@name='%s']" % (widget, signal))
+        self.assertIsNotNone(element, "%s is not connected for %s" % (widget, signal))
+        return self.handlers[element.get("handler")](self.widgets[widget])
+
+    def test_cancel(self):
+        "Verify the Cancel button hides the file chooser"
+        for button in ("Import_button", "Export_button", "Browse_button_files"):
+            with self.subTest(button=button):
+                self.chooser.reset_mock()
+                self.emit(button, "clicked")
+                self.chooser.show.assert_called_once_with()
+                self.emit("cancel_button_filechooser", "clicked")
+                self.chooser.hide.assert_called_once_with()
+
+    def test_delete_event(self):
+        "Verify closing the file chooser hides it and stops GTK destroying it"
+        self.emit("Import_button", "clicked")
+        self.assertIs(self.emit("add_path_dialog", "delete-event"), True)
+        self.chooser.hide.assert_called_once_with()
+
+    def test_popup_stays(self):
+        "Verify the popup under the file chooser survives its dismissal"
+        popup = self.widgets["files_popup_window"]
+        self.gui.show_popup(popup)
+        for widget, signal in (("cancel_button_filechooser", "clicked"),
+                               ("add_path_dialog", "delete-event")):
+            with self.subTest(widget=widget):
+                self.chooser.reset_mock()
+                self.emit("Browse_button_files", "clicked")
+                self.emit(widget, signal)
+                self.chooser.hide.assert_called_once_with()
+                popup.hide.assert_not_called()
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

