Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492065;
	b=junC8GhLIwpV5gnUtfjsBLUruc4LaKEL4W+ftYM0Z9Qpa6A+sUhmeMQe6hP/me/LCMPw
	 aDxUp6CSbl88QAlTyZZuuu2FWD6phuAhb1UPrIycQnHwSJRUFvUOBr84bs4luvCaa4WSG
	 ZjkwJJ9hp3lbZ9XMJFNDLHDhMF3p4UbSPvQcTCLgHz8Pc4j5Iz7pN4Vfqn3Lu3+RB7Oba
	 dcwoYwPtdyYhQQyPTH6W/TUUGN30qWixU1BKMqlBtOJju9fVURZgrTtlEvTaO5eujicx3
	 froFEBBKGGf734IkPJ08rE8SFekM26ykqTLPz8ddepEm4LnpjHTAjg8UiyPC7DIojoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MGXpNwIs2kLEtw2S2agweRMzrrQNuUgTFvEhtSGe9QY=;
	b=jUsi2sDsCIWrEt5+dkgtZYp92yuBwqmhXgnBOfVlctvfpo5Ncb9lpVUMzMDyuvxw3QHl
	 InZu20/LW9WD0mdX4i2uxy9T3x70Hs0jGH/oA+K/ZISMZe+OeFnMXSp+QI4ll80PlkG23
	 sFCcR1tq4aOhDWfldcUgtxwN1Qng595+s3J1lMB9rZPt7Z+tFQKR2ETRz8UQGs3jLN1On
	 3SaWv66hy5VlBwv+tBjQPGdBPY80NxAW8oJQJDl1IdCnNJO32JeB3syMpN3LMrcsBAzmG
	 chjN72o2aOMFD2IbWyJeJVmEWaCBHa0SQQumqRwDv1PNo93qxV3G11X/nSeeH7uRKPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrNDmK5O;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A833A606A696
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A833A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrNDmK5O
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952e8420bdbso584570185a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492064; x=1799096864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGXpNwIs2kLEtw2S2agweRMzrrQNuUgTFvEhtSGe9QY=;
        b=rrNDmK5OOrzdLtZd5p1BUnLKCUG87Ne2u0YOEufxOsRUOvOgydRgGD/LuQ/ZRw5sgp
         NR17gSbrPxfaDabotkrrxJmN/FHioS7FAGmgLxTAfLqMCxww5b6u/QwdzIaHmdg6pjdp
         oc79NveHmd0Qu0eFF/r+0uKCgLLOsR2SrseLrlpJHS0yt5b+vHrz4rGQV2hEjIxDrkyu
         Qygw0sUNRQc2SODxM6birg2LQ8xuuZH5qjoqs0lzx+cQSq04CAoX3TmxifI/G/ZrzY2O
         pDpXRRvw/yPagaQOBrQks4pAtQQnT0L1kCl+nQDIWg/FCCJ3xC1IpzZMdkjHt/A8HIf2
         hGdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492064; x=1799096864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MGXpNwIs2kLEtw2S2agweRMzrrQNuUgTFvEhtSGe9QY=;
        b=Kc8kNKoV89r+9ceNpqy8GTAHMK/N6T/TDCY1318D9DmVmybhG5w+46wDxJ4WuxLE1/
         RlecrxIeXH3VP7DMpjUf4Y+RN58WHp+stZs8LXoDkxY05y4ABApgIPWPr98hs9lZG+/T
         2MxIOq4SndLQU+x8I876/3Ia1i7aqK8HNFlnVcxiVv4z/Z8OfzfZ00igJPL2Q/0xlcjs
         bzX2hKSeMJ5Yd68/3OYQ0jo7lrw3mn1z9xFKVoz5M2MxHajSlRlkuYiQ4CdxG7gmbifa
         ugvXCEXUU18IlM+FHnqqKZoIbxAEh+oTG5l8WFHR4u8l50Z253kQUJgDZjsE51deuywG
         8+gw==
