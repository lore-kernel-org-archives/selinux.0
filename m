Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492125;
	b=KCDV+Mb14zFVTB84+Y2iqSnHJCL2wcuWHfr/uB+/wHyBfX8omYrIUrYe+MTjHG7ECgDv
	 hWkkKl6ry2oXUNoBzgcLBXOv52dG3Ur2BP9CEHFofxgqT4HQR4m6F93rSvoILIYhjuczZ
	 mElDnyrQMo0u+eSTr4qUmJd83IQvwV+vrwmnZRgmgt2DJxE7hVzaQRThvTA/up2bnzQQi
	 xt9h1Jn9iB7ZO8ooqpPiBQvW+dHV1iarWh9rulkemF82E94zN1uZM4CoPn+/8AuNtorMJ
	 uEjf349TMU+7sUXkTeBXViRF6I85QaMy66RJ4oRjsMviyiWcVWXK/aBrmJIZ1i8047Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oNmoBDDyPhDVJhHVGD/nh1iBJ4L8dWHKPxXfwfaFFm8=;
	b=4ahVmqrcnTbDylc5Xqv+AkfRj5909iUh8c8+D3PuIvMXd5TqkQjtYb+/Y2Lep3PUKxhw
	 Q4ErPvn9fE3wbth0dwpkoAY1PpDwwWLhKSKoEsfPU7ukEmQVfwPU7JohBo/qKuWJEuNel
	 vg/YHVojkGSBCiJlihpszkYw6q0Lh+JZOLDbf3ypxBULHPvpZCQoGc+cjVb4g2vgovBMi
	 29AlzB7XAWt9Amjz8xm4IP9h7qY63M0KwJSylIwizFRsodEw1zsSd2MungVJjCN20/SDe
	 IsNJ+kNa6ANGH0UNL4KNvoGZEekvzCQT70UgVwkLpmpY89rrnSOsiAvI1uLx6rKYu4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThBcfXro;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE56F606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE56F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThBcfXro
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c3441515fso736678885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492124; x=1799096924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oNmoBDDyPhDVJhHVGD/nh1iBJ4L8dWHKPxXfwfaFFm8=;
        b=ThBcfXroQXr3nvMO0uH9F2gHw0QD0ndJJkFsK2zT9odgVqFyQnxWBg7nfpKz6It8q+
         CA9T4GV8sqVevNXtJberuH30Z1GyCckwXndgnErOn4HqpdiUpbK1BbqbOQRBESvAXxzB
         5uuY8H9Qrf19p/MVMhu2NM8EtBmWhMlvfDkCzkEQsin5DyubiXwj6AY26FwMYr1Bx0L+
         wI4jfCRNeFI4SUAn2a752NIv4rlaaAlSgANHbt7P25smAt6vMM1cpg/xHorWrn0AysJj
         lUs8SDUKi3LADCJgWc3g8f1VHvtULNg0K4Ym9RxgMSDZvMDwA4v5gM008rUVGWAROyfY
         Stww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492124; x=1799096924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oNmoBDDyPhDVJhHVGD/nh1iBJ4L8dWHKPxXfwfaFFm8=;
        b=kF6WucAnXwBkUlLT3lBNmT8XU6C7X7fPx9C0SLkWq52QIIsuV2y9uR00t5uxzCViaV
         TBIdb4uQN8eAJ1OVkLOZ0af3ki5qcNbuYQVNXXFjTt6x0YWvXXHozBaTO7Yz8fc6HOSt
         JZTpElG7XzuPCHlMUNZ1Ux6xAsFrkTMPE5sgNdOVrzfxUqe/kudnIX3gBQlp6Tc+ps5Y
         KmMmefWzYpylirx5WCdJ5kpUCx76dqk76yYFc2i11aUOM6Wht/XDq4w8/ytxXF0y5X3c
         ivysl4QjmQvGmVl1mD7WX3JVwM4EWXwGpvpBBNeLMMgWdkl71FZGSUNJ8IEl2ZMs2N8x
         40XQ==
X-Gm-Message-State: AB4q+uEJ7TBgHj8Cxr+50Guj6YAg8SkX42hbLqXbqpklou74iJWKydQg
	Uvlud6GDdRRYEig0gyOlVGpTO1roZcREagrSfXdqK8K1VWFYaQqZRGF/EjwXEAyP
