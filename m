Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492194;
	b=YQ0bU5L7uYPlZGdDRtUgNNBH24wjYEdAfTkN8inwJtMyhltXgpZrcOgYlREMFPZtZoxM
	 Cr8w1ThHIOIKUfuLoEV/9I+i7XP/ubqZGBgkdpwk6pcFDym1vNeWT3WkfGqHjHF3m55CU
	 +NoNV87ZweR2JB5IVbaEyi4xKB/7nHN2Up3UrXDN8BLVoSRj3BsCOCMGANg7xSYxjrdXS
	 FJf6IUgJGtbimAy02Rto36BX6NmSgTF5TlsA/+5N78+wyf3C2kaAZ2Js4PuAKns7a0xC0
	 cb2whGWqW0RtmmEmI9OVMURWg94F7FloA9C+VJzmkDKlfLpaQp9fvZmS0iuU9TYVftQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DG/+3LLrM5sXGjfbJL6JRJPjm5Ts7chkAebZXsrcYlA=;
	b=tTHKHAgrRR96CGSjC5iCDVXIoplQMSvyQAzOUDxoPf6ev67Ftt/rPxQpwRvB+0bI7oAI
	 S1ZAIK/pcnsbSt/EKV4sOvKBr0CGEoI0GMY6ifQE+4yRgtnIQIQb0bFoCDmdVsGKwyl3t
	 Ci7R2B3i2LU5UFWsImSBIviYGmQVg9/7qfJanZxH7LTrrpZwD57nBLpAaDSPkfGRejQv8
	 lyxVv+hgW/bwcTVEomUi1IgawD9mnFNd6gjDtYN/DXjhkuiYsBiAIbNFT0jw9pLkcD1XS
	 VAoeTr+SZK30kzQ+PFEtfZ54x+fyhK0NHfswTNjM0CRaeUauij+lk2b9goq7/vYrUYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VQTAW/58";
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C19606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C19606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQTAW/58
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9543c361cb3so691924785a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492193; x=1799096993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DG/+3LLrM5sXGjfbJL6JRJPjm5Ts7chkAebZXsrcYlA=;
        b=VQTAW/58X4h0kb2CBNsB8bJKDAJUoT1hkZIg3UucDL80GxvCt39w3bqJH9GKCIIYXP
         reOsvOVMZt1mzvP0DlEh1WIXfYBvklJreed7cHRi1kjDiv5cjwZ1Ttur5PlXamlLZXxp
         HCl6Kv4gcnMEEpJcP7RM4kXf209+wVfYPPZ5uUds+fXbvhhdA96rWpLIKmlccHqO+QRT
         AtWt+tSN2HUqHNUmJQ7PqEmZbKVqKdUnjMrjaCW3T127H/MZAwgYm92BepfcehX9pW2D
         2JNDW9zFkGno4c/whvbx1IljRVENvKGW8RBAu1ANiRAWbJWvKPbZYShajvhYhuQ67Fhf
         BOEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492193; x=1799096993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DG/+3LLrM5sXGjfbJL6JRJPjm5Ts7chkAebZXsrcYlA=;
        b=RJEMdvtitTIn+6EFKk8zpCJNWWOYpsOnQFvNz2Se8WgcnLpIi8nfZhwmIOCP7AZEHS
         fi/85UsrEAJE+Bx2tx2DlXVc5MeebQoTfa3FCFhqTkMJUthPhANc80dXGyNDsnKGcYdt
         TrgkZ/woJhp+BgYKca28A3xSIhCi630gXDwDRMhoac7A+eyb5E6fUe3TCNxYVrbDdt6s
         H67Ud59DCR5Q7xaNHrgMEg6TZKaGmEFLjngkwarEBZsFyTeq8vHo5L57J6p98V2LsSkn
         6JjLO5L5kKYECxaEBtRDsgEf9Uk0qUXV0uA+GmA9qUHtRaD1CkF+snXfQO9G8cJ07+vC
         9a2w==
