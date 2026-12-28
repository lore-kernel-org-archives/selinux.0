Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492075;
	b=0nSuRYEwbI6Gq7NObLOszxop5g8EcnLcG8zG7fw7svmD6NkOBBMmClAcv0Dn44/KWDGX
	 uDowskvR550CnWX2YTFBMivYEn0TokvUzW6z56n88QaK6EolILxmwag0TjF2UiBrj/ByK
	 AHOY03DH195jsQyQ4PburPq0Eidtu7uoxOr122faP/e1yAN7nkjg3ebmQdquX1P6IaBaX
	 LIsXza5KP3Gr82983VxwqPt3DOLxBVpjXEySxJTeKx2KNbQIsPE0ZimZVm7RaBF5Ey2Oa
	 htVgGz8QR7N72sIsCIDLaXnoaDu1466+wkZbys/656CGK0c2sam6Yb5/WfyWwRgk+8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7weR3i5q5XaSDtjkxF05tb4Rdj0TKXKgh+Q/n8HxZ+4=;
	b=lLGLBLbrYRiFfWV4g8eZo771xK/+HVmzkA0+DdnDzMDOIU3GByskteu+Bjb/099RLzYL
	 B1d4BNIIZqe1i6I/Ohfnr3ngsshfhC5u+oGZ0n6lDawu/iDCKFFiVcFf3y8u0+xyKBdne
	 q3N8qbc/fe6Av+frb/alUFL77zLRfq77ZLoplKEXOWkL29J3TmlRk1i4K/b0wOuAljlmI
	 S6OEaRns8rfZm0pbOEmPQ06JLypNhyZu4Ht0IwjHpENoqvXMMyGXhvne+RgUiEcru/lRb
	 lUIbomKL/0LT9gFyCXmXiOo1V+F9ZCtOZPbQ9cVcG48X354ckeSube7KDTpFBamOkKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WP/CgEuR";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844FF606A693
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844FF606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WP/CgEuR
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-951589aea94so579412885a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492073; x=1799096873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7weR3i5q5XaSDtjkxF05tb4Rdj0TKXKgh+Q/n8HxZ+4=;
        b=WP/CgEuRjIrMuluupoXv85bLrrnFVaOBB53Pn5yAe/YrPkHS++FBzZW2QjlJ7xObRK
         Bhp+7xnZr8Mk8igg0Lhm+13mXkxgfVe4KUC19QJ6KjW+/d+8CofJzzoh/jdkB2boMt+c
         ZJ3QNa3ALtaG781ZJIYtTRMzrquJgW16uYDKwrrXE8nSiidh0gPO54XRniXc5xlxH8kJ
         Puq0eYqeSk/Dwq1sq3HNiUarceZe58Lr0TxYlE35HHdloFK4Hmevywa5GyxNgtXhbOkg
         WPD2NmU9NW29oFEGtcH6aeIrOUtX/1+6bi/kCtR5z2BgDr/SkUzmWj1fEOLTGEEHrsrc
         O0IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492073; x=1799096873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7weR3i5q5XaSDtjkxF05tb4Rdj0TKXKgh+Q/n8HxZ+4=;
        b=OHVQg4FxodjVUw4DSi6Opn7UfKa4v6pmqnURmpukUenH1uEFbOC+9S46oGbQE7YIO3
         P3gFmNRDv6TxCTyhh+GWIam2XyqI9s3nCcTSbIu9Ue/vtC3WriJbCB3Q7d8QKS8BtmcP
         z0RLkqdjz31xfvPCs0pFtcKTp6NXUXIQgLHNy7YI9wO38ZTyoUOPiTrHXvjgKBek4E7Z
         aDhRKy+qVgnWMipsNwjDjRp/5AOrWyesXcw9F9ikZr1JJYudEDlTFOu3iCXudnDUnPV1
         D7IXsa6jjID3kmvpQt88TWid5labxZbqewdZeBO97B2wCQimCm05wF24pyfCCBfAxenU
         rhoA==
X-Gm-Message-State: AB4q+uF3584Q0I1qiSzfDvOaX7CGLgiWyb2p07MijdGtnU45JID/Xeo5
	rtNbt3TTZMZWILNUbaLezMAuwnMDE2m9MNY/HrhkxYEZoj4rGci8f9aXD+0cNMwA
