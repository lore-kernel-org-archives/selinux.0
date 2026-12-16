Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433753;
	b=20raDuQRMZSp6r2Iku45fNEc9ja/OthwxytP/WWPPZXQMT04TC3/d0/U0XwpSZsof8b3
	 6h1l6MNsyMLL1N/J2XBbdEehSqCiyKybK2iU/0Fx0fKUMUpw00fQcmjsuIzA2TAWg/Sr9
	 LU09gQHYOLk9njvwjEz0yqkoN9+lgvHtj1c5UC5269uQCiWB3vR0kbg0D4ojCjoHEtuuW
	 ZBklQgzRpFgyPpyYmChtQhu+DhG2VhuuBNtuTHqQFI7x6wSVIZ9OoLdcos1j8i82XzxQQ
	 2lzabxZFjN7IP0rLYem3YKb5/ghzkztBcEJ6c2O9MyDnwKwtFpzrd9SJYAVGYjlthiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kuFPMtBAda+/VX9pTbnJxnwOma/7NlM9L00yocIiE2c=;
	b=ONA5uxTZTGshD3sQaURR42xBGXCXc9+6y50kQvrm7mZv0qCvtpnXaznVDOXS2fiz4ftD
	 AJbCPpiQEMMXOTmoDLB4fkUN2v5U+vwf+4sOgPU2zr+TcEg5iQbA/LJ8MVN3ANHZOmuzw
	 Ekz4fDnZGcgb+YzxEJSmpJKk4urjdGYSi0+/+vEg8en5aRiSN31OVtXmkrDBKT6fbu+Vq
	 VzoNpe2JBp4lawk4tBrSa53NO+Yoh8KtvoLuX9uL5cKWGulQ2I8ktXK4LDtc47ay4EXN8
	 QKLNPmBXTea2aQztG3XcOyPL9nEAKULdGt1iqIAoyjRX5N8kyhU3yPuc5l4wvflANDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYP1VfIU;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB7D606A321
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 15:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB7D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYP1VfIU
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55f19d45cf4so21676191cf.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 07:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433752; x=1798038552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kuFPMtBAda+/VX9pTbnJxnwOma/7NlM9L00yocIiE2c=;
        b=GYP1VfIUNIZnv6k8yABfR9LDlb0IHoi4pk6egHMxLy5oIvlGEvxGuA7C90iMn/kfVV
         Qno+LAWSnJd+qi1vo3uTkc+5NXzykJnj5roc72hX9rs2mgezooYrSAL5YXXLX0xsGkRE
         cELg90mWXFmFuv3MMYRgRoYVS5ExaJnNw0w4z8EPqwN4DUiQkQeMNFgukxrmYwrb4eNy
         QZPf2zQtAC8mC06lh4q8b76u5vFWONGrxL3Zu3G59d9jeFhcgYhumS8ie4cQ9vwiehIr
         9ABh6AGL4oYnn/jYA51FKAZzRU2VkG29NuYEa1twc9v2a6PIfroW3Q5MTklhaGS8PYEd
         10vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433752; x=1798038552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kuFPMtBAda+/VX9pTbnJxnwOma/7NlM9L00yocIiE2c=;
        b=rzedCJEkz39qUx1YdIIaFKI67xWw2lDctKON3V+vEWUfjzWoaHG/vJdd08uMtXAL01
         3brukd9M0d79O1FrVmOCYHeJj460y3cfOdcWTI2RxdiWswXXubC8b0YlsZi+Sqiiou1M
         Cap+8U5ch0lz32yF29ja317EBHO8ZDL4Ky7Jja/sNWRWsTKAyzBb31ZWZIvmvVR9lJe1
         jGNU1x7HV+Yj/+Q35mZJkNrRFcMWDrYNGIl2dYVESYOjwDdNqVyYIrSJ3XZmgK6mSQwD
         R7v6Yf7q4Zh70KgQVFmBKyLTspBbgGvBGyYu+ahWwjdJe7zohGmRcO3zn8638oBml5Ab
         ifhQ==
X-Gm-Message-State: AB4q+uE88KCOGk5x7fgi39YHMjGLwnz8QaIVNRV5Yras0R2l+fDbCTXe
	RJcPCZolzFQUczP2d+wshtuqAmaMtbPS0Nc5a3LXsuJP3tudSgaJHs5JNLbcoW9x
