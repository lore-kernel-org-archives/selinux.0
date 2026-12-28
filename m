Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492056;
	b=q9VjW5NwmyGCpvcZ93JL2VO0L+/jo8lOifcVWyYBdr42JiWNGvd5uE3iSYTe7eDvwCY8
	 ZPv9pl0MO1tbIAjAxs8cixkz4uGC9cj4nkdPEs4eBMKREPU646eir/lC00yBY4uTvMpER
	 pghdJDjQyL5XRiLcnIHCxz5aCGqHcMetzJAcgiRLoSQBVEn3IMdtUDYEYeWQ9wBy43HLP
	 armBQEOUlZs9fZQr13wGGBLWltpNA0D2878hbVTlCzGPOCfeicdCptdEXk+dfEe2QhKoi
	 HClP2shVwumq7i2hgzultsfb2BSb1Ep4X+87fBKApPH9OiLOodiynFL6oRGLak+Zy+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qzzez8UloAJcPrc3lLTS8gqsk8VQT7WRc78/NPaMaqQ=;
	b=dvwlTG1J8QTbVGPtG1O02YCIPk+rIoymjgRZR491pLfJf0jna8vEmbrh8uU15ZsPWCfR
	 6uN8Q9t/a8m4Agx9aooO+pD9H9Ife+Yew+gzoVyi32DxlH4nNYO76JKmJUTHoPo/4JvyR
	 QGHf6kKDOq5cIbAWaJHLf9Dn7ri0DdWZsgNR95sbcP4hS08vn0FBDdOXxj4zxju42C/WN
	 8IekwsXEzhTk7RANCZluqjgQVU9HAa+y55MU2TCR1Vojx7DvHjMhn4wH6mjTsywqqe/aW
	 HcOeoZit7jdfaoPHFvsi+wbHqi5MyC/emZaF08fyb/enR84MKI7OSvKiflC+YcRbUHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh9dXUHW;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D00606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D00606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh9dXUHW
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c3441515fso736604185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492055; x=1799096855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qzzez8UloAJcPrc3lLTS8gqsk8VQT7WRc78/NPaMaqQ=;
        b=hh9dXUHW8o7DOVoLKhFdJj4nqRq/9b6hmEtTuAzj27fuJ0mtQbxD1YW+NgGsUoy6bj
         OMyfmOrvmXEuLNnZxb4+r24O3Rv/Z3M7CXuG3BKvXXvpUkz+mqXcVeciQz279UntqDz/
         Pm+ppFkTGx5t1F3hFO1HMA1bDwfLZjCM2wda4282dtqa6M/fluz2XMCFT9cgrYk6ii0R
         k6LgdzhKGciJLyCt5Xm3vyJvwehX96/sryUnAGU3cJjVyNuKXEOnEOg7R3VlYjpk0md7
         ZWcOniPWrEdrklMOZQjTbuk2gz8/E+ToBJeO1Kj3mz+tSvA9dRxY/24NBa8zztZJctVD
         pH5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492055; x=1799096855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qzzez8UloAJcPrc3lLTS8gqsk8VQT7WRc78/NPaMaqQ=;
        b=CFO+7bwip+wM8bB6Kk/QlJMEHjSK5WBGHzmNnwQ3p2Yf5W7u6P5g0ihcUkd6UDYShx
         TFSiCI4jT0bnLlpF+vnGB+N6orOfCg356i8Xu9crfvz7cGkpZ+enlrjK7r7Shp/ro2eb
         MmCIfnvM6Y5wQCMcDWmOCFJCPZr11ht2CAbsA9VhSAaqO7/Rm3O8m9iY5j88E0Bv4Jyt
         6fnemjSQPeHPjRqCnPysERGWP+Y8NyrxuQ2jz5ZrJVLfGHOPbKpu8hQbIctdl00V466s
         rRownVcsBCOrHzXEtS37ivPMpBXMlhvCOb4+zC25VVkWaKMcz7WpByULRAV402BJcoyl
         UmOw==