X-Gm-Message-State: AB4q+uFJ9fGAQkIRNJg6wRmURFC6IhddhcP7TaSKkwITIHudjQaXfs0d
	keJn9pmgw8tvmmQkxefgL/MziClTuR2Ti/6B/Ti+lSP4KAlD6k+Sb86vVVN4M0+i
X-Gm-Gg: AZFdTZeAlFF6aG3qfXRClQmkOgOuEx5yjM9IVs66nPPnzbayhKV0nZuERhSQlQFLNfv
	IYJFqVz1ANs+oykIgMCcOTojKSvUNIGkmcfEaYTHAiFbEc/DFMaGatO80McS7IO9ITX+61N7Gby
	5tG3DGVx/Yt+C6bPbD7c158j2BG80F9uADN2jZ0X3ZsIL01KRiPCCfIK2sFgDU247RN6ep8lhOq
	Taoy6Ujk3HVDWHg8a9SUXGVUR7uCa1t+gdgZyfHCW+NyID698daar9ZxySEQZFq4MnX5nBW4SZB
	KrByeqXDfDdroLjh30TJztX134r5QIONI4ijM0NwmXnliucD8Ogzh2n8Wf9mTDpA3HFF4IZkJz1
	n/C5y40ZFpF+0PA0yE9EixEfxykBdXxA1j4XICuV5Vt59ONo8f/oVKSYUyxVqbd5Mf01PZmGeiF
	15VIRTxyW5AOIce6Xj/d0P1gDYBgt5M1SEFeALnCJe9A9b6Uj1j8zLuYyGHectSM+O0SRjS76hJ
	j/2uF6RQOEQnDsrU6rQeJZ4RFOitVVvLld6Dh3QupA+C/Af0naR3Uk2rlc4palfmYahoI7Vk8Rx
	rXZ8iRBchHFMSBf+yjWLlIWgIcwA0LJCT8nBiiY9UjGAVMj1h4uinO3sh1yOVjBUVZPvhO2ywq8
	0qrooN52CmS1PFNVv5KxNcLViymY6K+c5ydVPuHj4PkqLL7/Y2Xnv6lyqX7t89L69gd2j6SGo3y
	3cowoBEweCPgeE13oi2eAOzuwaR3ivUVXFDBQhppVzianxRs0Lv4bsdexawz/6i+vXHjEc
X-Received: by 2002:a05:620a:44c8:b0:94f:2cf:74f1 with SMTP id af79cd13be357-9562bf0c712mr3860893985a.25.1798492063685;
        Mon, 28 Dec 2026 13:07:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 057/423] dbus: accept a hyphen in the name of a policy type
Date: Mon, 28 Dec 2026 16:00:08 -0500
Message-ID: <20261228210648.3758819-57-stephen.smalley.work@gmail.com>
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

change_default_policy() of the org.selinux service refuses a policy
type with a hyphen in its name, such as refpolicy-arch, with

    ValueError: Invalid policy name: refpolicy-arch

and leaves /etc/selinux/config as it is.  The sepolicy GUI, which
calls the method, offers every directory of /etc/selinux as a policy
type.

