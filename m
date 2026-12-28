Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492057;
	b=LwgrlPuw2HSfhoX2UtH5iJcMHy3r7k9AmlD/n0Eb13BNnCEngZlHFiLbmyOpp2N0CLp3
	 KGC7SE1vx7FbV4WayzqI99bDlLR3jkkiybIcIHtWWzw9zvXurkslRZz+/VekBDoyE9S6O
	 nfzkqv4bov7AferxpjKmcTnvJrvtjbUtOPs18b6c6cycM1jrXHZwIXDzMIYK2yg5M1Tcg
	 17hJrL3Uk4IOYDivkiNDOHhMuVZ1izZiuwceAKQyTE5DjZZOHz5NtMfcF2z+ucYYh+qTZ
	 6/aq6wa82NHX2ZINPcNarzrG0SdLVa7n4DEqBN+FDFWGFFMWHf47TUwsIn6pXlUXi7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pY4Yu1REvV6/Rp4B0If0tOHskAOFNw0Lx/Y+lhzCp8M=;
	b=Y9JaABtbuYdgSpZtqmqd4ULZaIjRj/79Tv1k+oh/sLi4Jk1pcN+xkmXPcXvERJ2rH3gO
	 Fcpr/m2aGDWYug3w80PIDE7r1s7Inuny+/n8WdFu/4ofEPTPIyahjvBZj8KtTOLV2gFNV
	 izcm1WpcaqnEJbnZytcpCntbEZRHvDmXBILzrDLNczKgEGa9BaQT2EnYEZxvK/akAONnX
	 kzGaUACz/ZkqE//FZaVsjUUi1sxZ2U+fAQst+/rzM80mI1S5Y+4OGN7E+raAoyQuxBPzQ
	 DoCdtVd+VuCvHDvjQIubiRtgt+wqXkSoTGvMTd9rq/iB1U+zrmk5elPf7//1ad0SSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C1H/Rui+";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98DE606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98DE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1H/Rui+
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95284f2cf2aso575101685a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492056; x=1799096856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pY4Yu1REvV6/Rp4B0If0tOHskAOFNw0Lx/Y+lhzCp8M=;
        b=C1H/Rui+ZFFdFDsG19Wkhj4aGTG3q0hUrE6/6Xx00OHDJUQPOQIfNen79Apx9vlg9i
         sd+3EaRulJU9maMCpmgczMpxXGcqypkGhHHPkaFmYnKWhq6t5OpTW7OhGeqBOyYjjbdb
         71yPQSy4iyd7jrNJryuri8dCXZKxPuHIZe33wVI9RU+Zfr29tIPC0oXLxy0PL71fPSAl
         XyOaYhxnOfaEpCwt2MPpQGhN7VkEaJCLzoJktF/wFqPEKUSkmLYLmhS7mt6IFnRDljv2
         frBMpu/v/vFCk0+/9FVxaxe29Ojn+NNFLI7RCS1zKSiV5JJ5pd9hXi0SgXe/f9YFSYJ4
         hqRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492056; x=1799096856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pY4Yu1REvV6/Rp4B0If0tOHskAOFNw0Lx/Y+lhzCp8M=;
        b=nZWcagJwLPmSxFDvvT+cKKlc9CW8kKo+Q+Jdtd6YbfQsnk6GcVJeeENzukRVOV6PI/
         Y3+Fg+6C+ijkYd06kBlUONYP6Q6YWgztCsFNFH9O+2kH/LKEUzQ41hBFgzyiJgwCpXWD
         Gwo5KhcAaolF+240nUUmdDHDCBOk+nux9pEU4hyF6FbZj/1jnyd2cNe28QYfUnnnrcfp
         Io2QO+58GKFCusnIWaMP8V9Rp8RVg3G+W8Aw0EUWOlLB8lC7nzQf23A5EgniApi/E6gd
         bk9d+poVPXDWwluCo+zOEcwjg9dpcQIVneQje81Y/ihNyI2VTG51WlkB35qhz7ApTbnA
         KbCQ==
X-Gm-Message-State: AB4q+uENy5iOAzNTGcc06kvUAn9MTVEfspH/KB7VC6O/6/zBmLEU6owQ
	kpfM53c2rlN8DkSsGcyhYNvPIb+wZZHPnQ7cUvyS+A4R1RJero1poIH5zQH/u6oE