X-Gm-Gg: AZFdTZeYHi7izKV1xw8EoyeItxCdlz3ep3p3vVp3BgT3bRK8jz6YZIqg+rxtk911ItK
	xpfa1oGXWJQkHg0qa4zcL97JTu/8jxzF2JfasFfELBZ+uwfIql1TojYVPZMu9xUPfudukneJbsl
	g61TM529BKKcYwyLLqwLyAAFifBn0lrVCcXiPW5wZxfPcgcc8jGvKcQp7RfpBVSfPUhFI4IYhUs
	c9IXqb+P59/bibwur/3KMwzxIQRJhtdYGyrBmNRmEh13331tNW6/LUW05HTdmwGWPLl/AFuGGBq
	pB1x0w6mukve1kT4j61dygxfMQQ2F2rgjalWw6WDFGHa0pQm19hXlw+15UuJRYyrSpZ2ZoL6ddh
	yisJt6JOIg0uye+9Xi0Pus2N8lUtisQJhM6i5zUenz4vpSBVsiQPdwPeDHefq9kfgn6uAPTImGb
	/pyd5aviDxsIwDK5EwimluqdpyJSMXpPBSGJXUm9whr2RS1cbk4dNFuRO48JAp5BVLgCLX/sAu4
	spOri0rvr09vGa1N6rIGtxB07lsYXwJ3MnlXXw8jZ8FGzMYI+AuMDIIeqUsV0hYyjcwZMsHBXuQ
	O3hjXnlyD9b5hmFmRTJ1Lxa113qV1rdMleFUi4A9nQmR5AHdUpMFliQTFJoqPk5DGBo9nG6/X5l
	ImLBcHONtbAocFQwQ713pPCwA5aOpWFhf9zsIxt0ieN3xg5kRusqQmbtLje0JmkUSNo7WXwDFSt
	6F/StDx3sXDOuf56nFnyIrpw8yYZULH3D0u6r9RmvkapKk1+c8np2w9FHiecDxvxx7+u0RP2wF1
	2y9eGoGBozb9cD4EQ==
X-Received: by 2002:a05:620a:17a8:b0:94c:96cb:96fd with SMTP id af79cd13be357-955a1c82586mr3882614185a.16.1798492123831;
        Mon, 28 Dec 2026 13:08:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 157/423] gui: show the text of an error in the error dialogs
Date: Mon, 28 Dec 2026 16:01:48 -0500
Message-ID: <20261228210648.3758819-157-stephen.smalley.work@gmail.com>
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

When selinux-polgengui or system-config-selinux catch a ValueError to
show it, no dialog appears.  In the wizard, Forward or Apply does
nothing visible, as with a port list that is not valid, and either
program can end with

    AttributeError: 'ValueError' object has no attribute 'message'

when it starts.

Five handlers pass e.message to error(), which an exception does not
have in Python 3.

Pass str(e), as the handler for RuntimeError in polgengui does.

Reference: ANT-2026-TDP3I3L6
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 gui/Makefile                    |  1 +
 gui/polgengui.py                |  8 +--
 gui/system-config-selinux.py    |  2 +-
 gui/tests/test_error_dialogs.py | 87 +++++++++++++++++++++++++++++++++
 4 files changed, 93 insertions(+), 5 deletions(-)
 create mode 100644 gui/tests/test_error_dialogs.py

diff --git a/gui/Makefile b/gui/Makefile
index 40728718bed4..a20da31851a7 100644
--- a/gui/Makefile
+++ b/gui/Makefile
@@ -67,3 +67,4 @@ test:
 	$(PYTHON) tests/test_fcontext_page.py -v
 	$(PYTHON) tests/test_config_fallback.py -v
 	$(PYTHON) tests/test_modules_page.py -v
+	$(PYTHON) tests/test_error_dialogs.py -v
diff --git a/gui/polgengui.py b/gui/polgengui.py
index 76751e02bca5..632e5760b92f 100644
--- a/gui/polgengui.py
+++ b/gui/polgengui.py
@@ -347,7 +347,7 @@ class childWindow:
                 iter = self.admin_store.append()
                 self.admin_store.set_value(iter, 0, a)
         except ValueError as e:
-            self.error(e.message)
+            self.error(str(e))
 
     def confine_application(self):
         return self.get_type() in sepolicy.generate.APPLICATIONS
@@ -533,7 +533,7 @@ class childWindow:
             self.info(my_policy.generate(outputdir))
             return False
         except ValueError as e:
-            self.error(e.message)
+            self.error(str(e))
 
     def delete(self, args):
         store, iter = self.view.get_selection().get_selected()
@@ -701,7 +701,7 @@ class childWindow:
             sepolicy.generate.verify_ports(self.in_tcp_entry.get_text())
             sepolicy.generate.verify_ports(self.in_udp_entry.get_text())
         except ValueError as e:
-            self.error(e.message)
+            self.error(str(e))
             return True
 
     def on_out_net_page_next(self, *args):
