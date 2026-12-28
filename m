Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492049;
	b=1lvvzS3mFDeiIgEjE1qKmTjzAgbBOfOxT3jXt1PZJSuyLvKp38/YkikdyD0vMTiqcyW2
	 s70i7A+u4SWuJ1IHHqbyBaJdz0UQc11k3LfLh6P5ULF6Gi/6JAFPcG7XqUMfInCHT0st1
	 zouvHft+uieWUizgzUCMLSiK/qMOohOWuumcjdtNZ+/bOGUBDD1HKk5U0Qt+g07TtLn4b
	 vujItl4Ob9E80z7MycdJ4s+v+L0XJfbYjwy8iP+2fnSfk5jb8M3Lan7r1YYzQ2bTg3Jav
	 BpyA/wzM08ThleJmO2g9Tq5ruzBKJAYpyp8NiXihkvSDZjYqCICwGdPSGVHkvRxg3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/OXAdROXwhmFhAbEyfhMBM2QQA/ylHgB4vY4Aa89pBc=;
	b=Ld3ykRahi1KQE/HhO2Lkj4INHZZc2cfJXPKshk64+D8NaLXquPW5KmsuL3Km7WGp44lP
	 VfvwTFiC6hoCyYondBi7BsAmB/Hak9c5ysdqJ6Y8uXv8+2yrT8Npa8nTPNFeE0h/Xa9Nz
	 +d1KTXg1IAxWVPB9p/7vY1C39ZIYXJabEDRFQQSZRLC/mFzQYKOFn8VX1sU/o4mthHejG
	 vy0RLW64pKoq4jNXUHKUQ2oLJkyEANnCkOIs5AzBaKASbooNC+NPl7c+IpWpSfNsBrmc9
	 sakHmXnTsv3i/xZr4pB6EGVlpAZOCidp0M2OgDtfNySfPB2lH/Y5o67NBvYi9tOUnlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5Jp6fTQ;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECC5606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECC5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5Jp6fTQ
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b0803169eso573585085a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492048; x=1799096848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/OXAdROXwhmFhAbEyfhMBM2QQA/ylHgB4vY4Aa89pBc=;
        b=Q5Jp6fTQv/ipdzSTZc2sXViRjC6UAgbDB2pklQm0iEcF0IxqC2AQT84lfb/scztfT1
         8jp9gI7aLoaPtQ7p/3CLgnf1b031SCUnAJf5MCBcG6AgibYUAccFtJfYE/mf0K817bQe
         zGR+PVgIeBCr1DCHRTlh6o0Ei5HvX3/jUxTD1tPIHQloEZOQY1UeE7IFcSK6Icd4O9bY
         AH8YvYWiV0ejYYfX9mAu5Yl2BNaR5TE0yNahSVDzF4msLwA7wc13gazPJbkV5odtZKXd
         iGYEU2n5uQmpv+DscKbv6dgOW+yEohc/tdI9Ve8zI5mibSD81BzQaWATPs0kHV/jvhGq
         K1Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492048; x=1799096848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/OXAdROXwhmFhAbEyfhMBM2QQA/ylHgB4vY4Aa89pBc=;
        b=z8EYAshBUxFhtDAzf9BhEsmRKI5OvlOOqgP/DBnKzuNgNeC1o8z7cs9ZnbprYH3oid
         GjAFCk1bbtIr6Y6jh+JSUZ6pnKrWOn5q6WrJmF1y6fGEImSjXkI3ig3VcvOMets4Msxe
         mxNkvYZTTsesxq7UAXbGMWxsC+svGBnUjQyX8nx8XUoNC3kdi1cBFH+6KrRnQBds149w
         RbxpvydCvtpfQ+ntvPU9XVyjQA3vWPkWSiJKolASsoZ1xhmRSAoUpqSuNINsBt/tl13g
         yQZNfIvYuxVMpzOv/q8n/9aXgfmiP7w1j2FK/ZDD1JtdK2NA8IDbgr4nwWUSVXCrfgUZ
         pQQg==
