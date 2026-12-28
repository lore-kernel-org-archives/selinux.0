Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492181;
	b=IWqefXzajw/XtdHyDihvjdKqLAV+nN9GeIzCAm1gehLIe+d68Isv0XJe8+pXTrTfbeUM
	 464qaEsbBKnWPuxo6I43WpXmfhZkusiNDYGvyzd5rPeu09wze/FW4MJJE8c/EU7ntaUv2
	 5YXJ86X9PaVfVTgEZ9s72c7qiKf9wNII24wtGXReARpgzSHV4HZbGwFBUc1E2S8j47U2j
	 J5aDHSvR+bDftbiLK8fUkHSqAAa1zlaN1aoOEyhLc7+og4cp17Vh+E0M0f6rpAgTuBD6Q
	 A86rE0inN5fIJ09lgbHIydOZ3C7/nfb9s1Q6ETlOMgZPdpBoFNX9sVr3KNKjHbPTnKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jWoRVjqZrMw16mBK9+FA3svcDsNYV7dLQp4LxLTnBdI=;
	b=wFwAyuy2I7tSJ2R3Y0z8eadI8qXrQGYFkDijh1ugY72Z3bEengoRu7nJPag4vAZsDSQn
	 jPue2a2rAGqYTckBqjqTqmKC6EiXvUOSThh5fiFUV3YJB72Iz1fttLgkMt0ZojdgU4k+k
	 tfjrKJzR9qWkFdkbjJG5icBq9VFwj79hjlYRFCFR0NjN5NuS/OiNWcb+39BVFoWbMAk/p
	 IIxZFPJd3LvfSZk2v52GBLskGCHoBJfeFnAbenheHjWDMVfgKEFQ0rkLzjm0o7qOwlvX+
	 Xr6qEwJuooaKCyrzGWrotYhucCjIytmpJL6oNhIDftpx6KqEGvHyaaouyfLPhxgZCpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmzuVOLY;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7CC606A699
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7CC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmzuVOLY
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-95157d59e0cso623502885a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492180; x=1799096980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jWoRVjqZrMw16mBK9+FA3svcDsNYV7dLQp4LxLTnBdI=;
        b=PmzuVOLY4EfjER00e+PQc6HdB/0vIV37tTH5mN6fxQc+cJgXzFto686ziTZdxNAHu2
         EBB3xOg9Ux33tqL8rylZvzEsEHcvQVZYa5OEAm4iWbaNjNeks1WaI2+fxFzgWwnBIJXn
         jXUJChYER3jlEFDEmo7jl4b1RwQgl+weL9oVFFk7GkwRJ+oS0oSFtSbDCB1eCGxtJazj
         YQ2BRGC08yyRAQN3xJ0ckmeyUG03UqAGBa7Bz+MHOGund2McWIU9RMy8tMipXN2aeT8g
         BwILqLeE35Bkx88qyRPIA/SOTA6MH8lgCcTGWNQCzzWRjrZF2raF9kNNJOPYYaYF/+oc
         3PjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492180; x=1799096980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jWoRVjqZrMw16mBK9+FA3svcDsNYV7dLQp4LxLTnBdI=;
        b=0sfFXlhbeVF++w0HlZGOxJLspnyDlKh+uFMNvv7JawTT5V//RaWmCcl+CXmeEz0hJ6
         LGPzOayAdxTJaMl56Qzc1hgQ01+YaXJ8eGWWkyr2Qz7DaUXJWKVU1QwiPG2ldJtIhRzx
         9RILTIN+drceFZgHOp/Qr/L4Ck1NCn3bFU+Xb1kACVpdVRPqXP3SNLSrdEsoSMfqQ9fB
         zntaQJZ5lxV9m8TiSeV5buQEQyKjQhKag/FK3VPxIl57h1tULJJ7EBNw4yMEkIpxIAx3
         pq5CbYflqAFcbF1SQWN3sVsOECFgUQeAYxvXFKRIGsmjsDOu6gvF02H/Q9WHX4euOAk/
         UhxA==
