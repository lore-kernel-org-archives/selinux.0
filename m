Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522231;
	b=zqrIzu6AxPRAez4u9qaCEQaUhCM5ySSn8DaAWNoLCOwTu4neawUQI9AyW3scUMEsMS5t
	 eniUSigKQ5z7Wpv+WImJNsj+gFDZHa8iEh23oVbvfE+E0CHD5kxUM3F1YJg70mhe2nYeR
	 590HpDv+/u+RZD9SY57dLSqOfLJF6FGgVUb0l/Jv7wSfKqoDKKLkv3GuNvtAEqnXEfR06
	 wIIr/0D2E/c5jc9LGxcQVsJQ1VMEDGWIxOZa98Dt351G22iL5Dy/K0Qhls6aP//d59Af9
	 D4R/8W+vj4CT/IXRI9kXPmO0PbazRUQVUV/+xXGCx02EcYPYwRgJgFKKumGEk17+E3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IAEJ6hPYKWYujE0s/49pWvs2nxfYdqfdbPVHCDCmpKE=;
	b=GwGhTjlrTVYCzJB/XWcNgLcnsz8zCuhiMJenTYoeehuUNPETwEqjXAqGhKLBDPXUhkvf
	 1xvH48gizkxQ+wsBFmebVRSxQqV3NlsWot0jGbaGtDiHPgYJM769P0ElTL8b9M19oLiqg
	 VTfMUjihC3ngYpCFTAGVESr1jCKtdPEUtJgFWivyH35t+SgCTIhfVNDnmUwOOjeIvIqjx
	 aqnCJ2QE9wSeViXrheohtCA9biQGwZNOUTn/sfBp3DxQdjk9RcPYddGDmAXdTJOMkCGrs
	 nh2lhv+xgZ2BFjYF0Q2UZPSRrWG3wC9URKXJ15Cuu8oe0+3XzYBA32W/Dhff1H8R6sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzLVaxUC;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679DD606A32D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 15:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzLVaxUC
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55e717f7c9fso10397591cf.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 07:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522230; x=1798127030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAEJ6hPYKWYujE0s/49pWvs2nxfYdqfdbPVHCDCmpKE=;
        b=fzLVaxUClqp2w6yvl3sQewXNKLQH9aGkk25LzoPpuZPPygSNFank7cD/H3GLSKaooP
         /Gw0lIB6gkscc2eX0JJG8VfRJzJDzH+ddxuN2veAmuIcucQjgy30XjbPprWiRrt1jL6F
         dbS6KSeedusT23cyM12GOA+Fd5h8w+d9LEdxCDM49tIbRtruZ+oReKf6cqgibF9tJImf
         KFRA0GbfBDMWhzVProFi38sk9NFahFsLZsyTvgO7Mv4AtebzB11Q1krPiYvqS5xO9+tL
         fj8Ibtsa34EEkZy3/JR94rW58yweyYjF3v94OTJULvRH0JeiM7Y4EIk+y8mSzMUyqTdo
         dDog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522230; x=1798127030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAEJ6hPYKWYujE0s/49pWvs2nxfYdqfdbPVHCDCmpKE=;
        b=qBmsZnt14N2NEA8ZYTHQ396XiLn668UBP709BqwNcEXku6pVBIQajS8d32/YAHs11t
         pj+4WsnDe93lE9BJJOlYLkymCokYURkt+efL7Qw/yYVo60WJDW9Gpni7RzeIGDcPChP8
         5FoySAlhk4ZBPwtRfWMwHt1qVPOYFwXqyGXbD4cvdX8Dps11C3PX6EiwMUJB31ikPMUP
         Gw/JyHXoV3xxeF+vQW7BfvocZEI2YJRhZj7VVMgzvO29qJfLZODJwu52dUmkzX4VwfWZ
         f4OFHMeMFuLCTv1Qj5Nh7E09qbgSrjAwmcIuEsFJjX4AtnSz+UUNsNzRA2L6QEdTJAui
         8awA==
X-Gm-Message-State: AB4q+uFmolHf/Q5hUesmhi1RyvgAgH6HCccKE4yADE6DadOSRA/PNeaB
	Gi5Fz+Xt4CJWtSc33q01vTSQ+gIjcvvRg9tPpLgbkHXKYRjBN8k/Ao8MoWMgdH0c
X-Gm-Gg: AZFdTZfZKPp6CiewUQQpjfY+uQSuQJAq21aXTQWXEdIG5wnzUeSlmLjF90VtROlfVJs
	71uYPM/WG5FlZq2rSve+VtqGC04SQBPBA1mwuYjkEUO9YG1eT3713v1JYihCVV5N+UDljdRxA9g
	JwjcWvTYfoBmsSAx/K1OTlwB5QYxxKxb2z9jrchxVYozjw8SXbGbWyqvzs0EMrvzfFC33K1YInl
	wkDXOMVXsyGCwwuyc2EITlJU/jy5YsvICA6jBF9l2RB9JHVJO5/aRohcdy0yGirsZGwSGiHlX+k
	HmBcNRfgLVuosQvAptO1KP8rFSwAkmxAZ7xqJEofZJpKRH+xmofUIPd88JDilHObF5mN5NHD6UM
	y0fuVv4kWbdxsYwO0sQcP0cGo/d9t8E7lYfCyKOmhgYrozw/8lxy7HocV9n6YJ2zcfgAXV0Fkwi
	dN04xwsNUOPCuFZ1NgY+zHaJdsUddG/9TQsmuc++dIeW3MzpqID/Yg3Xvy5cXbWFTnq+rh6HHpn
	grO9Hj4AUx5LvrMsgeLznpjq+/Hw0mW3JB3tWXIFCi2Ebk/B/A0pL+4vtAKQvPs+pQbUZ1+ikWr
	5Glj0gwzi78OqNsQ/0A19z2zPb/4cDWTV7OQ6sGkWG5Dval1WtddnUwilh1A41Fs1rPVc8sN2to
	Y9HoFpGLbbeEoXmEts2vyfaivDuCJghMLVef9oMu2Mlr3Y38kE8i4Avb3zRbd008MwI1jQpfTO2
	aIDHO229QLMl/GhhjyZnxOU1MrlM1120O/OYRVXYyfTmJzjoh86srUt7gNLaInJJsLxaLHvymo9
	FmGyyNU3qUb3hcTdw==
X-Received: by 2002:a05:622a:a74e:b0:55e:b05f:2e13 with SMTP id d75a77b69052e-56050b19185mr28467511cf.73.1797522230294;
        Thu, 17 Dec 2026 07:43:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd83f4sm47877451cf.1.2026.12.17.07.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:43:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Dennis Lamm <dennis.lamm@pm.me>
Subject: [PATCH v3 5/5] python/semanage: allow login mappings to users added in the same import
Date: Thu, 17 Dec 2026 10:43:14 -0500
Message-ID: <20261217154314.1621921-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154314.1621921-1-stephen.smalley.work@gmail.com>
References: <20261217154314.1621921-1-stephen.smalley.work@gmail.com>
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