X-Gm-Message-State: AB4q+uFNUEeT1KqjwnJdhSKnrsSTY+giotLcVqgBB/ghdWBhVGASksJe
	+Hynt8ET8Tjxt4szzQrM9GPJlr+plpF09S/2sos9qN/FtKgtQiiKMBNEaqjuGHkL
X-Gm-Gg: AZFdTZfyPvPio7DqCfqu6OwDO4rCpMdKqjql4OEaJQSs6nPlBgHB98GM0KdQdM1IRYd
	3fE5tbX0weo/B7M+JZN12dAaAl0f/OPVQJNBX3lvgTvkiRCXxIqWXjS9xyAo69Hlz/ffZC7+tl4
	A3IQcQbr9ArKeiPzvyTIZq8lCNmEbU8Edb378fY8cGaQUmzTktci8E+/TQRMKp76dlSpjQltXSt
	KiSfyT4bufJQ6/vHPjd9T3IKwVF6QIv9grn/R2G798MsRXQIKCLT3WRc0EceY2YCQcjfQ4uNacB
	nm29hZndY594Dpp2JNJDrd+0g/iYdlfTxkid5QuyLFu6470BOevZpQb091HxUF2jdT0QA4YJBM+
	LnTrX9f+xLnAHoaffcHMWYjjDITZ0G0KcMqP7uW0en6eKH7/EN4UCC3sjn9CuFlAVTJJiiGyMug
	8tNf88g1g9RCyTR+CYi+tHpuPzjFW8JGp4VXYiwcHVH81iazQCfTLojqT06Za4ny/hFFP1qi++T
	MtFDaapJtQW3rRdrR9VI/nC0nyuz/x6d+95UTOn4rKSoMVDS7BQyOzzg6ekU5RMV1DQCRwyfPTV
	z7V61ZG8yrJ7KbwjdhQHrtNouG1FmeJoLsV6Lo+BzfUovS6bnMAnaJO/pJ7XbaKbOSJelSjs1i7
	iDN4zqycesD9QmzuRt0ttyDS5gz9xauxij3ohc3zuArpQZpcg5AFARUlORirkMA0quKmymVGLus
	5qcj1NDIZl8eSuCaCA+8dP23e0XAtCBLG8NfKyj+TeW30B2TjHExNBLakywrFK+wahIBtpGw==
X-Received: by 2002:a05:620a:44c7:b0:945:f099:8776 with SMTP id af79cd13be357-9562774dfaemr3813285285a.4.1798492048392;
        Mon, 28 Dec 2026 13:07:28 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 031/423] python/sepolicy: generate: keep the path of a found init script plain
Date: Mon, 28 Dec 2026 15:59:42 -0500
Message-ID: <20261228210648.3758819-31-stephen.smalley.work@gmail.com>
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

sepolicy generate --init fails for a daemon that has an init script of
its name in /etc/rc.d/init.d:

    # sepolicy generate --init /usr/sbin/demod
    ...
    ValueError: Cannot represent path in RPM spec: '/etc/rc\\.d/init\\.d/demod'

The .te, .if and .fc files are written by then, the spec file and the
setup script are not, and the entry for the init script in the .fc file
is /etc/rc\\\.d/init\\\.d/demod, which does not match the script.