X-Gm-Message-State: AB4q+uF7W6tD8d2MWS8EAdRHJTyAc3WmSACvtrPetBz8ybZZWNXi3t3G
	PwQTgYU+I4XgjYeS69OnNGEtWOSszxzL2hH38P7P0bCer6Rbl8sLcTn2IrUtRbsP
X-Gm-Gg: AZFdTZcPS0ZOScVvrd6DYsaH9LLckuKvzfWcKkC10yWUf97nEX8fr9mAzcmeOaVdaxO
	W+yBXUhcPtgyN14vpMrU6wCRpeUW6jp314KwNDMlSUAFcFQApNIhmhJuhqwTv/jOKCVD3e3WSIZ
	KkckVVraUtWQqxQngX65l4HbpWbdE5SCJJzI8pluJMYPFbCjAKLeFodZu0tQuO3h4ELFbaDn7Pw
	L44509Y73BlfFtcGYz31Sildcr4e+OIraSWIkwgIMmrQnOfuZS7DD2VVDWwrsaBT8iCmML+eWv+
	1M5fbt62bNeuUk4U3ejHAL7gyiBjI8lJDszXKLG5SqvKJnUD7SPon2iy1cVAAnGL5fuMohCURIk
	uCC6Io6RQfqWZQwjg97ELCb8UoAE9KhH3aUbDFNem2oOcfVTeQmCf35ttFxZoDPDIRT7wvXlj8s
	IPc0g3K13xIvaUD3TQXosddXs8QGrLR4Q+Nrp8QIkoGa0rTX26WX0jmSNSWEySyB/3vR8410hkN
	+YsuonfP4VuIFhAHUqpUPvYhoS0d+Vln+DBAnKJ7OXNDyCwCHW+40p4op8EO7Hs8/5H4/Z9X2ko
	D3xBr5tBFkp/jQHNtrAKEXtNoHUdE1i2k+E0kMlpxyCAb7bE9H6nYJfVKBsASn46XdcVpHDlG6Z
	IoVUC8jkXicPTZB/TDZXCgSKpmGCDIfc5iW+2GwjFO20UxAdhT97oJfJb3HTjrzrT2KrUxohtdH
	Ys6Lehh+9Z4yUZoN5C4KuIZweBkLuC5zi/+u3BZqxdslYxYEYZBA2WsXKUI/vl+kJR4z2R
X-Received: by 2002:a05:620a:408b:b0:94c:e893:69e3 with SMTP id af79cd13be357-9562c4d974bmr3763521485a.66.1798492180116;
        Mon, 28 Dec 2026 13:09:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 254/423] dbus, gui: write the mode and the policy type when the config has no line
Date: Mon, 28 Dec 2026 16:03:25 -0500
Message-ID: <20261228210648.3758819-254-stephen.smalley.work@gmail.com>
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

The change_default_mode and change_default_policy methods of the D-Bus
service, and the Status page of system-config-selinux, report no error
and leave the config file as it was when it has no line that starts
with "SELINUX=" or "SELINUXTYPE=" in exactly that spelling: the line
is missing or commented out, or it is an indented or lower-case
SELINUXTYPE line, which libselinux reads.  The mode or the policy type
that was asked for never takes effect.

write_selinux_config() in both copies the file line by line and
replaces the lines that start with one of the two names.  With no such
line, nothing is replaced.

Replace a line in any spelling of the name, with blanks before it or
around the "=", by the line as libselinux reads it, and add the line
at the end when none was found.  A last line without a newline gets
one first.

Reference: ANT-2026-Q7KZ67OS
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 dbus/Makefile                   |  1 +
 dbus/selinux_server.py          | 13 +++--
 dbus/tests/test_write_config.py | 91 +++++++++++++++++++++++++++++++++
 gui/Makefile                    |  1 +
 gui/statusPage.py               | 14 +++--
 gui/tests/test_write_config.py  | 67 ++++++++++++++++++++++++
 6 files changed, 181 insertions(+), 6 deletions(-)
 create mode 100644 dbus/tests/test_write_config.py
 create mode 100644 gui/tests/test_write_config.py