X-Gm-Message-State: AB4q+uFIUG7aMI+wys1VbTwU//yS99iwjeJpF4cIH5xnp8MZAgNO3DvR
	eR3bYDoofbk8p2ckO8cxeYIdqs6O0ow2iVr48bqWt5NU93ntKtXubtWf4Wny9jg0
X-Gm-Gg: AZFdTZcouKz++jO0a3PcNNIrDj+O5Bi7tffKqRMiRG23jCbsWupuh4L2vIVqbMHHjpf
	+4rVwAtckWBrpBohGJutEYvHAk5ULjnyNOypPfKNr9emJPF3IvPIfYcddvdH4wo2CuZdKwu3euJ
	eI9AZCpjnFnZ4nVphHguU72GYm0GWc+Wxrb+XvfqFZgbKKaDAn33lhxIpMhTeLoXEh/uyOKHrQw
	bgaCS/vhV+2NMLdcW9jWWe9MUdvdhixlBon/h19YK3E4rzl51OIwyICwfsw3rEun/nLQyMT2XIO
	ScqAWlPHHpqjagHrEIXBM8i4kFRRGav9uHMdXrnNPhfFJDbhPTKEZrvK8B1HQdtyW5mHTcZ9CZy
	J6Ufm72zieKjQUg52TNM4XaRxZMjoLFVb8g2mLKxD48QgivIhMXaesB9tuRph6FovLb2dMZr/Xi
	vTYYI6nPzwGhvOm1B2Y4VVgGy9Xuq9XdFIoq8vt5em9EahhIVj/eY5Pc4nsdECxkBHvmk7wMXH5
	oAHy+Je1yx2KCKcVbOP82HXI0jqz2ezydK/vfMIX83WErvV1JLqjvJ4NRKVMl6+IuC+/vojmo5e
	Nylmppu66s7UbCxYemaCDsUxyIaJyLBOQwCVL5kcbud86Oqkm0jjyaulax6ZJIDqxQt4YVBojoI
	Eoq7GbvZQuvqlsnMGRULToRo9+VTrgcWJoA0U3A/ZWvD4ut3kK7bFJLF2vXWg7Xmdt3KaIJz9lX
	RbJ4zxMs9Q+8Z4hqg8dm76JLKqcH9bzah8wlNPAHfi8b6WEEl2uJW0v9j6JJVvhcq1bCF+1Q==
X-Received: by 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr3679221885a.4.1798492192859;
        Mon, 28 Dec 2026 13:09:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 276/423] gui: revert only the selected boolean
Date: Mon, 28 Dec 2026 16:03:47 -0500
Message-ID: <20261228210648.3758819-276-stephen.smalley.work@gmail.com>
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

The Revert button of the Boolean page of system-config-selinux removes
the local customizations of all booleans, and does so without a
question, also when no boolean is selected.

The button has two handlers.  The one of the .ui file ends in
deleteDialog(), which runs "semanage boolean -d" for the selected
boolean.  booleansPage connects on_revert_clicked() as well, which runs
"semanage boolean --deleteall" and does not look at its result.

Remove the second handler.

Reference: ANT-2026-FAG2L997
Fixes: 514af85b89ff ("policycoreutils: gui: system-config-selinux gui")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 gui/Makefile                    |  1 +
 gui/booleansPage.py             |  8 ----
 gui/tests/test_booleans_page.py | 77 +++++++++++++++++++++++++++++++++
 3 files changed, 78 insertions(+), 8 deletions(-)
 create mode 100644 gui/tests/test_booleans_page.py

diff --git a/gui/Makefile b/gui/Makefile
index 74e95ad3be6f..cd856db287ba 100644
--- a/gui/Makefile
+++ b/gui/Makefile
@@ -65,6 +65,7 @@ relabel:
 
 test:
 	$(PYTHON) tests/test_fcontext_page.py -v
+	$(PYTHON) tests/test_booleans_page.py -v
 	$(PYTHON) tests/test_config_fallback.py -v
 	$(PYTHON) tests/test_write_config.py -v
 	$(PYTHON) tests/test_modules_page.py -v
