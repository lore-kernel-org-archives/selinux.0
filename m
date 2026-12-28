Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492182;
	b=GESI2c91Kn12pB10DkT7Ma2ydNXgs36AJrwIejEi0RZPyKAJ6wOhAmi/sYqYf9DFngDD
	 M44S0blju3645y50iUHPg+ccshcqlrsVY307PD8KJAng72ymQxiKGYqqyE4W3IexGYZrh
	 hgXoB/+TlXekrmgWIcHBKlCdhZ7su6XdlmJLB4qBNFdBD98ItNGHyhbNv/omfoGNrMbRL
	 +1iH10ZB6rxyvAzLsxLRFPN5VcwSu6JRu0KFBJV49UqtdAgidgoXzAaZw736DeCH7/Ym6
	 otE84jXciVp+sxs6GoIOTnR+Xd0HsoA9AO/UWgZDcTIOEH1bCwkhpSDYpLm6iLdimaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X2HKJd3swETBhXXNinehXEJGwNK5Kw5AAmFSzGBxhHE=;
	b=zW/Jyyro6tO1sD1i18JLKzokxfGsSKW2op5YoBAdP2xkiia/qkO1As5iBkNXbet8iNa4
	 zlzqF1gakxjkHAZGGP53wHcCyNfDEpt3cbi+ngRpmQeDMSdzNmXkxDgE/TgTNdnXSkmpU
	 ozncUSL80JGXnFqR1Ag8s5Peebk/24HsahY/Fb5BJ8amF/v+hjnEZLo/rCFBymeNoMuDZ
	 lyv9cPVwUhRxuEB0/ygSPbld5uvMw7vdQUQA6Qcu4XKtwIH4NZt4a0CxbxeuZc3OUwHSm
	 +HiXQ7PMmK1g7fbARIkzHlNJESL21Dpbj4nlbnTKJbi7w9rl9NqwPE4mxGgzsvEZ5zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWM7CJpE;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7335606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7335606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWM7CJpE
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-95275a6db79so579535685a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492181; x=1799096981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2HKJd3swETBhXXNinehXEJGwNK5Kw5AAmFSzGBxhHE=;
        b=LWM7CJpET7ed3hf/cDez62zRm3VLD4tffHaqzRuqcskWg1Bw5x0cDNzS5LMVmsEhfX
         Z2SiR7UL7zzbOoOaZmTdM71q1Tv7tzUH6Nbb3hZBzeXelY/62CyiOBsIzOJBNXfTjmWy
         sUyNDfb+F6M38QbKmkuorr/Qzn1oMbFWwMhMNJkynxB3+8d5TtsllGR4th0hpHsGw/LW
         7jJEv854gLL1mIBtVd7OK7Dq79MJFEasJmVHnaE5j0wb8Z6vs+A/YQMrMF6vi8y1J/Ep
         8i0ILAz8LN9zR/Lba7UBCIFxkj5mntZIov/cUwFCt+qmWJq4Q+8bvZi5S7vM3k8qZlLV
         kAKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492181; x=1799096981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2HKJd3swETBhXXNinehXEJGwNK5Kw5AAmFSzGBxhHE=;
        b=EWJMkqE37fkaCpFC4diNzgNzfjghG8iozxgOsdk79M4BG0w6LOMZKWz2DAcHyy+gyE
         84VQinm6H1PsIbAD74uloc2Vo7DCU0GpJqqyBo90Evpay86vYNfuNX5cweg7L0Rbr1/i
         2PyoxNDDF/caHyPMQcPsU2CiFGOLOrV5cfjEwhXjSqCURPSd2R+hjMvFEpmSbZeEZwep
         qPY/nbOkP/McK/Cdw6c5PqyhQUTNTeJxyNMbVkytuuaT3ogruUQghyk6Ad2n7IP5d0fk
         gefbnhsuxdOEmt6w2UO+7iVwqNzrkXnlHkqOawZYnbeU6KEbetMTWJZoYDwCmM5F4waV
         iiSw==
X-Gm-Message-State: AB4q+uE2sqmZ4Mgq41E25G4ov6YvsEvnBwKQrerQhXk0Rf0dUarphjBZ
	OV0aDqItYdKjqHtnIIvGxV4eT3KiyVezEHHNH54UHEgajGm7cSL68EEkx6S6FcE6
