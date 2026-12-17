Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531719;
	b=mnMdPANAushMK+auf9zXgMg9rj054Z2eNmrAlPSy6O0I/4+I7/C5YX90ErW5Myp5fA/h
	 jSv8aKCBHDWQBNBh6f/JM8vmOnT4cJIFJtEwW+eBibMyPoMG4e3+fZghWH39OBeZdeXeD
	 1EkX24HZ7QVGuZJED8DKAPYepoEn8nrG8D3a0HBmMEPA5Hs6zNNiEAv5GraoMoGiyT3CV
	 nDBjgkpnSL9jljh41PT75lHdrda5PC3XByx9ogQ0gCkfdNjTzo0CAS7NGlSU0rI7hQYHs
	 wysu1EtJzQHpClafFg3B/hQvYw5NDF2HPlFauHewtIIpe6zZBcT+Pq5s4xg6ga8r52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IAEJ6hPYKWYujE0s/49pWvs2nxfYdqfdbPVHCDCmpKE=;
	b=iC3sqy8i60j+88HufPRxFKUntbkoPkxUAwTDEYCf2Sbkfj6tfPfE9z1C61MJrqNpva+r
	 vNjDwgR+fXHxylUrSilzQDjIZniEMwy+2a7ongQ/SUAF5nGG5zcOERY6b2jdprDTlH2E6
	 WnsP9Jq6Q2Y9Lp/wymBQQuUEpzoaVWovJ75Ee0R9alsAF8OB1cPgVk8Xffpe4RDOgGXRh
	 /XSSxL+/uCX4s/e8rwa0kY6PHr3T8xCGUYKT59/QQ9E+BdLRda/QiA5rzBmDdDFX26x6F
	 rD83cnQyUsV8uhWXscrwNYbPOtLkT0hjekMcjrtZjXQI2yT++MzVnfkow9ODhW2B0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZW/DXlwz";
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41114606A68B
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41114606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZW/DXlwz
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213922de73so12383336d6.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531718; x=1798136518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAEJ6hPYKWYujE0s/49pWvs2nxfYdqfdbPVHCDCmpKE=;
        b=ZW/DXlwzrfGW0iimPgL5BIrKnaQw0QZiIxJYa09+Pg8nZAtgEf1W2ze8UpTbYLoykn
         REBd5+Tj5DMYV6tYZtl7iT0F/U21s1f4ag+NdZyn57iBfaEzSoXyyhsPFT9Bn4hvkwFf
         XaAV9sgq96h8E4SlHqaUDjGLpG8M7CcTsORlVKCfROpJ3Nz6IGtQ/5s7TnxSWLY1xZt2
         iPkX2/IlaBsRPOZtYfkf9+VxLPq5DbqVd+c9MjnyyPHgEIWFHmHi9jb7iozwcIwo0shq
         gmhgScuKyYD/hjyiwWVXLYNJEa8+5Qn/wbbyaVVlwroyoOP2oeg32PCjXd8zK5RvsocE
         Rv4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531718; x=1798136518;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAEJ6hPYKWYujE0s/49pWvs2nxfYdqfdbPVHCDCmpKE=;
        b=RTsKODav0L+GfrAet+xWSIPkSuco2qPSOeFBXEzKVmZOs2Uc1+gyAxUS+Zp93cW+xI
         fxtIHsunHNJSAASxEMaqE4+77T1+mUvS9WV+S5d7guQWLSn1hFUC8nVww/96cQVlOXPS
         VNmJtuywHL6X07Sx8fl6Rjse5O+3KxPlTGhmoFcd7Has++Ie2Bl3l+5yxJxWGpUbXjI+
         4irdAFTn1/2PIIoOJBl6OWu0Ni4URq7iKT1aJDZF1Dgv0tynABKB8fPQCnML3clRwz5f
         Hr/Rr03Whho9ce2B0tUc8pQBv9lJz+rK2m5weR5/ignFfyDuQlRumThTUDcY9s71T7ji
         AiBA==
X-Gm-Message-State: AB4q+uF8c3cCPoI9CeMobiCE39rHYLiTp67CyMsEYbf7AMwuk56sF+lO
	d7+ZoMIuUGyLyXAyXKKRBfe2b6Ixhrg/ENZjsu0s64ZBCwlKApF28CEc5NlTGj5W
X-Gm-Gg: AZFdTZcnDFsqY+0RY7Ko7S2f99fJxGlW9e1np3xQoBX//cSjYFkvaNQOu4IN7DWGstf
	oYZ1qZ3e8rysXFTj4KXdaluL90iUYJfkiLhBbo6Tqs05iJ49696/0ND2v1dOitZlJV9kwdpOs9X
	2LBw0LwyTAgmn2netXK3Qpf5hJNeQeDQ3i/kd4HFHU88+QilnJM7Ew92St1+TA3Z6w9vtD/baOs
	mRlXVEac5Tdn1MDueSzNcWi/63TTZZnAC2vXocevMh8aVw5L6FThW1qtC52DpDbk8Htji+ALYyg
	GJgIXOVDMQxDmzF7J8xrGckx1g3dk+qiSLIs/YYAyLllrN0x5NNpP/VXqNE7oKexgUlTgTltUYs
	qsXIF40LcBQ8nQ0hL4nInS8hdLuUe1hZJI5SMRRB9ID2ABPCD1isUNeuVy1/FxYYPKxgUEwvIvM
	ODefXtz76bhUNwHT++oX/ZJno/m41QKvxfNKs6M8X30GpVfkU8Am54UzoYCmIxt0sTdLhaFBTZb
	ea0VmyS7EvIZJdeOrdy2tNb7Hst7KIXxUS87XAu69LYycwGSxuSNDyOZVBPAozfGAfPTrfz/jyZ
	DV0xvjgClGl9hKReGOqkUQi8i9rmF222CaR3Y5aZcmTDYQOw0p8vzL5j/AsEy8As6WT+UtXMP6o
	2eDFKvo6jSVPXgeai3TRYyp9M1u6R4J+VStWdi8fx8YpVk/rwu3UqsZTeGW/ejPtypFfCCWWRxW
	bHufVXyScACVGmVqwwsf6MirP2NMctANeFMSZfgAryAfaJ7o18GGCYPXoeUPXlax+bmXmy