X-Gm-Gg: AZFdTZdw1epMwRVCU2wliBEb60w0gYb2t1zMbjU8ZOapOICfHUnJaRPfhXmH0DoEWo0
	D3InfUDFVx2RxQyivlfLNzEHc7ErFcXl+bU+lVb9eQaV08xU0f5TBD8wemt9LbEOzhGvp349zJs
	LwMGeGKtdQuMy1DIx9la2Y8MDqpfp9wrUsrvzr+5guHs8sftqwmQgg1kJOlj5xTisjiSFOBE2m0
	8rhICgCVdmIFrlVp4H3Ue0e8MqtHH065GlHV5o9uuE/5pbLc+GNiQu2tq34AUfzf2ah2M7yUeCS
	I73HgzvvkvYa8f4Cfg4C19SZXAbzbCrNxMO2YjbUhJf3OmJAuTjCic2xfmJ0MQca/xKzu+vQjvw
	6BtRyHiH4dZHRawuwf+c4jKNSTKjfoI+yFGB/XpDWq7j0DNXskG4TdNuY+HOxibQcnKEoHAyBI/
	4DRUzvk+J/efkorrnGBogRk2PrnHSy9WFdhDV0eCdgmTC6ziWLHPrNU/g+yPssoGqM6QSGmEm9V
	cjpgoIF6BvmDCezduuTjY6fS8c09pv4Ur0LrNUlujgPISxGZ5vrycPnYvF3OfT0PGD+tvWHywPp
	E+CbaOjJPIt/C8+Lzz9d60mbNQrtXnhz44S16aoNV2Zfv2RE+dYB2DI32SfU4QUXv2pNhVZBsS4
	su9GJd9JYdJXcpDcNNoaRtqYrs8+NzV/t8Rf2TLBu+OHBKl0jepy+tOKuu2za3BjLZlqcXWd+3W
	mvJe5368tXO/evnGNu9HIKur1oPqE8xR4ZFLwz+DmihsixyLtGlWSeHAQO6PWArmRR+Yew
X-Received: by 2002:a05:620a:7009:b0:93e:bcbe:f709 with SMTP id af79cd13be357-9562c002d97mr4008842485a.16.1798492055776;
        Mon, 28 Dec 2026 13:07:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:35 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 044/423] dbus: change the mode and policy type when the config file is in /usr/lib/selinux
Date: Mon, 28 Dec 2026 15:59:55 -0500
Message-ID: <20261228210648.3758819-44-stephen.smalley.work@gmail.com>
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

Where /usr/lib/selinux/config is the only configuration file,
change_default_mode() of the org.selinux service fails with
FileNotFoundError for /etc/selinux/config, and change_default_policy()
refuses a policy type that is installed below /usr/lib/selinux only:

    ValueError: /etc/selinux/targeted does not exist

write_selinux_config() reads /etc/selinux/config before it writes it
again, and change_default_policy() looks for the directory of the type
in /etc/selinux alone.

Read the file of the first directory that has one, and accept a type
of either directory, as libselinux does since commit 6522265a4b87
("libselinux: add a configuration-root search list").  The file is
written to /etc/selinux as before; create that directory when it is
missing.

Add a test for both methods.  The test for the names of policy types
gives the service its temporary directory to look for the types in.

Reference: ANT-2026-Y54R5RLD
Fixes: 6522265a4b87 ("libselinux: add a configuration-root search list")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 dbus/Makefile                      |  1 +
 dbus/selinux_server.py             | 15 ++++-
 dbus/tests/test_config_fallback.py | 98 ++++++++++++++++++++++++++++++
 3 files changed, 112 insertions(+), 2 deletions(-)
 create mode 100644 dbus/tests/test_config_fallback.py

diff --git a/dbus/Makefile b/dbus/Makefile
index 53143affe117..55ffaf764576 100644
--- a/dbus/Makefile
+++ b/dbus/Makefile
@@ -17,3 +17,4 @@ install:
 relabel:
 
 test:
+	@$(PYTHON) tests/test_config_fallback.py -v
diff --git a/dbus/selinux_server.py b/dbus/selinux_server.py
index 4bb60ff6e2d1..1a7895d1fcde 100644
--- a/dbus/selinux_server.py
+++ b/dbus/selinux_server.py
@@ -10,6 +10,10 @@ import re
 import selinux
 from subprocess import Popen, PIPE, STDOUT
 
+# Configuration roots, in search order, for the config file to rewrite
+# and for installed policy types. Writes only ever go to selinux_path().
+SELINUX_CONFDIRS = ("/etc/selinux/", "/usr/lib/selinux/")
+
 
 class selinux_server(dbus.service.Object):
     default_polkit_auth_required = "org.selinux.semanage"
@@ -111,9 +115,16 @@ class selinux_server(dbus.service.Object):
     def write_selinux_config(self, enforcing=None, policy=None):
         path = selinux.selinux_path() + "config"
         backup_path = path + ".bck"