X-Gm-Gg: AZFdTZcJIiQge9rwrMZ11HfO/opivMh6zwCABsQTUkwiPrLJYGNAhqYW9cbwZjUedvK
	u101oJcXt/wSueLEKoqCK+4Q4yx0pbD+ZCfRTP/iN29BduklLIz5m7IlbZ2TlERxMBlSiQ2/Eyc
	w4RhY1rDahAu9sAwEJlvt5kNEMCk1qQsppD8gF4hgaRnGqudufgJ2dPf+XyoCO699rIURm4Bkv+
	zJ5ELSVPo3jFMSXStPEvoRrO0lLpXYv/n7tTYMht65m7AbqlNqNzRRKFMdj3+G93X/ySLF7mBvN
	GU86UV1AjAZFT2m+kfXMmKX7BjgTDLqbx6piZfXksceU74iNM6HBoaFsGkmxAQhBTAKCe3QUsFr
	G5nniSOqZ5OEI0uiccWsnBU2jfYp2F6JKv223UpVi8ZLN4NFwvyg4031eGxQA8E5PJgEXV45QOO
	AIUcHdwyc4o8cUB3zBteWyUYwo2uSRbSo1UolEyVW4Fn3f0rA9YjOjF/JCD/kvbE8V8tWuRltX9
	A023mpXkkV2RKhJweVVVe1GBZFoLtILNw9nUyINpx1CSGaW3sMau1ygvmEqONQ8Ul2vHTc0nWex
	ShFCoRbRrMICczLP5ZBT6HFuFNLvwbvrN9arWlDJQdq9q6vTT8c1T5DxhOQQiUsm9XB1wSSVzMn
	xmNYb+rWlEHV9zkBuMvwGAhf45/bMMo45z9qaY1qFovN472wOJCn9tZTKIYOzCTGohemIHzKOQv
	dI6CxzaQuOb6YRUBP21u/CLnv9EpUhQi9Jh96W0vN0ulLusPRNOf+iakNE1OflcYvL40+qSnjah
	IW2/zANckJ6DxNHAPg=
X-Received: by 2002:a05:620a:1a28:b0:949:3ec9:9d6 with SMTP id af79cd13be357-9562c8bc995mr4122983885a.43.1798492180729;
        Mon, 28 Dec 2026 13:09:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 255/423] semanage: fcontext -m -e: refuse a substitute that ends with a slash
Date: Mon, 28 Dec 2026 16:03:26 -0500
Message-ID: <20261228210648.3758819-255-stephen.smalley.work@gmail.com>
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

"semanage fcontext -a -e /etc/ /srv/chroot/etc" is refused, because
the path that stands for another one must not end with '/'.  The same
with -m, for an equivalence that is there already, is accepted:

    # semanage fcontext -m -e /etc/ /srv/chroot/etc

libselinux then looks /srv/chroot/etc/shadow up as /etc//shadow, which
does not match the entry for /etc/shadow, and the file gets the label
of the files of /etc in general at the next relabel.

modify_equal() never got the check that add_equal() makes.  Make it
there as well, with the same message.  As for -a, "/" stays valid.

Reference: ANT-2026-FZEKQE0A
Fixes: 6f24fe24f697 ("Make sure file equivalance target and source do not end with a /")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile               |   1 +
 python/semanage/seobject.py            |   3 +
 python/semanage/test-fcontext-equiv.py | 158 +++++++++++++++++++++++++
 3 files changed, 162 insertions(+)
 create mode 100755 python/semanage/test-fcontext-equiv.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index 6524d43b857c..121a06da26ce 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -41,6 +41,7 @@ test:
 	@$(PYTHON) test-modify-without-type.py
 	@$(PYTHON) test-user-modify.py
 	@$(PYTHON) test-import-deletions.py
+	@$(PYTHON) test-fcontext-equiv.py
 	@$(PYTHON) test-fcontext-no-audit.py
 	@$(PYTHON) test-port-zero.py
 	@$(PYTHON) test-audit-records.py
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index 1846488701fe..8f9d1902299e 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -2526,6 +2526,9 @@ class fcontextRecords(semanageRecords):
 
     def modify_equal(self, target, substitute):
         self.begin()
+        if substitute != "/" and substitute[-1] == "/":
+            raise ValueError(_("Substitute %s is not valid. Substitute is not allowed to end with '/'") % substitute)
+
         if target not in self.equiv.keys():
             raise ValueError(_("Equivalence class for %s does not exist") % target)
         self.equiv[target] = substitute