diff --git a/dbus/Makefile b/dbus/Makefile
index 27731135c81b..e4fe481b6bee 100644
--- a/dbus/Makefile
+++ b/dbus/Makefile
@@ -20,4 +20,5 @@ relabel:
 test:
 	@$(PYTHON) tests/test_change_default_policy.py -v
 	@$(PYTHON) tests/test_config_fallback.py -v
+	@$(PYTHON) tests/test_write_config.py -v
 	@$(PYTHON) tests/test_polkit_policy.py -v
diff --git a/dbus/selinux_server.py b/dbus/selinux_server.py
index 37981d2c7f88..f61feb2c1ea4 100644
--- a/dbus/selinux_server.py
+++ b/dbus/selinux_server.py
@@ -126,14 +126,21 @@ class selinux_server(dbus.service.Object):
             if selinux.is_selinux_enabled():
                 selinux.restorecon(selinux.selinux_path())
         fd = open(backup_path, "w")
+        wrote_enforcing = wrote_policy = False
         for l in lines:
-            if enforcing and l.startswith("SELINUX="):
+            if enforcing and re.match(r"\s*SELINUX\s*=", l, re.I):
                 fd.write("SELINUX=%s\n" % enforcing)
+                wrote_enforcing = True
                 continue
-            if policy and l.startswith("SELINUXTYPE="):
+            if policy and re.match(r"\s*SELINUXTYPE\s*=", l, re.I):
                 fd.write("SELINUXTYPE=%s\n" % policy)
+                wrote_policy = True
                 continue
-            fd.write(l)
+            fd.write(l.rstrip("\n") + "\n")
+        if enforcing and not wrote_enforcing:
+            fd.write("SELINUX=%s\n" % enforcing)
+        if policy and not wrote_policy:
+            fd.write("SELINUXTYPE=%s\n" % policy)
         fd.close()
         os.rename(backup_path, path)
 