Commit 55f08a3b5315 ("dbus/selinux_server.py: validate policy config
value") allows letters, digits, "_" and "." in the name.  Allow "-" as
well.  A name with a slash, white space, a line break or a character
that is special to the shell is refused as before; fixfiles reads the
file as a shell script.

Add a test for the method, and a test target that runs it.

Reference: ANT-2026-DMLLJULF
Fixes: 55f08a3b5315 ("dbus/selinux_server.py: validate policy config value")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 dbus/Makefile                            |  2 +
 dbus/selinux_server.py                   |  2 +-
 dbus/tests/test_change_default_policy.py | 73 ++++++++++++++++++++++++
 3 files changed, 76 insertions(+), 1 deletion(-)
 create mode 100644 dbus/tests/test_change_default_policy.py

diff --git a/dbus/Makefile b/dbus/Makefile
index 55ffaf764576..1733078453cd 100644
--- a/dbus/Makefile
+++ b/dbus/Makefile
@@ -1,3 +1,4 @@
+PYTHON ?= python3
 PREFIX ?= /usr
 
 all:
@@ -17,4 +18,5 @@ install:
 relabel:
 
 test:
+	@$(PYTHON) tests/test_change_default_policy.py -v
 	@$(PYTHON) tests/test_config_fallback.py -v
diff --git a/dbus/selinux_server.py b/dbus/selinux_server.py
index 1a7895d1fcde..37981d2c7f88 100644
--- a/dbus/selinux_server.py
+++ b/dbus/selinux_server.py
@@ -156,7 +156,7 @@ class selinux_server(dbus.service.Object):
     def change_default_policy(self, value, sender):
         if not self.is_authorized(sender, "org.selinux.change_default_policy"):
             raise dbus.exceptions.DBusException("Not authorized")
-        if not re.fullmatch(r'[A-Za-z0-9_.]+', str(value)):
+        if not re.fullmatch(r'[A-Za-z0-9_.-]+', str(value)):
             raise ValueError("Invalid policy name: %s" % value)
         path = selinux.selinux_path() + value
         if any(os.path.isdir(confdir + value) for confdir in SELINUX_CONFDIRS):
diff --git a/dbus/tests/test_change_default_policy.py b/dbus/tests/test_change_default_policy.py
new file mode 100644
index 000000000000..df4f81c3b4be
--- /dev/null
+++ b/dbus/tests/test_change_default_policy.py
@@ -0,0 +1,73 @@
+import os
+from pathlib import Path
+import sys
+import tempfile
+import unittest
+from unittest import mock
+
+# Load the service with stand-ins, so no bus, polkit or real policy is needed.
+dbus = mock.MagicMock()
+dbus.service.Object = object
+dbus.service.method = lambda *args, **kwargs: lambda function: function
+selinux = mock.MagicMock()
+modules = {
+    "dbus": dbus,
+    "dbus.service": dbus.service,
+    "dbus.mainloop": dbus.mainloop,
+    "dbus.mainloop.glib": dbus.mainloop.glib,
+    "gi": mock.MagicMock(),
+    "gi.repository": mock.MagicMock(),
+    "selinux": selinux,
+}
+
+sys.dont_write_bytecode = True
+sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
+with mock.patch.dict(sys.modules, modules):
+    import selinux_server as server_module
+    from selinux_server import selinux_server
+
+CONFIG = "SELINUX=enforcing\nSELINUXTYPE=%s\n"
+
+
+class ChangeDefaultPolicyTests(unittest.TestCase):
+    def setUp(self):
+        directory = tempfile.TemporaryDirectory()
+        self.addCleanup(directory.cleanup)
+        self.root = directory.name + "/"
+        selinux.selinux_path.return_value = self.root
+        patcher = mock.patch.object(server_module, "SELINUX_CONFDIRS",
+                                    (self.root,))
+        patcher.start()
+        self.addCleanup(patcher.stop)
+        self.config = Path(self.root, "config")
+        self.server = selinux_server()
+        self.server.is_authorized = lambda sender, action_id: True
+
+    def change(self, name):
+        self.config.write_text(CONFIG % "targeted")
+        self.server.change_default_policy(name, sender=":1.42")
+
+    def test_installed_policy(self):
+        for name in ["mls", "refpolicy_arch", "refpolicy.2", "refpolicy-arch"]:
+            with self.subTest(name=name):
+                os.mkdir(self.root + name)
+                self.change(name)
+                self.assertEqual(self.config.read_text(), CONFIG % name)
+
+    def test_missing_policy(self):
+        with self.assertRaisesRegex(ValueError, "does not exist"):
+            self.change("refpolicy-arch")
+        self.assertEqual(self.config.read_text(), CONFIG % "targeted")
+
+    def test_invalid_name(self):
+        for name in ["", "a/b", "a\n", "a\nSELINUX=disabled", "a b", "a;b",
+                     "$(a)"]:
+            with self.subTest(name=name):
+                os.makedirs(self.root + name, exist_ok=True)
+                with self.assertRaisesRegex(ValueError, "Invalid policy name"):
+                    self.change(name)
+                self.assertEqual(self.config.read_text(), CONFIG % "targeted")
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