X-Gm-Gg: AZFdTZfS0o/M/k66zk1+zkuexLOMV3OithD/qCgbDD9VkdKvLMhMeBLA9ulfv6Ix+mR
	CYkqhW1q9IJT5iLmvA4UqZurepui8lFHbtJ4jYTVLslJvX12DISb1GllSQzJB5n3ESlZphDK2LU
	9HSI/gYsYiWK5sxHwwj8XBuSYsvIGmU/ruxhQcoVkC7IXqT2/nwbhry+ZwKJ9HBX8d6DGhbqSsR
	kfly2oQ779hABJdCvtxI6IzIvtmfotYioJOebENY2dQ4khRYEgc+K9K+0QjJ4RKzaRTqqBBIqOU
	3wxq9QJ6G8WVREZFQXYWmN+sgqW7qf6rv885SjQoDsDr95Wj/ITAgHJkwoHPgDvyqOsNHFdqe2Z
	zT1MkNKtStJUAlXqg4qXiXlUlgmsXnSHEAS54pQB9OQTlRFWE6EYqwgQrEGE6+VH7fhcEulzjNL
	ES6Atf3oJgT0veaH/b2Cf/yQRhZRnkw/kchwaLDk9yuavwSCYILE8hZmcudUag4Q1k9ZnSk5fXj
	o7kDcrofmpRXnb1j8DLzx151TkMb3XCTFThs7B5H3QrlrcBokKRcBSjwdomwIHtJ1RZlt9jMtSD
	mwjAuol4GyLi9ExSkM2V0sd4S1P1/JrWyuZastbeXxhG7f7Z71iGDYIYffjFnS+VIbvhNr60cXv
	VN6B5winErYmEupnuhJqIRMwYVEBZtoC7iXxUm0/O1YVSWhCZustH5y1WRER2JdX6U6uYyj4FXQ
	A2c5jrkZCORCEGIyVDBdSJYpETbpPKjU0a7gG/VjpYG+IOx6x37DHffoEAKDQ0PeHsteK0
X-Received: by 2002:a05:622a:8b17:b0:560:30c3:ceaa with SMTP id d75a77b69052e-5603d9fb6a0mr42967891cf.0.1797433751638;
        Wed, 16 Dec 2026 07:09:11 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b0e35sm21439011cf.17.2026.12.16.07.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:09:11 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Dennis Lamm <dennis.lamm@pm.me>
Subject: [PATCH 3/3] python/semanage: allow login mappings to users added in the same import
Date: Wed, 16 Dec 2026 10:08:52 -0500
Message-ID: <20261216150852.895593-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216150852.895593-1-stephen.smalley.work@gmail.com>
References: <20261216150852.895593-1-stephen.smalley.work@gmail.com>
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

semanage import runs its commands in one transaction. If it adds an SELinux
user and a login mapping to that user, it fails in either order:

  # printf '%s\n' 'user -a -R user_r probe_u' 'login -a -s probe_u probe' \
      | semanage import -N
  libsemanage.dbase_llist_query: could not query record value
  OSError: [Errno 0] Error

loginRecords looks up the old and the new SELinux user of a mapping with
seluserRecords.get(), which only searches the policy, where a user added
in the same transaction is not found.

The lookups were added to get the roles for the audit record. libsemanage
writes that record since 56d9d20a647a ("Pull auditing into libsemanage."),
so the roles are no longer used. What is left is the default range of a
new mapping, which libsemanage also sets when the caller gives none.
Remove the lookups from adding and modifying a mapping. A mapping to a
user that does not exist is still refused, by libsemanage, when the
transaction is committed or, without a range, when it is added.

Deleting a mapping has the same unused lookups, and needlessly fails if
one of the users is not in the policy. Remove them too.

This also fixes importing the output of semanage export, which lists
login mappings before users. A mapping without a range still has to come
after its user on an MLS policy, but export writes the range.

This needs the two preceding libsemanage changes.

Fixes: a0e538c208e5 ("policycoreutils: semanage: proper auditting of user changes for LSPP")
Reported-by: Dennis Lamm <dennis.lamm@pm.me>
Link: https://lore.kernel.org/selinux/VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me/
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile             |   1 +
 python/semanage/seobject.py          |  29 +---
 python/semanage/test-login-import.py | 202 +++++++++++++++++++++++++++
 3 files changed, 207 insertions(+), 25 deletions(-)
 create mode 100755 python/semanage/test-login-import.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index 0474390ba181..c12789d2a9c7 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -33,6 +33,7 @@ install: all
 
 test:
 	@$(PYTHON) test-permissive-store.py