diff --git a/dbus/tests/test_write_config.py b/dbus/tests/test_write_config.py
new file mode 100644
index 000000000000..be9d89099d25
--- /dev/null
+++ b/dbus/tests/test_write_config.py
@@ -0,0 +1,91 @@
+#!/usr/bin/python3
+#
+# change_default_mode and change_default_policy have to leave the value they
+# were given in the config file, spelled the way libselinux reads it, no
+# matter how the file looked beforehand. The dbus, gi and selinux modules are
+# stand-ins, so neither root nor an SELinux enabled system is required.
+
+import os
+import sys
+import tempfile
+import unittest
+from unittest import mock
+
+sys.dont_write_bytecode = True
+sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
+dbus = mock.MagicMock()
+dbus.service.Object = object
+dbus.service.method = lambda *p, **k: lambda method: method
+sys.modules["dbus"] = dbus
+sys.modules["dbus.service"] = dbus.service
+for name in ("dbus.mainloop", "dbus.mainloop.glib", "gi", "gi.repository", "selinux"):
+    sys.modules[name] = mock.MagicMock()
+
+import selinux_server
+
+# (config file before, config file once change_default_mode("enforcing") returned)
+MODE_CASES = (
+    ("SELINUX=permissive\nSELINUXTYPE=targeted\n", "SELINUX=enforcing\nSELINUXTYPE=targeted\n"),
+    ("SELINUXTYPE=targeted\nSELINUX=permissive", "SELINUXTYPE=targeted\nSELINUX=enforcing\n"),
+    ("SELINUX = permissive\nSELINUXTYPE = targeted\n", "SELINUX=enforcing\nSELINUXTYPE = targeted\n"),
+    ("  SELINUX=permissive\n", "SELINUX=enforcing\n"),
+    ("selinux=permissive\n", "SELINUX=enforcing\n"),
+    ("#SELINUX=permissive\n", "#SELINUX=permissive\nSELINUX=enforcing\n"),
+    ("SELINUXTYPE=targeted\n", "SELINUXTYPE=targeted\nSELINUX=enforcing\n"),
+    ("SELINUXTYPE=targeted", "SELINUXTYPE=targeted\nSELINUX=enforcing\n"),
+    ("", "SELINUX=enforcing\n"),
+)
+
+# (config file before, config file once change_default_policy("mls") returned)
+POLICY_CASES = (
+    ("SELINUX=permissive\nSELINUXTYPE=targeted\n", "SELINUX=permissive\nSELINUXTYPE=mls\n"),
+    ("SELINUX = permissive\nSELINUXTYPE = targeted\n", "SELINUX = permissive\nSELINUXTYPE=mls\n"),
+    ("  SELINUXTYPE=targeted\n", "SELINUXTYPE=mls\n"),
+    ("selinuxtype=targeted\n", "SELINUXTYPE=mls\n"),
+    ("SELINUXTYPE=targeted\n\tselinuxtype=minimum\n", "SELINUXTYPE=mls\nSELINUXTYPE=mls\n"),
+    ("#SELINUXTYPE=targeted\n", "#SELINUXTYPE=targeted\nSELINUXTYPE=mls\n"),
+    ("SELINUX=permissive\n", "SELINUX=permissive\nSELINUXTYPE=mls\n"),
+    ("SELINUX=permissive", "SELINUX=permissive\nSELINUXTYPE=mls\n"),
+    ("", "SELINUXTYPE=mls\n"),
+)
+
+
+class WriteConfigTests(unittest.TestCase):
+
+    def setUp(self):
+        root = tempfile.TemporaryDirectory()
+        self.addCleanup(root.cleanup)
+        self.root = root.name
+        os.mkdir(os.path.join(self.root, "mls"))
+
+        # Nothing is read from or written to the configuration of this system
+        selinux = mock.Mock()
+        selinux.selinux_path.return_value = self.root + "/"
+        selinux.is_selinux_enabled.return_value = 0
+        patcher = mock.patch.multiple(selinux_server, selinux=selinux,
+                                      SELINUX_CONFDIRS=(self.root + "/",))
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+        self.server = selinux_server.selinux_server()
+        self.server.is_authorized = lambda sender, action_id: True
+
+    def check(self, method, value, cases):
+        config = os.path.join(self.root, "config")
+        for before, after in cases:
+            with self.subTest(config=before):
+                with open(config, "w") as f:
+                    f.write(before)
+                method(value, sender=":1.1")
+                with open(config) as f:
+                    self.assertEqual(f.read(), after)
+
+    def test_change_default_mode(self):
+        self.check(self.server.change_default_mode, "enforcing", MODE_CASES)
+
+    def test_change_default_policy(self):
+        self.check(self.server.change_default_policy, "mls", POLICY_CASES)
+
+
+if __name__ == "__main__":
+    unittest.main()
diff --git a/gui/Makefile b/gui/Makefile
index a20da31851a7..74e95ad3be6f 100644
--- a/gui/Makefile
+++ b/gui/Makefile
@@ -66,5 +66,6 @@ relabel:
 test:
 	$(PYTHON) tests/test_fcontext_page.py -v
 	$(PYTHON) tests/test_config_fallback.py -v
+	$(PYTHON) tests/test_write_config.py -v
 	$(PYTHON) tests/test_modules_page.py -v
 	$(PYTHON) tests/test_error_dialogs.py -v
diff --git a/gui/statusPage.py b/gui/statusPage.py
index b9a81f4b186b..214e65da5597 100644
--- a/gui/statusPage.py
+++ b/gui/statusPage.py
@@ -17,6 +17,7 @@
 
 ## Author: Dan Walsh
 import os
+import re
 import sys
 from gi.repository import Gtk
 import selinux