diff --git a/python/semanage/test-fcontext-equiv.py b/python/semanage/test-fcontext-equiv.py
new file mode 100755
index 000000000000..0d82adb932d0
--- /dev/null
+++ b/python/semanage/test-fcontext-equiv.py
@@ -0,0 +1,158 @@
+#!/usr/bin/python3
+#
+# Exercise the checks seobject.fcontextRecords makes of a path equivalence
+# (file_contexts.subs), using a private, throw-away policy store. This needs
+# neither root nor an SELinux enabled system, only the semanage bindings and
+# seobject importable.
+
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+
+import semanage
+
+# seobject imports sepolicy (which requires setools) at module level, but
+# the file context operations exercised here never use it. Provide an
+# empty placeholder when setools is not available, e.g. in CI.
+try:
+    import sepolicy  # noqa: F401
+except ImportError:
+    sys.modules["sepolicy"] = types.ModuleType("sepolicy")
+
+try:
+    import setools  # noqa: F401
+except ImportError:
+    setools = types.ModuleType("setools")
+    setools.policyrep = types.ModuleType("setools.policyrep")
+    setools.policyrep.SELinuxPolicy = type("SELinuxPolicy", (), {})
+    setools.typequery = types.ModuleType("setools.typequery")
+    setools.typequery.TypeQuery = type("TypeQuery", (), {})
+    sys.modules["setools"] = setools
+    sys.modules["setools.policyrep"] = setools.policyrep
+    sys.modules["setools.typequery"] = setools.typequery
+
+import seobject
+
+# fcontextRecords formats its log messages with the audit bindings even
+# when nothing is logged. Provide the one helper it needs when they are
+# not available.
+if not hasattr(seobject, "audit"):
+    seobject.audit = types.ModuleType("audit")
+    seobject.audit.audit_encode_nv_string = lambda name, value, length: "%s=%s" % (name, value)
+
+BASE_CIL = b"""
+(typeattribute cil_gen_require)
+(roleattribute cil_gen_require)
+(handleunknown allow)
+(mls true)
+(sid security)
+(sidorder (security))
+(sensitivity s0)
+(sensitivityorder (s0))
+(user system_u)
+(userrole system_u object_r)
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s0)))
+(role object_r)
+(roletype object_r test_t)
+(type test_t)
+(sidcontext security (system_u object_r test_t ((s0) (s0))))
+(class test_class (test_perm))
+(classorder (test_class))
+(allow test_t self (test_class (test_perm)))
+"""
+
+STORE = "store"
+
+
+class FcontextEquivTests(unittest.TestCase):
+
+    @classmethod
+    def setUpClass(cls):
+        # libsemanage works out the paths of the store once in a process,
+        # so all tests have to use the same root.
+        cls.root = tempfile.mkdtemp(prefix="semanage-fcontext-test-")
+        semanage.semanage_set_root(cls.root)
+
+    @classmethod
+    def tearDownClass(cls):
+        semanage.semanage_set_root("/")
+        shutil.rmtree(cls.root)
+
+    def setUp(self):
+        # a new store for each test
+        for name in os.listdir(self.root):
+            shutil.rmtree(os.path.join(self.root, name))
+        os.makedirs(os.path.join(self.root, "etc", "selinux"))
+        with open(os.path.join(self.root, "etc", "selinux", "semanage.conf"), "w") as f:
+            f.write("disable-genhomedircon = true\n")
+            f.write("[sefcontext_compile]\n")
+            f.write("path = /bin/true\n")
+            f.write("args = $@\n")
+            f.write("[end]\n")
+        base = os.path.join(self.root, STORE, "active", "modules", "100", "base")
+        os.makedirs(base)
+        with open(os.path.join(base, "cil"), "wb") as f:
+            f.write(BASE_CIL)
+        with open(os.path.join(base, "lang_ext"), "w") as f:
+            f.write("cil")
+
+        self.sh = semanage.semanage_handle_create()
+        self.assertIsNotNone(self.sh)
+        semanage.semanage_set_create_store(self.sh, 1)
+        semanage.semanage_set_reload(self.sh, 0)
+        # Do not spawn setfiles to validate file contexts: the host setfiles
+        # may not match the libsepol this test was built against (or may
+        # not exist at all).
+        semanage.semanage_set_check_contexts(self.sh, 0)
+        semanage.semanage_set_store_root(self.sh, "")
+        semanage.semanage_select_store(self.sh, STORE, semanage.SEMANAGE_CON_DIRECT)
+        self.assertGreaterEqual(semanage.semanage_connect(self.sh), 0)
+
+        # Bypass fcontextRecords.__init__(), which consults the policy
+        # configuration and the path equivalences of the running system.
+        seobject.is_mls_enabled = 1
+        self.records = object.__new__(seobject.fcontextRecords)
+        self.records.sh = self.sh
+        self.records.noreload = True
+        self.records.mylog = seobject.nulllogger()
+        self.records.equiv = {}
+        self.records.equiv_dist = {}
+        self.records.equal_ind = False
+        # fcontextRecords.commit() writes the equivalences to the
+        # file_contexts.subs of the running system: never let it.
+        self.records.commit = self.commit
+
+    def tearDown(self):
+        semanage.semanage_disconnect(self.sh)
+        semanage.semanage_handle_destroy(self.sh)
+
+    def commit(self):
+        self.records.equal_ind = False
+        seobject.semanageRecords.commit(self.records)
+
+    def test_modify_equal(self):
+        # As when it is added, an equivalence must not get a substitute
+        # that ends with '/': libselinux would look "/srv/chroot/etc/shadow"
+        # up as "/etc//shadow", which only the entries for all of /etc match.
+        self.records.equiv = {"/srv/chroot/etc": "/etc", "/srv/chroot": "/mnt"}
+        for substitute in ("/etc/", "/usr/etc/", "//"):
+            with self.assertRaises(ValueError, msg=substitute) as cm:
+                self.records.modify_equal("/srv/chroot/etc", substitute)
+            self.assertIn("not allowed to end with '/'", str(cm.exception))
+            self.assertEqual(self.records.equiv["/srv/chroot/etc"], "/etc")
+            self.assertFalse(self.records.equal_ind)
+
+        self.records.modify_equal("/srv/chroot/etc", "/usr/etc")
+        self.assertEqual(self.records.equiv["/srv/chroot/etc"], "/usr/etc")
+        # the root directory stays a valid substitute
+        self.records.modify_equal("/srv/chroot", "/")
+        self.assertEqual(self.records.equiv["/srv/chroot"], "/")
+
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