-        fd = open(path)
+        # The config file may be in a fallback root only: read the first found
+        source = next((confdir + "config" for confdir in SELINUX_CONFDIRS
+                       if os.path.exists(confdir + "config")), path)
+        fd = open(source)
         lines = fd.readlines()
         fd.close()
+        if not os.path.isdir(selinux.selinux_path()):
+            os.mkdir(selinux.selinux_path(), 0o755)
+            if selinux.is_selinux_enabled():
+                selinux.restorecon(selinux.selinux_path())
         fd = open(backup_path, "w")
         for l in lines:
             if enforcing and l.startswith("SELINUX="):
@@ -148,7 +159,7 @@ class selinux_server(dbus.service.Object):
         if not re.fullmatch(r'[A-Za-z0-9_.]+', str(value)):
             raise ValueError("Invalid policy name: %s" % value)
         path = selinux.selinux_path() + value
-        if os.path.isdir(path):
+        if any(os.path.isdir(confdir + value) for confdir in SELINUX_CONFDIRS):
             return self.write_selinux_config(policy=value)
         raise ValueError("%s does not exist" % path)
 
diff --git a/dbus/tests/test_config_fallback.py b/dbus/tests/test_config_fallback.py
new file mode 100644
index 000000000000..229ebd3b08b4
--- /dev/null
+++ b/dbus/tests/test_config_fallback.py
@@ -0,0 +1,98 @@
+#!/usr/bin/python3
+#
+# Regression test for changing the default mode and policy type over
+# D-Bus when the config file or the policy lives only in a fallback
+# configuration root. Runs without root, D-Bus or the selinux bindings.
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
+VENDOR = "# vendor\nSELINUX=permissive\nSELINUXTYPE=targeted\n"
+LOCAL = "# local\nSELINUX=permissive\nSELINUXTYPE=minimum\n"
+
+
+class ConfigFallbackTests(unittest.TestCase):
+
+    def setUp(self):
+        root = tempfile.TemporaryDirectory()
+        self.addCleanup(root.cleanup)
+        self.etc = root.name + "/etc/"
+        self.usr = root.name + "/usr/"
+        os.mkdir(self.usr)
+
+        self.selinux = mock.Mock()
+        self.selinux.selinux_path.return_value = self.etc
+        self.selinux.is_selinux_enabled.return_value = 1
+        patcher = mock.patch.multiple(selinux_server, create=True, selinux=self.selinux,
+                                      SELINUX_CONFDIRS=(self.etc, self.usr))
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+        self.server = selinux_server.selinux_server()
+        self.server.is_authorized = lambda sender, action_id: True
+
+    def write(self, confdir, content):
+        with open(confdir + "config", "w") as f:
+            f.write(content)
+
+    def read(self, confdir):
+        with open(confdir + "config") as f:
+            return f.read()
+
+    def test_mode_fallback_only(self):
+        os.mkdir(self.etc)
+        self.write(self.usr, VENDOR)
+        self.server.change_default_mode("enforcing", None)
+        self.assertEqual(self.read(self.etc),
+                         "# vendor\nSELINUX=enforcing\nSELINUXTYPE=targeted\n")
+        self.assertEqual(self.read(self.usr), VENDOR)
+        self.selinux.restorecon.assert_not_called()
+
+    def test_policy_missing_primary_root(self):
+        os.mkdir(self.usr + "mls")
+        self.write(self.usr, VENDOR)
+        self.server.change_default_policy("mls", None)
+        self.assertEqual(self.read(self.etc),
+                         "# vendor\nSELINUX=permissive\nSELINUXTYPE=mls\n")
+        self.selinux.restorecon.assert_called_once_with(self.etc)
+
+    def test_primary_overrides_fallback(self):
+        os.mkdir(self.etc)
+        self.write(self.etc, LOCAL)
+        self.write(self.usr, VENDOR)
+        self.server.change_default_mode("enforcing", None)
+        self.assertEqual(self.read(self.etc),
+                         "# local\nSELINUX=enforcing\nSELINUXTYPE=minimum\n")
+        self.assertEqual(self.read(self.usr), VENDOR)
+
+    def test_policy_in_primary_root(self):
+        os.makedirs(self.etc + "mls")
+        self.write(self.etc, LOCAL)
+        self.server.change_default_policy("mls", None)
+        self.assertEqual(self.read(self.etc),
+                         "# local\nSELINUX=permissive\nSELINUXTYPE=mls\n")
+
+    def test_unknown_policy(self):
+        self.write(self.usr, VENDOR)
+        with self.assertRaises(ValueError):
+            self.server.change_default_policy("mls", None)
+        self.assertFalse(os.path.exists(self.etc))
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