X-Gm-Message-State: AB4q+uHGAvJjK56CalTB3nXufsELcaeC+1ua1Ne5tLKmTRCdamXJaTQT
	fY/5YljM3oNOYIPZqEAs5O5Ufn7+Miu3oBMpcO74eEWe5k3ngj+Lqv0KVwVJPYLc
X-Gm-Gg: AZFdTZfLR6QNYZTLQdDnl+Jmp9bO5+RcgCXxYsx2qKGRHMhc8uhB6CsEq1J0HYAgZQj
	2kgCcgbDxipq5UOHTy61WRmK2J61yzXJzMb1QQGYPbDTF1HnoGglGnCgPlO7JN28cIrq6q3apaY
	e0ZsxYKofILsSe2l6LfzuZ6bMRziQhpq+gwD72SvK++zqk+2Byt36sfIP/w75NQl+3cX+tCeORQ
	RoMq1sb7syYmUxZyJO+0hYdc0UbJVAyoGoTX+MBmhRtMnSF5VTjnpdrqi9ouWPN+u3bZhgv0KzF
	adV2JYOhzGoPmH9BVMCx8t0uImUWwR+1J+yIR5sW7l2BGFC38ImtoOdoFsWr9IHqc6fNRCyQ8zz
	BS/dSpCfvE/tz+K9qfxJSC+zGOMk+wyVLArQx3+HWWgfkDLdxuWmC81IeBjxNo77uHp4fuAZ8KT
	rWSAuFvvR4y7CsYuGgBegkKkvuDjCZA0Qm3PuEcm+OWkVgUfI9DeBQ3OlJcbpcMP56GChNbgqiV
	aucndzaNfTZYQPp2Bz8iURuB25tz030wD9uPqEfxxTZyw3/w2d36e5lvADimMueaU0zoFrRtRdn
	ggyipcqPAB6d4Fd1lCJG18QziB2ZSe83jKlwLC9BykgJ/4lWwB5evwoi6eMf9U+8OcKzzTJpeRJ
	VY29nYECuKqNoYK1A3El1bRQ9H2rzPXotOnGhETp0iJBCuVKHs9XQ/wY6iYCR/qvyTR0Dzix6BV
	37j1U0iB59xPsRFzdWoxU3PRD0+ZDjBsk82GpmXh1GfQ8n14vkZJFMFHc12K43bBrcCvu+
X-Received: by 2002:a05:620a:4509:b0:947:af55:40d8 with SMTP id af79cd13be357-9562b26e416mr3572863085a.9.1798492055182;
        Mon, 28 Dec 2026 13:07:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 043/423] gui: save the mode and policy type when the config file is in /usr/lib/selinux
Date: Mon, 28 Dec 2026 15:59:54 -0500
Message-ID: <20261228210648.3758819-43-stephen.smalley.work@gmail.com>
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

Where /usr/lib/selinux/config is the only configuration file, the
Status page of system-config-selinux shows the mode and the policy
types that libselinux finds there, but a new default mode or policy
type is not saved.  The menu stays on the new choice, the error is on
stderr only, and for a new policy type /.autorelabel is created for a
type that did not change.

write_selinux_config() reads /etc/selinux/config before it writes it
again, and that file does not exist.

