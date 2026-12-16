Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435114;
	b=U9F7zV2LhxofIm2ReWbitC7vbYF9VxS98N+AAmS17HoU6g79hUGgk8QHDUZGkrpbLiKU
	 VFb7Hp2ZLGhZDAaVJmPrJJNy8XSm7BxZbbN3X6tCQmMlZXZCjJWB2lpRk3RvtRvybdP0/
	 o/NZ0gXXiT4ED3ntcrj3O74+nHmZAb/XUZ74EjOw1JFHQbx+Hb6qrsSqE8p5fedTqWPN7
	 zlhsMfqF62n8aU1E4wJB1Tuckmz68pSJr8FRC5o4zvOAgNb9ZgpkePJs/r87dtatZojSF
	 KT3EBkLb7edyjroBF0QLVnCFt2OCuBcB6h0zuKiCLnk4+50OT1Dt+FXn8Pv/SXdc2BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kuFPMtBAda+/VX9pTbnJxnwOma/7NlM9L00yocIiE2c=;
	b=z81juVOslLFkDH4/caRQlTG+tz12GBNkGcROBPAqdbZ+t33Hca+GxoJFlvfuRmmrlP7s
	 mIzl1Fu/2JyBq5FayFu8GXE3Nr8Xa6Tx/CvugFUlU/10BeBrg1/N8moJdqrNjTvGBgqBI
	 PA57LIfT9YwXvLm7yb9m/Vh84uWzSC/feAMx/xSOjc0qF5mHKgQHUdbQ/CiurR8Z5FZmZ
	 +U9ApeuvWzisI8KOnbk1YO8nHE6040leJOwNb4bS/a87Ls0J3GiAxCUo9Mn4umCePhszb
	 IMDaTAIF67NCkyoENRjdnrYNnYzOI2vEbJHe4+vhnJvf466iy8Hd1j/ot19h6RziK1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxJocxsB;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B132A606A322
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 15:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B132A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxJocxsB
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f1a19aef48so1158323e0c.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 07:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435113; x=1798039913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kuFPMtBAda+/VX9pTbnJxnwOma/7NlM9L00yocIiE2c=;
        b=CxJocxsBYkTxWesvuKJwojF+0n/EcFniXT4hvbPDg7ejvu7CH4V0im0K6fhXx/PQ7+
         w0x7Zv0Cvt7SBvFv7HwtDzi2jQLExo6gMWrBbDGZN4TVItO8NN7cCugjabpQpOP6+wiU
         6VI8USqly3t7jRMwBYZXUWIepJXT2Y/sLrzqf8uFk72uXW1GMx9BwT7Nqiz7zUIBs2z7
         EAPonk8wVV6OnNTIIoHw/swBO8Nttdu4OQKjLp/0RoXFpi/Izfsfnd6YGK54IGx7a6Ev
         u5rGPjsQ26TvsjZSIPoVwo6hzmp9GTb1mLFsZlKfRIxyfeSYsKUxvQ2eQ6rTCCQAxLac
         p0MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435113; x=1798039913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kuFPMtBAda+/VX9pTbnJxnwOma/7NlM9L00yocIiE2c=;
        b=XqaXWWwMKQYv9tB4FNohMrgYNHSW2mhV1ARKOSSRgt9VOaWahmBIDBQbIH59Rx5jpw
         MA8MwvexhwfklapuVF4Ldfp9Wya0XdklDz4N0A8O2FkJHWo9Lp4bhwCUhSC/ZUhyGm3o
         cKPOUs2GAF6iePRoiyHbdyUwaBBhDKEDJqKrwg/zgv53I5EItwnrQekCm3hs0M6DZVgn
         qYvKRTWgBiQThGhqhPmVgLA1VGW494VfN5q+jBxCytjzwP2Djq69Ymw1qdKcwaV/zh3P
         hFIazWsFXVjwKFISMBIn/3dTeCLZNd+v7kL89QCKG8eOJdjhLnOUfx8qQWDgok63x1es
         Lz+A==
X-Gm-Message-State: AB4q+uFacAtbLLDOVnlstOTdzXQnad/CedQYbyh8jt06+MmThujqYbcy
	T6fs0antlrPm3T30zZ2g6DFQo6EmH8konU1ZMTlB9JKPb/8RYMnI7hSwazVvM05S
X-Gm-Gg: AZFdTZfjkcQ3V8L0etXyqayTesXy0bKoeir4RZjCfMCkwA1RAFHSOxZ7cxNg/qLDZ61
	u9XwN9WxJ2oOQHap3PEc2BQWcd5VFrOfv97+IkgTCtp8HtPVNXapC8gNnPtTG3XDe2w05PEW2oF
	INeC15YIPPIJG76I4OkrT31k76Jimep3ZTX6D0ZPZlvgrfHxDOJ5cCIYWZu7HOnJL3y/LjtwE/P
	T8rBzwE7NujIEycn8o4FLfpSmUeDg4/0jHzIPxqnL/BvbXxYlXOjnbC0DlngmVGjr3vX99UWwHS
	4W6iHfmvdth3d2XBc3bD68Le2fX7khpKftJaeX+qBeiMUbx/vNk5uCRDZGYFy8SsPcUlJ6NmdEJ
	meUGKZK+KvenEnW64+jNaq6U0IEoIRsoiGTU+JhU0TArcArquMuHrtumL5R29Vc+Mq7ytYSKEBG
	UaaU7SKKKY9Ffj2Y6O0W9F6tSjo/xUFKDMGhGnWKERiLZ/YrYYy5pp3u+ZH/Yxb4V8g+3hJUqRe
	+erZ6GImGFYqhk7KUYkIQppCn4TcPV1yUHmKXfH+BmqIlNwtOY4JVIe4qCV0Cdl3jZTIw3eiC4H
	NijlXL1CNu0sSPGi2Wlfiz0AEOBcLCd3NoQXuS6LOVPnOoo4eCrMeC2x/rBoYyRIGmNOSys/YUm
	nq8EnYfEGd5vICefCbeiyBqixVpg6V57zb6rMG5dHKUg5o7Fs51NeV3lhWy4A6oOQyo4E1g+B7s
	ncJMSBH+jlKwFsD4Pguz1A6suFpyDf18m3DgGl8aASdkzcKZIzuXC5nTW/MTftDtWNtX2I
X-Received: by 2002:a05:6122:489c:b0:5ea:e223:5437 with SMTP id 71dfb90a1353d-5f1adcc0328mr1184290e0c.12.1797435112441;
        Wed, 16 Dec 2026 07:31:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm20859286d6.5.2026.12.16.07.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:31:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Dennis Lamm <dennis.lamm@pm.me>
Subject: [PATCH v2 4/4] python/semanage: allow login mappings to users added in the same import
Date: Wed, 16 Dec 2026 10:31:21 -0500
Message-ID: <20261216153121.905664-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216153121.905664-1-stephen.smalley.work@gmail.com>
References: <20261216153121.905664-1-stephen.smalley.work@gmail.com>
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