gen_writeable() records the script that it finds as a regular
expression, with the dots escaped.  The path of the script is used as a
path everywhere else: generate_fc() escapes it for the .fc file since
commit e38dc14f39e5 ("python/sepolicy: escape literal paths written to
generated .fc files"), and generate_spec() refuses a path with a
backslash since commit f03b248da3d4 ("sepolicy: keep relabel paths
literal in generated scripts").  Before that commit the command ended
without an error and left the entry that does not match.

Record the path as it is.

Reference: ANT-2026-CEVAC6AX
Fixes: e38dc14f39e5 ("python/sepolicy: escape literal paths written to generated .fc files")
Fixes: f03b248da3d4 ("sepolicy: keep relabel paths literal in generated scripts")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                      |  1 +
 python/sepolicy/sepolicy/generate.py          |  2 +-
 .../tests/test_generate_initscript.py         | 63 +++++++++++++++++++
 3 files changed, 65 insertions(+), 1 deletion(-)
 create mode 100644 python/sepolicy/tests/test_generate_initscript.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index 518129805fca..31ab02ebc8b5 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -24,6 +24,7 @@ sepolgen:
 
 test:
 	@$(PYTHON) test_sepolicy.py -v
+	@$(PYTHON) tests/test_generate_initscript.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/generate.py b/python/sepolicy/sepolicy/generate.py
index 3165ad0555ae..a21bbdffdc1b 100644
--- a/python/sepolicy/sepolicy/generate.py
+++ b/python/sepolicy/sepolicy/generate.py
@@ -1377,7 +1377,7 @@ allow %s_t %s_t:%s_socket name_%s;
             self.add_dir("/var/lib/%s" % self.name)
 
         if os.path.isfile("/etc/rc.d/init.d/%s" % self.name):
-            self.set_init_script(r"/etc/rc\.d/init\.d/%s" % self.name)
+            self.set_init_script("/etc/rc.d/init.d/%s" % self.name)
 
         # we don't want to have subdir in the .fc policy file
         # if we already specify labeling for parent dir
diff --git a/python/sepolicy/tests/test_generate_initscript.py b/python/sepolicy/tests/test_generate_initscript.py
new file mode 100644
index 000000000000..988a410f1751
--- /dev/null
+++ b/python/sepolicy/tests/test_generate_initscript.py
@@ -0,0 +1,63 @@
+"""Check what sepolicy generate writes for an init script that it finds.
+
+gen_writeable() looks for the files of the daemon by its name. The path of
+its init script goes to the .fc file as a regular expression and to the
+setup script and the spec file as an argument of restorecon.
+"""
+import os
+import re
+import sys
+import types
+import unittest
+from unittest import mock
+
+# generate.py of this tree, without setools and without a policy
+sys.dont_write_bytecode = True
+HERE = os.path.dirname(os.path.abspath(__file__))
+sepolicy = types.ModuleType("sepolicy")
+sepolicy.__path__ = [os.path.join(HERE, "..", "sepolicy")]
+sepolicy.get_all_types = sepolicy.get_all_attributes = list
+sepolicy.get_all_roles = list
+sepolicy.PORT = None
+sepolicy.info = lambda *args: []
+sys.modules["sepolicy"] = sepolicy
+
+from sepolicy import generate  # noqa: E402
+
+INIT_SCRIPT = "/etc/rc.d/init.d/demo"
+
+
+class InitScriptTests(unittest.TestCase):
+    def setUp(self):
+        self.policy = generate.policy("demo", generate.DAEMON)
+        self.policy.set_program("/usr/sbin/demo")
+        # Of the files that are looked for, only the init script exists,
+        # and no package owns the program.
+        with mock.patch.object(self.policy, "_policy__extract_rpms"), \
+                mock.patch.object(os.path, "isdir", return_value=False), \
+                mock.patch.object(os.path, "isfile",
+                                  lambda path: path == INIT_SCRIPT):
+            self.policy.gen_writeable()
+
+    def test_fc(self):
+        entries = [line.split() for line in
+                   self.policy.generate_fc().split("\n")
+                   if "demo_initrc_exec_t" in line]
+        self.assertEqual(len(entries), 1)
+        # without the quotes for m4
+        pattern = entries[0][0].strip("`'")
+        self.assertTrue(re.fullmatch(pattern, INIT_SCRIPT),
+                        "%r does not match %r" % (pattern, INIT_SCRIPT))
+
+    def test_sh(self):
+        self.assertIn("restorecon -F -R -v -- %s\n" % INIT_SCRIPT,
+                      self.policy.generate_sh())
+
+    def test_spec(self):
+        with mock.patch.object(generate, "get_rpm_nvr_list", return_value=None):
+            spec = self.policy.generate_spec()
+        self.assertIn("restorecon -R -- %s;" % INIT_SCRIPT, spec)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