Read the file of the first directory that has one, as libselinux does
since commit 6522265a4b87 ("libselinux: add a configuration-root search
list"), and write to /etc/selinux as before.  Create that directory
when it is missing.

Reference: ANT-2026-Y54R5RLD
Fixes: 6522265a4b87 ("libselinux: add a configuration-root search list")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 gui/Makefile                      |  1 +
 gui/statusPage.py                 | 15 +++--
 gui/tests/test_config_fallback.py | 91 +++++++++++++++++++++++++++++++
 3 files changed, 103 insertions(+), 4 deletions(-)
 create mode 100644 gui/tests/test_config_fallback.py

diff --git a/gui/Makefile b/gui/Makefile
index b1a94224065d..03d813de3f17 100644
--- a/gui/Makefile
+++ b/gui/Makefile
@@ -63,3 +63,4 @@ clean:
 relabel:
 
 test:
+	$(PYTHON) tests/test_config_fallback.py -v
diff --git a/gui/statusPage.py b/gui/statusPage.py
index 82b3490ce29c..b9a81f4b186b 100644
--- a/gui/statusPage.py
+++ b/gui/statusPage.py
@@ -30,9 +30,9 @@ DISABLED = -1
 modearray = ("disabled", "permissive", "enforcing")
 
 SELINUXDIR = "/etc/selinux/"
-# Fallback configuration roots searched (in order) for installed policy
-# types when populating the type menu. Writes always go to SELINUXDIR
-# via selinux_path().
+# Configuration roots searched (in order) for the config file to start
+# from when saving, and for installed policy types when populating the
+# type menu. Writes always go to SELINUXDIR via selinux_path().
 SELINUX_CONFDIRS = (SELINUXDIR, "/usr/lib/selinux/")
 RELABELFILE = "/.autorelabel"
 
@@ -169,9 +169,16 @@ class statusPage:
     def write_selinux_config(self, enforcing, type):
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
             if l.startswith("SELINUX="):
diff --git a/gui/tests/test_config_fallback.py b/gui/tests/test_config_fallback.py
new file mode 100644
index 000000000000..200b6bf6c6cd
--- /dev/null
+++ b/gui/tests/test_config_fallback.py
@@ -0,0 +1,91 @@
+#!/usr/bin/python3
+#
+# Regression test for saving the default mode and policy type from the
+# Status page when the config file lives only in a fallback configuration
+# root. Runs without root, GTK or the selinux bindings.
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
+VENDOR = "# vendor\nSELINUX=permissive\nSELINUXTYPE=targeted\n"
+LOCAL = "# local\nSELINUX=permissive\nSELINUXTYPE=targeted\n"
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
+        patcher = mock.patch.multiple(statusPage, selinux=self.selinux,
+                                      SELINUX_CONFDIRS=(self.etc, self.usr))
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+        # __init__() wants real widgets; the method under test does not.
+        self.page = object.__new__(statusPage.statusPage)
+
+    def write(self, confdir, content):
+        with open(confdir + "config", "w") as f:
+            f.write(content)
+
+    def read(self, confdir):
+        with open(confdir + "config") as f:
+            return f.read()
+
+    def test_fallback_only(self):
+        os.mkdir(self.etc)
+        self.write(self.usr, VENDOR)
+        self.page.write_selinux_config("enforcing", "mls")
+        self.assertEqual(self.read(self.etc),
+                         "# vendor\nSELINUX=enforcing\nSELINUXTYPE=mls\n")
+        self.assertEqual(self.read(self.usr), VENDOR)
+        self.selinux.restorecon.assert_not_called()
+
+    def test_missing_primary_root(self):
+        self.write(self.usr, VENDOR)
+        self.page.write_selinux_config("enforcing", "targeted")
+        self.assertEqual(self.read(self.etc),
+                         "# vendor\nSELINUX=enforcing\nSELINUXTYPE=targeted\n")
+        self.selinux.restorecon.assert_called_once_with(self.etc)
+
+    def test_missing_primary_root_selinux_disabled(self):
+        self.selinux.is_selinux_enabled.return_value = 0
+        self.write(self.usr, VENDOR)
+        self.page.write_selinux_config("enforcing", "targeted")
+        self.assertEqual(os.listdir(self.etc), ["config"])
+        self.selinux.restorecon.assert_not_called()
+
+    def test_primary_overrides_fallback(self):
+        os.mkdir(self.etc)
+        self.write(self.etc, LOCAL)
+        self.write(self.usr, VENDOR)
+        self.page.write_selinux_config("enforcing", "targeted")
+        self.assertEqual(self.read(self.etc),
+                         "# local\nSELINUX=enforcing\nSELINUXTYPE=targeted\n")
+        self.assertEqual(self.read(self.usr), VENDOR)
+
+    def test_no_config(self):
+        with self.assertRaises(FileNotFoundError):
+            self.page.write_selinux_config("enforcing", "targeted")
+        self.assertFalse(os.path.exists(self.etc))
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