@@ -709,7 +709,7 @@ class childWindow:
             sepolicy.generate.verify_ports(self.out_tcp_entry.get_text())
             sepolicy.generate.verify_ports(self.out_udp_entry.get_text())
         except ValueError as e:
-            self.error(e.message)
+            self.error(str(e))
             return True
 
     def on_select_type_page_next(self, *args):
diff --git a/gui/system-config-selinux.py b/gui/system-config-selinux.py
index 694a791ce033..af80272bd603 100644
--- a/gui/system-config-selinux.py
+++ b/gui/system-config-selinux.py
@@ -103,7 +103,7 @@ class childWindow:
                 self.add_page(modulesPage.modulesPage(xml))  # modules
                 self.add_page(domainsPage.domainsPage(xml))  # domains
             except ValueError as e:
-                self.error(e.message)
+                self.error(str(e))
 
         self.add_menu = xml.get_object("add_menu_item")
         self.properties_menu = xml.get_object("properties_menu_item")
diff --git a/gui/tests/test_error_dialogs.py b/gui/tests/test_error_dialogs.py
new file mode 100644
index 000000000000..00b7c2b0415f
--- /dev/null
+++ b/gui/tests/test_error_dialogs.py
@@ -0,0 +1,87 @@
+#!/usr/bin/python3
+#
+# A ValueError caught by selinux-polgengui or system-config-selinux has to
+# end up in an error dialog that shows its text. GTK and the SELinux modules
+# are replaced by mocks, so no display and no policy are required.
+
+from pathlib import Path
+import sys
+import unittest
+from unittest.mock import MagicMock, patch
+
+GUI = Path(__file__).resolve().parents[1]
+MESSAGE = "text of the caught error"
+
+
+class ErrorDialogTests(unittest.TestCase):
+
+    def setUp(self):
+        self.gi = MagicMock()
+        self.sepolicy = MagicMock()
+        self.gtk = self.gi.repository.Gtk
+        widget = self.gtk.Builder.return_value.get_object.return_value
+        widget.get_active.return_value = False
+
+    def load(self, script, modules):
+        modules.update({"gi": self.gi, "gi.repository": self.gi.repository})
+        path = GUI / script
+        namespace = {"__name__": path.stem}
+        with patch.dict(sys.modules, modules), patch.object(sys, "path", sys.path[:]):
+            exec(compile(path.read_bytes(), str(path), "exec"), namespace)
+        return namespace
+
+    def polgengui(self):
+        namespace = self.load("polgengui.py", {
+            "sepolicy": self.sepolicy,
+            "sepolicy.generate": self.sepolicy.generate,
+            "sepolicy.interface": self.sepolicy.interface,
+        })
+        # Keep semodule from being run on the host.
+        namespace["get_all_modules"] = list
+        window = namespace["childWindow"]()
+        window.setupScreen()
+        return window
+
+    def assertErrorShown(self):
+        self.gtk.MessageDialog.assert_called_once_with(
+            None, 0, self.gtk.MessageType.ERROR, self.gtk.ButtonsType.CLOSE,
+            MESSAGE)
+        self.gtk.MessageDialog.return_value.run.assert_called_once_with()
+
+    def test_polgengui_start(self):
+        self.sepolicy.interface.get_user.side_effect = ValueError(MESSAGE)
+        self.polgengui()
+        self.assertErrorShown()
+
+    def test_polgengui_in_net_page(self):
+        self.sepolicy.generate.verify_ports.side_effect = ValueError(MESSAGE)
+        self.assertTrue(self.polgengui().on_in_net_page_next())
+        self.assertErrorShown()
+
+    def test_polgengui_out_net_page(self):
+        self.sepolicy.generate.verify_ports.side_effect = ValueError(MESSAGE)
+        self.assertTrue(self.polgengui().on_out_net_page_next())
+        self.assertErrorShown()
+
+    def test_polgengui_generate_policy(self):
+        self.sepolicy.generate.policy.side_effect = ValueError(MESSAGE)
+        window = self.polgengui()
+        # No button of the type page is active in the stand-in for GTK.
+        window.get_type = lambda: self.sepolicy.generate.RUSER
+        window.generate_policy()
+        self.assertErrorShown()
+
+    def test_system_config_selinux_start(self):
+        modules = {name: MagicMock() for name in (
+            "statusPage", "booleansPage", "loginsPage", "usersPage",
+            "portsPage", "modulesPage", "domainsPage", "fcontextPage",
+            "selinux")}
+        modules["selinux"].is_selinux_enabled.return_value = 1
+        modules["booleansPage"].booleansPage.side_effect = ValueError(MESSAGE)
+        namespace = self.load("system-config-selinux.py", modules)
+        namespace["childWindow"]().setupScreen()
+        self.assertErrorShown()
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