X-Gm-Gg: AZFdTZcDCCawYdvpnBGimmkvlLP+07czwY7rXeqmBZtI+7z+aovHv3dwkLtXoxeZO/r
	/Y1kzrc8V+jdJQm/7A+MYnNQQwWcaPxYGMdfAto6ZTlPoXOeFNwUpaTBY8wySV3B/vrnLwh4phC
	zF4f5g2RGlhGHm1ZOcic7Wyvxp1qWvC2CiFvzks97swK4BeM7zwpn/46Fadv7A9bIxwZDy6TzvC
	EEf8n+jKI+/wpezoQB0LP7c9eyKyGUCEvSta60SWBbW4ilI/NAJqPIiUmR6Ck3da8vbrsBZm0r0
	kpmXM5P7Vzq8E6MAZs8mFx1CCtyc6StA7iF2H/ANCUy4Y9xs8bZshNNW0Idq0/BQoboWi8Rg64e
	0gWhrDwgm1fMrdfujzcHQxH8Rfcb44CvTbzx3/MtuZr7zAQiNf/81lF59r19cEMDUWhGjP2tS8/
	vpx6Dl+rqr4OxqVC+PghlcF/XH2XVR2YkcQra8yujKy1J7sGvGz2XGwu2XjbZ58k+l7yghtgES9
	4+by+/EfLVIQM23gr5qWUEI/Z1DpznCQi43kh22/Mtfo+FHKkzh80tO1P7RpZ44PmQ7OyNYmwyC
	EuZhG9t3QogLOjvnb5FpjbCCB5Wfu0FDGcrYfr+VFwOFxCetjKVUQipdkHi8e5Nd+ZFPbyXShoH
	UoH0aw/0EmWlpSyEY3B7HycGj5C/JhXD6AW6Knaj3EAQqTa3wb4rYXkFUW0L5mBUCnu28S2F7M1
	qDRFlmcdeH3niVxmlT5cX8AmadfSYrcbIfpogu6eaIheArzi0eTmeMNWclkaSr9kPmkMtF
X-Received: by 2002:a05:620a:2946:b0:94b:37b:1b63 with SMTP id af79cd13be357-9562c2ecae1mr3663328185a.15.1798492073461;
        Mon, 28 Dec 2026 13:07:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 074/423] semanage: boolean -S: leave the booleans of the running policy alone
Date: Mon, 28 Dec 2026 16:00:25 -0500
Message-ID: <20261228210648.3758819-74-stephen.smalley.work@gmail.com>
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

semanage boolean -m and -D with -S for a store other than the one of
the running policy change the values in the kernel:

    # semanage boolean -S minimum -D

sets the booleans of the running targeted policy that the minimum
store has customized back to the values of the minimum policy.  The
command prints nothing and exits with status 0.

booleanRecords is meant to change the active value only when the store
is the one of the running policy.  It finds that out by comparing the
store with selinux_getpolicytype(), after semanageRecords has called
selinux_set_policy_root() for the store, which makes
selinux_getpolicytype() return the store.  And __reset_value(), which
-D calls for each boolean that it deletes, does not look at the
result, nor at whether the kernel has the boolean.

Remember the policy type from before the first call of
selinux_set_policy_root() and compare with that.  Give __reset_value()
the condition that __mod() has.

Reference: ANT-2026-WJW00EDZ
Fixes: 2d825c616d3d ("python/semanage: Load a store policy and set the store SELinux policy root")
Fixes: c4093826ade4 ("semanage: Reset active value when deleting boolean customizations")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile              |   1 +
 python/semanage/seobject.py           |  13 +-
 python/semanage/test-boolean-store.py | 216 ++++++++++++++++++++++++++
 3 files changed, 227 insertions(+), 3 deletions(-)
 create mode 100755 python/semanage/test-boolean-store.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index 37bf630d4d61..2944f51af238 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -35,6 +35,7 @@ test:
 	@$(PYTHON) test-permissive-store.py
 	@$(PYTHON) test-login-import.py
 	@$(PYTHON) test-boolean-import.py
+	@$(PYTHON) test-boolean-store.py
 	@$(PYTHON) test-port-zero.py
 	@$(PYTHON) test-semanage.py -a
 clean:
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index 6ad2771dcbfa..afa3e73a396e 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -245,6 +245,7 @@ class semanageRecords:
     handle = None
     store = None
     args = None
+    localstore = None
 
     def __init__(self, args = None):
         if args:
@@ -260,6 +261,10 @@ class semanageRecords:
         self.sh = self.get_handle(self.store)
 
         rc, localstore = selinux.selinux_getpolicytype()