diff --git a/gui/booleansPage.py b/gui/booleansPage.py
index ad11a9b24c79..c20724c7d8c5 100644
--- a/gui/booleansPage.py
+++ b/gui/booleansPage.py
@@ -107,7 +107,6 @@ class booleansPage:
 
         self.revertButton = xml.get_object("booleanRevertButton")
         self.revertButton.set_sensitive(self.local)
-        self.revertButton.connect("clicked", self.on_revert_clicked)
         listStore = Gtk.ListStore(GObject.TYPE_STRING)
         cell = Gtk.CellRendererText()
 
@@ -234,13 +233,6 @@ class booleansPage:
         self.load(self.filter)
         self.ready()
 
-    def on_revert_clicked(self, button):
-        self.wait()
-        setsebool = "semanage boolean --deleteall"
-        getstatusoutput(setsebool)
-        self.load(self.filter)
-        self.ready()
-
     def on_local_clicked(self, button):
         self.local = not self.local
         self.revertButton.set_sensitive(self.local)
diff --git a/gui/tests/test_booleans_page.py b/gui/tests/test_booleans_page.py
new file mode 100644
index 000000000000..5ae7d4369798
--- /dev/null
+++ b/gui/tests/test_booleans_page.py
@@ -0,0 +1,77 @@
+#!/usr/bin/python3
+#
+# Check which commands the Revert button of the Boolean page of
+# system-config-selinux runs. This needs neither GTK nor an SELinux enabled
+# system: PyGObject and seobject are replaced by placeholders, and the
+# commands are recorded instead of being run.
+
+import os
+import sys
+import unittest
+import xml.etree.ElementTree as ElementTree
+from unittest import mock
+
+GUIDIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
+
+gi = mock.MagicMock()
+gi.repository.Gtk.events_pending.return_value = False
+sys.modules["gi"] = gi
+sys.modules["gi.repository"] = gi.repository
+sys.modules["seobject"] = mock.MagicMock()
+# Do not leave a __pycache__ directory behind in gui/
+sys.dont_write_bytecode = True
+sys.path.insert(0, GUIDIR)
+
+import booleansPage
+
+
+def ui_handlers(widget, signal):
+    """Names of the handlers system-config-selinux.ui connects to a signal."""
+    ui = ElementTree.parse(os.path.join(GUIDIR, "system-config-selinux.ui"))
+    for obj in ui.iter("object"):
+        if obj.get("id") == widget:
+            return [s.get("handler") for s in obj.findall("signal") if s.get("name") == signal]
+    return []
+
+
+class RevertButtonTests(unittest.TestCase):
+
+    def setUp(self):
+        self.widgets = {}
+        xml = mock.MagicMock()
+        xml.get_object.side_effect = lambda name: self.widgets.setdefault(name, mock.MagicMock())
+        self.page = booleansPage.booleansPage(xml)
+
+        patcher = mock.patch.object(booleansPage, "getstatusoutput", return_value=(0, ""))
+        self.getstatusoutput = patcher.start()
+        self.addCleanup(patcher.stop)
+
+    def select(self, boolean):
+        store = mock.MagicMock()
+        store.get_value.return_value = boolean
+        selection = self.widgets["booleansView"].get_selection.return_value
+        selection.get_selected.return_value = (store, None if boolean is None else mock.MagicMock())
+
+    def click_revert(self):
+        # As GTK does, run every handler connected to "clicked": first the
+        # one named in the .ui file, which system-config-selinux.py maps to
+        # deleteDialog() of the current page, then those the page connected.
+        self.assertEqual(ui_handlers("booleanRevertButton", "clicked"), ["on_delete_clicked"])
+        self.page.deleteDialog()
+        button = self.widgets["booleanRevertButton"]
+        for args, kwargs in button.connect.call_args_list:
+            if args[0] == "clicked":
+                args[1](button)
+        return [args[0] for args, kwargs in self.getstatusoutput.call_args_list]
+
+    def test_revert_selected_boolean(self):
+        self.select("httpd_can_sendmail")
+        self.assertEqual(self.click_revert(), ["semanage boolean -d httpd_can_sendmail"])
+
+    def test_revert_without_selection(self):
+        self.select(None)
+        self.assertEqual(self.click_revert(), [])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