X-Received: by 2002:a05:6214:20e1:b0:924:2203:e196 with SMTP id 6a1803df08f44-924533aa4d3mr55164916d6.28.1797531718212;
        Thu, 17 Dec 2026 10:21:58 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d172asm50219766d6.7.2026.12.17.10.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:57 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Dennis Lamm <dennis.lamm@pm.me>
Subject: [PATCH v4 6/6] python/semanage: allow login mappings to users added in the same import
Date: Thu, 17 Dec 2026 13:21:36 -0500
Message-ID: <20261217182136.1937105-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
References: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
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

All three also look up the mapping in the live seusers file, again only for
the old audit record. With REQUIRESEUSERS=1 in /etc/selinux/config and
neither a matching mapping nor one for __default__, getseuserbyname() fails,
so a valid mapping cannot be added. Remove these lookups and the attributes
that held the results.

This also fixes importing the output of semanage export, which lists
login mappings before users. A mapping without a range still has to come
after its user on an MLS policy, but export writes the range.

This needs the preceding libsemanage changes.

Fixes: a0e538c208e5 ("policycoreutils: semanage: proper auditting of user changes for LSPP")
Reported-by: Dennis Lamm <dennis.lamm@pm.me>
Link: https://lore.kernel.org/selinux/VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me/
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile             |   1 +
 python/semanage/seobject.py          |  46 +-----
 python/semanage/test-login-import.py | 200 +++++++++++++++++++++++++++
 3 files changed, 204 insertions(+), 43 deletions(-)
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
index 7e703cf8b234..e56ac390d6a5 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -533,27 +533,13 @@ class permissiveRecords(semanageRecords):
 
 class loginRecords(semanageRecords):
 
-    def __init__(self, args = None):
-        semanageRecords.__init__(self, args)
-        self.oldsename = None
-        self.oldserange = None
-        self.sename = None
-        self.serange = None
-
     def __add(self, name, sename, serange):
-        rec, self.oldsename, self.oldserange = selinux.getseuserbyname(name)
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
@@ -621,23 +607,9 @@ class loginRecords(semanageRecords):
         return exists
 
     def __modify(self, name, sename="", serange=""):
-        rec, self.oldsename, self.oldserange = selinux.getseuserbyname(name)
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
@@ -652,16 +624,11 @@ class loginRecords(semanageRecords):
         if rc < 0:
             raise ValueError(_("Could not query seuser for %s") % name)
 
-        self.oldserange = semanage_seuser_get_mlsrange(u)
-        self.oldsename = semanage_seuser_get_sename(u)
         if (is_mls_enabled == 1) and (serange != ""):
             semanage_seuser_set_mlsrange(self.sh, u, untranslate(serange))
 
         if sename != "":
             semanage_seuser_set_sename(self.sh, u, sename)
-            self.sename = sename
-        else:
-            self.sename = self.oldsename
 
         rc = semanage_seuser_modify_local(self.sh, k, u)
         if rc < 0:
@@ -679,10 +646,6 @@ class loginRecords(semanageRecords):
             raise error
 
     def __delete(self, name):
-        rec, self.oldsename, self.oldserange = selinux.getseuserbyname(name)
-        userrec = seluserRecords(self.args)
-        range, (rc, oldserole) = userrec.get(self.oldsename)
-
         (rc, k) = semanage_seuser_key_create(self.sh, name)
         if rc < 0:
             raise ValueError(_("Could not create a key for %s") % name)
@@ -705,9 +668,6 @@ class loginRecords(semanageRecords):
 
         semanage_seuser_key_free(k)
 
-        rec, self.sename, self.serange = selinux.getseuserbyname("__default__")
-        range, (rc, serole) = userrec.get(self.sename)
-
     def delete(self, name):
         try:
             self.begin()
diff --git a/python/semanage/test-login-import.py b/python/semanage/test-login-import.py
new file mode 100755
index 000000000000..0f5e126da37a
--- /dev/null
+++ b/python/semanage/test-login-import.py
@@ -0,0 +1,200 @@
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
+        # Do not depend on the accounts of this system, nor on its login
+        # mappings: with REQUIRESEUSERS=1 and no match, the lookup fails.
+        for patch in (
+                mock.patch.object(seobject, "is_mls_enabled", 1, create=True),
+                mock.patch.object(seobject.selinux, "getseuserbyname",
+                                  side_effect=OSError),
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
+        self.check("fourth", "fourth_u", "s0")
+
+    def test_delete(self):
+        self.logins.add("seventh", "system_u", "s0")
+        self.trans.finish()
+        self.trans.start()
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