+        # selinux_set_policy_root() below changes what selinux_getpolicytype()
+        # returns, so only the first answer is the type of the running policy
+        if semanageRecords.localstore is None:
+            semanageRecords.localstore = localstore
         if self.store == "" or self.store == localstore:
             self.mylog = logger()
         else:
@@ -2772,12 +2777,10 @@ class booleanRecords(semanageRecords):
 
         try:
             rc, self.current_booleans = selinux.security_get_boolean_names()
-            rc, ptype = selinux.selinux_getpolicytype()
         except:
             self.current_booleans = []
-            ptype = None
 
-        if self.store == "" or self.store == ptype:
+        if self.store == "" or self.store == self.localstore:
             self.modify_local = True
         else:
             self.modify_local = False
@@ -2918,6 +2921,10 @@ class booleanRecords(semanageRecords):
     def __reset_value(self, name):
         name = selinux.selinux_boolean_sub(name)
 
+        # As in __mod(), only the running policy has an active value
+        if not self.modify_local or name not in self.current_booleans:
+            return
+
         (rc, k) = semanage_bool_key_create(self.sh, name)
         if rc < 0:
             raise ValueError(_("Could not create a key for %s") % name)
diff --git a/python/semanage/test-boolean-store.py b/python/semanage/test-boolean-store.py
new file mode 100755
index 000000000000..00cace8c6541
--- /dev/null
+++ b/python/semanage/test-boolean-store.py
@@ -0,0 +1,216 @@
+#!/usr/bin/python3
+#
+# Exercise seobject.booleanRecords against a private, throw-away policy
+# store and check when it asks libsemanage to change the active value of
+# a boolean, i.e. the value in the running kernel: only when the store it
+# manages is the one of the running policy and that policy has the boolean.
+# This needs neither root nor an SELinux enabled system, only the selinux
+# and semanage bindings: the questions seobject asks libselinux about the
+# running system are answered by the test.
+
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+from unittest import mock
+
+import semanage
+
+# seobject imports sepolicy (which requires setools) at module level, but
+# the boolean record operations exercised here never use it. Provide an
+# empty placeholder when setools is not available, e.g. in CI, so that
+# seobject itself is still exercised.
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
+# Test the seobject next to this directory, not an installed one.
+sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
+
+import seobject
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
+(class test_class (test_perm test_bool_perm))
+(classorder (test_class))
+(allow test_t self (test_class (test_perm)))
+(boolean test_bool false)
+(booleanif test_bool
+    (true (allow test_t self (test_class (test_bool_perm)))))
+"""
+
+STORE = "store"
+
+
+class BooleanStoreTests(unittest.TestCase):
+
+    # libsemanage sets up the paths of a store once per process, so all
+    # tests share one store.
+    @classmethod
+    def setUpClass(cls):
+        cls.root = tempfile.mkdtemp(prefix="semanage-boolean-test-")
+        os.makedirs(os.path.join(cls.root, "etc", "selinux"))
+        with open(os.path.join(cls.root, "etc", "selinux", "semanage.conf"), "w") as f:
+            f.write("disable-genhomedircon = true\n")
+            f.write("[sefcontext_compile]\n")
+            f.write("path = /bin/true\n")
+            f.write("args = $@\n")
+            f.write("[end]\n")
+        base = os.path.join(cls.root, STORE, "active", "modules", "100", "base")
+        os.makedirs(base)
+        with open(os.path.join(base, "cil"), "wb") as f:
+            f.write(BASE_CIL)
+        with open(os.path.join(base, "lang_ext"), "w") as f:
+            f.write("cil")
+
+        semanage.semanage_set_root(cls.root)
+        cls.sh = semanage.semanage_handle_create()
+        semanage.semanage_set_create_store(cls.sh, 1)
+        semanage.semanage_set_reload(cls.sh, 0)
+        # Do not spawn setfiles to validate file contexts: the test policy
+        # defines none, and the host setfiles may not match the libsepol
+        # this test was built against (or may not exist at all).
+        semanage.semanage_set_check_contexts(cls.sh, 0)
+        semanage.semanage_set_store_root(cls.sh, "")
+        semanage.semanage_select_store(cls.sh, STORE, semanage.SEMANAGE_CON_DIRECT)
+        semanage.semanage_connect(cls.sh)
+        # Build the policy: the booleans are read from it.
+        semanage.semanage_begin_transaction(cls.sh)
+        semanage.semanage_set_rebuild(cls.sh, 1)
+        semanage.semanage_commit(cls.sh)
+
+    @classmethod
+    def tearDownClass(cls):
+        semanage.semanage_disconnect(cls.sh)
+        semanage.semanage_handle_destroy(cls.sh)
+        semanage.semanage_set_root("/")
+        shutil.rmtree(cls.root)
+
+    def setUp(self):
+        # What libselinux would tell seobject about the running system:
+        # its policy type, which selinux_set_policy_root() replaces, and
+        # the booleans of the kernel.
+        self.policytype = STORE
+        self.kernel = {"test_bool": 0}
+        self.set_active = mock.Mock(side_effect=self.kernel_set_active)
+        patches = [
+            mock.patch.object(seobject.selinux, "selinux_getpolicytype",
+                              lambda: [0, self.policytype]),
+            mock.patch.object(seobject.selinux, "selinux_set_policy_root",
+                              self.set_policy_root),
+            mock.patch.object(seobject.selinux, "security_get_boolean_names",
+                              lambda: [0, list(self.kernel)]),
+            mock.patch.object(seobject.selinux, "security_get_boolean_pending",
+                              lambda name: self.kernel[name]),
+            mock.patch.object(seobject.selinux, "security_get_boolean_active",
+                              lambda name: self.kernel[name]),
+            mock.patch.object(seobject.selinux, "selinux_boolean_sub",
+                              lambda name: name),
+            mock.patch.object(seobject.sepolicy, "load_store_policy",
+                              lambda store: None, create=True),
+            mock.patch.object(seobject, "logger", seobject.nulllogger),
+            # libsemanage would write the active value to the kernel.
+            mock.patch.object(seobject, "semanage_bool_set_active",
+                              self.set_active),
+            # Hand seobject the connection to the private store, and have
+            # it look at the running system anew in every test.
+            mock.patch.object(seobject.semanageRecords, "handle", self.sh),
+            mock.patch.object(seobject.semanageRecords, "store", None),
+            mock.patch.object(seobject.semanageRecords, "localstore", None,
+                              create=True),
+        ]
+        for p in patches:
+            p.start()
+            self.addCleanup(p.stop)
+
+    def set_policy_root(self, path):
+        self.policytype = os.path.basename(path)
+        return 0
+
+    def kernel_set_active(self, sh, key, boolean):
+        name = semanage.semanage_bool_get_name(boolean)
+        if name not in self.kernel:
+            return -1
+        self.kernel[name] = semanage.semanage_bool_get_value(boolean)
+        return 0
+
+    def customize(self, records):
+        """Set test_bool, off in the policy, to on in the store."""
+        records.modify("test_bool", "on")
+        self.assertEqual(records.get_all(True)["test_bool"][0], 1)
+
+    def deleteall(self, records):
+        """Drop the customization: the store is back at off."""
+        records.deleteall()
+        self.assertEqual(records.get_all(True), {})
+        self.assertEqual(records.get_all()["test_bool"][0], 0)
+
+    def test_running_store(self):
+        records = seobject.booleanRecords(STORE)
+        self.customize(records)
+        self.assertEqual(self.kernel, {"test_bool": 1})
+        self.deleteall(records)
+        self.assertEqual(self.kernel, {"test_bool": 0})
+
+    def test_running_store_boolean_not_in_kernel(self):
+        self.kernel = {}
+        records = seobject.booleanRecords(STORE)
+        self.customize(records)
+        self.deleteall(records)
+        self.set_active.assert_not_called()
+
+    def test_other_store(self):
+        self.policytype = "running"
+        self.kernel = {"test_bool": 1}
+        records = seobject.booleanRecords(STORE)
+        self.customize(records)
+        self.deleteall(records)
+        self.set_active.assert_not_called()
+        self.assertEqual(self.kernel, {"test_bool": 1})
+
+    def test_other_store_later_object(self):
+        # As in "semanage import -S STORE": an earlier record object has
+        # already pointed libselinux at the store.
+        self.policytype = "running"
+        self.kernel = {"test_bool": 1}
+        seobject.semanageRecords(STORE)
+        self.assertEqual(self.policytype, STORE)
+        records = seobject.booleanRecords(STORE)
+        self.customize(records)
+        self.deleteall(records)
+        self.set_active.assert_not_called()
+        self.assertEqual(self.kernel, {"test_bool": 1})
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