@@ -180,14 +181,21 @@ class statusPage:
             if selinux.is_selinux_enabled():
                 selinux.restorecon(selinux.selinux_path())
         fd = open(backup_path, "w")
+        wrote_enforcing = wrote_type = False
         for l in lines:
-            if l.startswith("SELINUX="):
+            if re.match(r"\s*SELINUX\s*=", l, re.I):
                 fd.write("SELINUX=%s\n" % enforcing)
+                wrote_enforcing = True
                 continue
-            if l.startswith("SELINUXTYPE="):
+            if re.match(r"\s*SELINUXTYPE\s*=", l, re.I):
                 fd.write("SELINUXTYPE=%s\n" % type)
+                wrote_type = True
                 continue
-            fd.write(l)
+            fd.write(l.rstrip("\n") + "\n")
+        if not wrote_enforcing:
+            fd.write("SELINUX=%s\n" % enforcing)
+        if not wrote_type:
+            fd.write("SELINUXTYPE=%s\n" % type)
         fd.close()
         os.rename(backup_path, path)
 
diff --git a/gui/tests/test_write_config.py b/gui/tests/test_write_config.py
new file mode 100644
index 000000000000..e69704c48e4b
--- /dev/null
+++ b/gui/tests/test_write_config.py
@@ -0,0 +1,67 @@
+#!/usr/bin/python3
+#
+# The status page has to leave the chosen mode and policy type in the config
+# file, spelled the way libselinux reads them, no matter how the file looked
+# beforehand. The gi and selinux modules are stand-ins, so neither root, a
+# display nor an SELinux enabled system is required.
+
+import os
+import sys
+import tempfile
+import unittest
+from unittest import mock
+
+sys.dont_write_bytecode = True
+sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
+for name in ("gi", "gi.repository", "selinux"):
+    sys.modules[name] = mock.MagicMock()
+
+import statusPage
+
+WRITTEN = "SELINUX=enforcing\nSELINUXTYPE=mls\n"
+
+# (config file before, config file once "enforcing" and "mls" were chosen)
+CASES = (
+    ("SELINUX=permissive\nSELINUXTYPE=targeted\n", WRITTEN),
+    ("SELINUX=permissive\nSELINUXTYPE=targeted", WRITTEN),
+    ("SELINUX = permissive\nSELINUXTYPE = targeted\n", WRITTEN),
+    ("  SELINUX=permissive\n\tSELINUXTYPE=targeted\n", WRITTEN),
+    ("selinux=permissive\nselinuxtype=targeted\n", WRITTEN),
+    ("SELINUX=permissive\n", WRITTEN),
+    ("SELINUXTYPE=targeted\n", "SELINUXTYPE=mls\nSELINUX=enforcing\n"),
+    ("#SELINUX=permissive\n#SELINUXTYPE=targeted\n", "#SELINUX=permissive\n#SELINUXTYPE=targeted\n" + WRITTEN),
+    ("AUTORELABEL=0", "AUTORELABEL=0\n" + WRITTEN),
+    ("", WRITTEN),
+)
+
+
+class WriteConfigTests(unittest.TestCase):
+
+    def setUp(self):
+        root = tempfile.TemporaryDirectory()
+        self.addCleanup(root.cleanup)
+        self.root = root.name
+
+        # Nothing is read from or written to the configuration of this system
+        selinux = mock.Mock()
+        selinux.selinux_path.return_value = self.root + "/"
+        selinux.is_selinux_enabled.return_value = 0
+        patcher = mock.patch.multiple(statusPage, selinux=selinux,
+                                      SELINUX_CONFDIRS=(self.root + "/",))
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+    def test_write_selinux_config(self):
+        config = os.path.join(self.root, "config")
+        page = statusPage.statusPage.__new__(statusPage.statusPage)
+        for before, after in CASES:
+            with self.subTest(config=before):
+                with open(config, "w") as f:
+                    f.write(before)
+                page.write_selinux_config("enforcing", "mls")
+                with open(config) as f:
+                    self.assertEqual(f.read(), after)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