+	@$(PYTHON) test-login-import.py
 	@$(PYTHON) test-semanage.py -a
 clean:
 	rm -rf __pycache__
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index 7e703cf8b234..b7d2d7a5dfad 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -545,15 +545,9 @@ class loginRecords(semanageRecords):
         if sename == "":
             sename = "user_u"
 
-        userrec = seluserRecords(self.args)
-        range, (rc, oldserole) = userrec.get(self.oldsename)
-        range, (rc, serole) = userrec.get(sename)
-
-        if is_mls_enabled == 1:
-            if serange != "":
-                serange = untranslate(serange)
-            else:
-                serange = range
+        # Without a range, libsemanage uses the range of the SELinux user
+        if is_mls_enabled == 1 and serange != "":
+            serange = untranslate(serange)
 
         (rc, k) = semanage_seuser_key_create(self.sh, name)
         if rc < 0:
@@ -625,19 +619,6 @@ class loginRecords(semanageRecords):
         if sename == "" and serange == "":
             raise ValueError(_("Requires seuser or serange"))
 
-        userrec = seluserRecords(self.args)
-        range, (rc, oldserole) = userrec.get(self.oldsename)
-
-        if sename != "":
-            range, (rc, serole) = userrec.get(sename)
-        else:
-            serole = oldserole
-
-        if serange != "":
-            self.serange = serange
-        else:
-            self.serange = range
-
         (rc, k) = semanage_seuser_key_create(self.sh, name)
         if rc < 0:
             raise ValueError(_("Could not create a key for %s") % name)
@@ -662,6 +643,7 @@ class loginRecords(semanageRecords):
             self.sename = sename
         else:
             self.sename = self.oldsename
+        self.serange = semanage_seuser_get_mlsrange(u)
 
         rc = semanage_seuser_modify_local(self.sh, k, u)
         if rc < 0:
@@ -680,8 +662,6 @@ class loginRecords(semanageRecords):
 
     def __delete(self, name):
         rec, self.oldsename, self.oldserange = selinux.getseuserbyname(name)
-        userrec = seluserRecords(self.args)
-        range, (rc, oldserole) = userrec.get(self.oldsename)
 
         (rc, k) = semanage_seuser_key_create(self.sh, name)
         if rc < 0:
@@ -706,7 +686,6 @@ class loginRecords(semanageRecords):
         semanage_seuser_key_free(k)
 
         rec, self.sename, self.serange = selinux.getseuserbyname("__default__")
-        range, (rc, serole) = userrec.get(self.sename)
 
     def delete(self, name):
         try:
diff --git a/python/semanage/test-login-import.py b/python/semanage/test-login-import.py
new file mode 100755
index 000000000000..bedd9b4dea97
--- /dev/null
+++ b/python/semanage/test-login-import.py
@@ -0,0 +1,202 @@
+#!/usr/bin/python3
+#
+# Add SELinux users and login mappings to them in one transaction, as
+# semanage import does, against a private, throw-away policy store. This
+# needs neither root nor an SELinux enabled system, only the semanage
+# bindings and seobject importable.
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
+# the user and login record operations exercised here never use it. Provide
+# an empty placeholder when setools is not available, e.g. in CI, so that
+# the bindings themselves are still exercised.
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
+BASE_CIL = b"""
+(typeattribute cil_gen_require)
+(roleattribute cil_gen_require)
+(handleunknown allow)
+(mls true)
+(sid security)
+(sidorder (security))
+(sensitivity s0)
+(sensitivityorder (s0))
+(category c0)
+(categoryorder (c0))
+(sensitivitycategory s0 (c0))
+(user system_u)
+(userrole system_u object_r)
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s0)))
+(userrole system_u user_r)
+(role object_r)
+(role user_r)
+(roletype user_r test_t)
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
+class LoginImportTests(unittest.TestCase):
+
+    # libsemanage computes its paths once per process, so all tests share a
+    # store and use different names.
+    @classmethod
+    def setUpClass(cls):
+        cls.root = tempfile.mkdtemp(prefix="semanage-login-test-")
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
+        semanage.semanage_set_root(cls.root)
+
+    @classmethod
+    def tearDownClass(cls):
+        semanage.semanage_set_root("/")
+        shutil.rmtree(cls.root)
+
+    def connect(self):
+        sh = semanage.semanage_handle_create()
+        self.assertIsNotNone(sh)
+        self.addCleanup(semanage.semanage_handle_destroy, sh)
+        semanage.semanage_set_create_store(sh, 1)
+        semanage.semanage_set_reload(sh, 0)
+        semanage.semanage_set_check_contexts(sh, 0)
+        semanage.semanage_set_store_root(sh, "")
+        semanage.semanage_select_store(sh, STORE, semanage.SEMANAGE_CON_DIRECT)
+        self.assertGreaterEqual(semanage.semanage_connect(sh), 0)
+        self.addCleanup(semanage.semanage_disconnect, sh)
+        return sh
+
+    def setUp(self):
+        self.sh = self.connect()
+
+        # Build the policy of the new store
+        self.assertGreaterEqual(semanage.semanage_begin_transaction(self.sh), 0)
+        semanage.semanage_set_rebuild(self.sh, 1)
+        self.assertGreaterEqual(semanage.semanage_commit(self.sh), 0)
+
+        # Do not depend on the login mappings and accounts of this system
+        for patch in (
+                mock.patch.object(seobject, "is_mls_enabled", 1, create=True),
+                mock.patch.object(seobject.selinux, "getseuserbyname",
+                                  return_value=[0, "system_u", "s0"]),
+                mock.patch.object(seobject.pwd, "getpwnam"),
+                mock.patch.object(seobject, "untranslate", lambda level: level)):
+            patch.start()
+            self.addCleanup(patch.stop)
+
+        self.trans = self.records(seobject.semanageRecords)
+        self.users = self.records(seobject.seluserRecords)
+        self.logins = self.records(seobject.loginRecords)
+        self.trans.start()
+        self.addCleanup(setattr, seobject.semanageRecords, "transaction", False)
+
+    def records(self, cls):
+        # Bypass semanageRecords.__init__(), which consults the policy
+        # configuration of the running system.
+        records = object.__new__(cls)
+        records.sh = self.sh
+        records.args = None
+        records.noreload = True
+        records.mylog = seobject.nulllogger()
+        return records
+
+    def add_user(self, name, serange="s0"):
+        self.users.add(name, ["user_r"], "s0", serange, "user")
+
+    def check(self, name, sename, serange):
+        self.trans.finish()
+        self.assertEqual(self.logins.get_all()[name][:2], (sename, serange))
+
+    def test_user_first(self):
+        self.add_user("first_u")
+        self.logins.add("first", "first_u", "s0")
+        self.check("first", "first_u", "s0")
+
+    def test_login_first(self):
+        # The order in the output of semanage export
+        self.logins.add("second", "second_u", "s0")
+        self.add_user("second_u")
+        self.check("second", "second_u", "s0")
+
+    def test_default_range(self):
+        self.add_user("third_u", "s0-s0:c0")
+        self.logins.add("third", "third_u", "")
+        self.check("third", "third_u", "s0-s0:c0")
+
+    def test_modify(self):
+        self.logins.add("fourth", "system_u", "s0")
+        self.trans.finish()
+        self.trans.start()
+        self.add_user("fourth_u")
+        self.logins.modify("fourth", "fourth_u")
+        self.assertEqual(self.logins.serange, "s0")
+        self.check("fourth", "fourth_u", "s0")
+
+    def test_delete(self):
+        self.logins.add("seventh", "system_u", "s0")
+        self.trans.finish()
+        self.trans.start()
+        # As returned when no mapping matches, not even __default__
+        seobject.selinux.getseuserbyname.return_value = [0, "seventh", None]
+        self.logins.delete("seventh")
+        self.trans.finish()
+        self.assertNotIn("seventh", self.logins.get_all())
+
+    def test_missing_user(self):
+        self.logins.add("fifth", "missing_u", "s0")
+        with self.assertRaises((OSError, ValueError)):
+            self.trans.finish()
+        # Read the store again, not what the failed commit left in memory
+        self.logins.sh = self.connect()
+        self.assertNotIn("fifth", self.logins.get_all())
+
+    def test_missing_user_default_range(self):
+        with self.assertRaises((OSError, ValueError)):
+            self.logins.add("sixth", "missing_u", "")
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

