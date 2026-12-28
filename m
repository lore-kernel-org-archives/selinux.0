Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492072;
	b=KTXAYMqoB4KJERnYg1SBjy1g37keLtPVckwUOBerWBUeJBFAPqu/K5EOBUor98Um4g2Y
	 Kcymm5V27vjF3efXojk5ByIvV45xT63JKOnSzV/NPKtT2HVvR8om5sl0YXHBsrwQNw9NA
	 Rw+zOdmRZq5bcO9ZpAoFdAdeKTCkWTFXaAqCqBKk0n6l9Sizdfzb2fbbGcdFauDiHGYqg
	 dB6Q4Lgvf/CJpmzSdFgA8+W83lPy0kq4GSWvDDbHNrumdEeZhlgF1Qr/KxHkr7L3zcXlk
	 PoSWWRs0qFVREf0w4MDZnUzk+K4pQkDa3YjFrNT8Iv2dmMOYbBkB3j8+IZEf6Iw6ifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A+Kpw/8VKm5KWobmtUD0wheEW8g2vo+RbIqscYAqTbc=;
	b=hUirukmGLWirk1qDi2yMpnePDgR8zfxS4QqimEpoybCqdVeU+PeMSGwfI55Ns5yzri30
	 LPd/TJ9tm8iWU/CShh6HqlNpxYFt3BN+pS51kh5pynZGbLTTX4ovUlD7BPmk/u06we2KI
	 4jA2TYob4yCkZ6Cl2tVcdtodiE9ylgjWMEBB8DMqQWK33Rgg5F4VNMlfNYGmNPGGJs+AB
	 vFRF4zyKe44+xCegfxBZIt55TLvGGmhWJ9a6cUHFm/Jvl3n1OVXYmFudX88pUDEnnVcIL
	 p9uEficun+zbWbFmZyEIX1flZ7IZzndfCA+0cLVCYLHQaj65Bh5+9jqtUBBLxVqcQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uq5T7Mb2;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3944D606A693
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3944D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uq5T7Mb2
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c71ef500aso457353085a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492071; x=1799096871; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+Kpw/8VKm5KWobmtUD0wheEW8g2vo+RbIqscYAqTbc=;
        b=uq5T7Mb2y7kjDRFCnho6UNO2Ad83bpG89VmBeaNrOs5qllPJz5Uakys/IqKge8RYL0
         GoPVtBEZvmRa723dZv2X23WYyz5zguBPs/OFzcX8Z4wnrClhqeJvhUZwt9lD5kVPvxbt
         4ggoE+ta/tvmdQZP/Y+Q35ELyuramOCKvlfA0gKTKJ5UhDzUOsh5OWcKZLWRwt64uRYC
         w6JuAYQYt3ldwCSfZNR5adz8UiDyiy31oEuD0A62oKkBkLs+irVZoJs57Zn7xc3e9BNG
         MupYZa9RKUxkvZ/Zi3yxvpE/RwT2eq6b6CDYMxDIIJNbRLBzbDtdbpRJml73YtcrSmEh
         cUkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492071; x=1799096871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A+Kpw/8VKm5KWobmtUD0wheEW8g2vo+RbIqscYAqTbc=;
        b=Ms0pvXsvO7bylNQMG1MyYrXvXOBx1oLKaoDW9Omsq5bz9aW4t6RZ2HK2s46s2NRHd1
         I8z93dBFnpEr9dKVCarXdOORaIouAGu1DdXA3ZVLm4CTMWPO2JwSefxZ9gXYf2DZJtyC
         4xqnoBTNmPuT63eMszl/E2bh7WwSDErubPJovxa2jf/UkFcH80sU/MgAuI7L4csmUpjx
         kE9WvdrVPXmqvsNHZYPKNKqVS7xhbEM64vzgc6MEZTGjF6aaSZNleXWvlSeekyDaQW1V
         n2pp23/wA7zCerFWqW9kZBZBlTddck178L2Qmh1smRcWFomLXt5Z1utSFpbKsCIMTTny
         piSw==
X-Gm-Message-State: AB4q+uGd1HSfhdFjxNc0CKcVoHpaxrUWpFqhAzFZ5rEkXxVNODCs/IJ4
	03H9EHzZ8FqtZO9gnpQCZJlRyAoqZ+IuFdDCDDaP6cag9/fDEeVz8KSgUh9i8fNv
X-Gm-Gg: AZFdTZe5KG12KnctyWXqA/k95cNw0HCcpyrUDl5rAFZOMJF+6zzTJCskvM6+jUatHyf
	rrSWNgaISbqlx+HWOM0/JS5X3tsZfiCSMDNTqsMQUotGFtPWk7uBZtAe3MRRRukQNly254WvNOO
	dc9RzJelR2Ji0IxJHbUr1dTOSpziotJknp08ESdHHumfOr2aTki5kawqriwVMvdmeV+miMFpSDV
	hujKvlojDBSoeauXe1hXKohIE539+bvwnpvW0LcwaLP2q87Lkbn/XMVHCnGGdk+wqFGgjHyajmf
	a4oStr7C6gMl/8BPGhDYpoV8vJDlVFOXvD22mzk2qaHUR/0+HyAwKxjmigvBDKZc/+vJfzPRARu
	opdXHW7srR2Gnb7wJHzvcX5yjiItQt1BYsNZX6l95N67trApWklKAeUPKiu0WhQEldo9uEN/qsf
	SBTPf27/Lr6QP7IsvtcBehHx8YHoKLC8ZHqFZNkGFnN8GSF7V+g3vDEs9ktVtD1UZjuiUjcVHbf
	LI4VIsmiZDr2Y+9tZjLhO3QiD2/EWzTV0zhqcmc3XexCrt+xCcGXXLJVzSzE4oKme1HhXMvTPSQ
	IT3l7JRvD9DSTID7D/HHFsTBFGgcGqwkDHxxxG5WVbCvbw0NvEQiQNrc7TQaL0PhmLm8S8rAyx0
	Snu39PO/Fe0baN1MP+kORhEb746bMq03O2jiRh8GyJwAx2g+QjjEHte1ZjXm9XbkKeuVuzEBUSs
	MkNR+lciAhMJ6P5hS3/CWUAUUUIpgO9nfjM6JO8wU/627ZIhZRQGh5qzCtpud6WCiK/JeN
X-Received: by 2002:a05:620a:c41:b0:949:3066:5551 with SMTP id af79cd13be357-9562ec8de23mr3561085985a.79.1798492071194;
        Mon, 28 Dec 2026 13:07:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 070/423] python/semanage: reset the booleans that an import no longer customizes
Date: Mon, 28 Dec 2026 16:00:21 -0500
Message-ID: <20261228210648.3758819-70-stephen.smalley.work@gmail.com>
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

"semanage boolean -D" removes the local customizations of the booleans
and sets each of them, in the running kernel, to the value that it has
in the policy.  The same record in semanage import, which is the first
line of what semanage export writes, removes the customizations and
leaves the booleans as they are:

    # semanage boolean -m --on httpd_can_network_connect
    # echo "boolean -D" | semanage import
    # semanage boolean -l -C
    # semanage boolean -l | grep httpd_can_network_connect
    httpd_can_network_connect      (on   ,  off)  ...

The boolean is even switched on by the import when setsebool had
switched it off before.  It stays on until it is set again or the
system is rebooted.

deleteall() commits the removal and sets the values in a transaction of
its own, since the values that libsemanage returns are those of the
policy only once the removal is committed.  In an import begin() and
commit() do nothing, so that what was read and set were the customized
values, and the commit of the import wrote them to the kernel.

In an import, only note the booleans whose customizations are removed,
and set them at the beginning of the transaction that follows the one
with the deletions.  A boolean record among the lines of the import then
sets its own value in the same transaction.  So a boolean that the
import customizes again with the same value is not written at all, and
none is set to its default value in between.  A boolean that has gone
from the policy with a module that the import removed or disabled is
skipped.

Not changed: when a later line of the import fails, the deletions are
committed and the lines after them are not, and the booleans keep their
values as before.

Reference: ANT-2026-KK0WPWV8
Fixes: c4093826ade4 ("semanage: Reset active value when deleting boolean customizations")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile               |   1 +
 python/semanage/semanage               |   5 +
 python/semanage/seobject.py            |  50 ++++-
 python/semanage/test-boolean-import.py | 271 +++++++++++++++++++++++++
 4 files changed, 317 insertions(+), 10 deletions(-)
 create mode 100755 python/semanage/test-boolean-import.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index ed751700b731..37bf630d4d61 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -34,6 +34,7 @@ install: all
 test:
 	@$(PYTHON) test-permissive-store.py
 	@$(PYTHON) test-login-import.py
+	@$(PYTHON) test-boolean-import.py
 	@$(PYTHON) test-port-zero.py
 	@$(PYTHON) test-semanage.py -a
 clean:
diff --git a/python/semanage/semanage b/python/semanage/semanage
index 4c1b65dbb184..cc597dd33303 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -861,6 +861,11 @@ def handleImport(args):
         importHelper(deleteCommands)
         trans.finish()
         trans.start()
+        # The policy has the default values of the booleans only now
+        # that the removal of their customizations is committed. A
+        # boolean record among the commands overrides what is set here.
+        if seobject.booleanRecords.reset_pending:
+            seobject.booleanRecords(args).reset_deleted()
 
     importHelper(commands)
     trans.finish()
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index b8e6dc141f4b..6ad2771dcbfa 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -2756,6 +2756,10 @@ class fcontextRecords(semanageRecords):
 
 class booleanRecords(semanageRecords):
 
+    # The booleans whose local customizations a transaction of semanage
+    # import has removed, and whose active values are still to be reset
+    reset_pending = []
+
     def __init__(self, args = None):
         semanageRecords.__init__(self, args)
         self.dict = {}
@@ -2858,12 +2862,7 @@ class booleanRecords(semanageRecords):
         self.__delete(name)
         self.commit()
 
-        # New transaction to reset the boolean to its default value.
-        # Calling __reset_value in the same transaction as the removal of
-        # local customizations does nothing
-        self.begin()
-        self.__reset_value(name)
-        self.commit()
+        self.__reset_values([name])
 
     def deleteall(self):
         deleted = []
@@ -2880,12 +2879,34 @@ class booleanRecords(semanageRecords):
 
         self.commit()
 
-        # New transaction to reset all affected booleans to their default values.
-        # Calling __reset_value in the same transaction as the removal of
-        # local customizations does nothing
+        self.__reset_values(deleted)
+
+    # New transaction to reset the affected booleans to their default values.
+    # Calling __reset_value in the same transaction as the removal of
+    # local customizations sets the removed values again.
+    def __reset_values(self, names):
+        # In semanage import, begin() and commit() do nothing and the
+        # removal is not committed yet: reset_deleted() does it later.
+        if semanageRecords.transaction:
+            booleanRecords.reset_pending.extend(names)
+            return
+
+        self.begin()
+
+        for boolean in names:
+            self.__reset_value(boolean)
+
+        self.commit()
+
+    # For semanage import: reset the booleans whose local customizations
+    # were removed in a transaction that has been committed since.
+    def reset_deleted(self):
+        names = booleanRecords.reset_pending
+        booleanRecords.reset_pending = []
+
         self.begin()
 
-        for boolean in deleted:
+        for boolean in names:
             self.__reset_value(boolean)
 
         self.commit()
@@ -2901,6 +2922,15 @@ class booleanRecords(semanageRecords):
         if rc < 0:
             raise ValueError(_("Could not create a key for %s") % name)
 
+        # The transaction that removed the customization may have removed
+        # the boolean from the policy as well (semanage import)
+        (rc, exists) = semanage_bool_exists(self.sh, k)
+        if rc < 0:
+            raise ValueError(_("Could not check if boolean %s is defined") % name)
+        if not exists:
+            semanage_bool_key_free(k)
+            return
+
         (rc, b) = semanage_bool_query(self.sh, k)
         if rc < 0:
             raise ValueError(_("Could not query boolean %s") % name)
diff --git a/python/semanage/test-boolean-import.py b/python/semanage/test-boolean-import.py
new file mode 100755
index 000000000000..0e9fd6be32e8
--- /dev/null
+++ b/python/semanage/test-boolean-import.py
@@ -0,0 +1,271 @@
+#!/usr/bin/python3
+#
+# Remove the local customizations of booleans with the command and with
+# semanage import, against a private, throw-away policy store, with plain
+# files standing in for the booleans of selinuxfs. This needs neither root
+# nor an SELinux enabled system, only the selinux and semanage bindings and
+# seobject importable.
+
+import importlib.machinery
+import importlib.util
+import io
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+from unittest import mock
+
+import selinux
+import semanage
+
+# seobject imports sepolicy (which requires setools) at module level, but
+# the boolean record operations exercised here never use it. Provide an
+# empty placeholder when setools is not available, e.g. in CI, so that the
+# bindings themselves are still exercised.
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
+# The semanage command, for its handleImport()
+loader = importlib.machinery.SourceFileLoader(
+    "semanage_command",
+    os.path.join(os.path.dirname(os.path.abspath(__file__)), "semanage"))
+command = importlib.util.module_from_spec(
+    importlib.util.spec_from_loader(loader.name, loader))
+sys.dont_write_bytecode = True
+loader.exec_module(command)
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
+(boolean test_off false)
+(boolean test_other false)
+(boolean test_on true)
+"""
+
+MODULE_CIL = b"""
+(boolean test_module_bool false)
+"""
+
+STORE = "store"
+MODULE = "test_module"
+# The booleans of the policy and their values in it
+DEFAULTS = {"test_off": 0, "test_other": 0, "test_on": 1, "test_module_bool": 0}
+
+
+class BooleanImportTests(unittest.TestCase):
+
+    # libsemanage computes its paths once per process, so the tests share
+    # one root and each gets a new store.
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
+        cls.selinuxfs = os.path.join(cls.root, "selinuxfs")
+        selinux.set_selinuxmnt(cls.selinuxfs)
+        semanage.semanage_set_root(cls.root)
+
+    @classmethod
+    def tearDownClass(cls):
+        semanage.semanage_set_root("/")
+        selinux.fini_selinuxmnt()
+        shutil.rmtree(cls.root)
+
+    def setUp(self):
+        for name in (STORE, "final", "selinuxfs"):
+            self.addCleanup(shutil.rmtree, os.path.join(self.root, name), True)
+
+        for name, cil in (("base", BASE_CIL), (MODULE, MODULE_CIL)):
+            module = os.path.join(self.root, STORE, "active", "modules", "100", name)
+            os.makedirs(module)
+            with open(os.path.join(module, "cil"), "wb") as f:
+                f.write(cil)
+            with open(os.path.join(module, "lang_ext"), "w") as f:
+                f.write("cil")
+
+        # Plain files stand in for the booleans of selinuxfs: the kernel
+        # runs with the values of the policy.
+        os.makedirs(os.path.join(self.selinuxfs, "booleans"))
+        with open(os.path.join(self.selinuxfs, "commit_pending_bools"), "w") as f:
+            f.write("0")
+        for name, value in DEFAULTS.items():
+            with open(os.path.join(self.selinuxfs, "booleans", name), "w") as f:
+                f.write("%d %d" % (value, value))
+
+        self.sh = semanage.semanage_handle_create()
+        self.assertIsNotNone(self.sh)
+        self.addCleanup(semanage.semanage_handle_destroy, self.sh)
+        semanage.semanage_set_create_store(self.sh, 1)
+        semanage.semanage_set_reload(self.sh, 0)
+        semanage.semanage_set_check_contexts(self.sh, 0)
+        semanage.semanage_set_store_root(self.sh, "")
+        semanage.semanage_select_store(self.sh, STORE, semanage.SEMANAGE_CON_DIRECT)
+        self.assertGreaterEqual(semanage.semanage_connect(self.sh), 0)
+        self.addCleanup(semanage.semanage_disconnect, self.sh)
+
+        # Build the policy of the new store: the booleans are read from it.
+        self.assertGreaterEqual(semanage.semanage_begin_transaction(self.sh), 0)
+        semanage.semanage_set_rebuild(self.sh, 1)
+        self.assertGreaterEqual(semanage.semanage_commit(self.sh), 0)
+        semanage.semanage_set_rebuild(self.sh, 0)
+
+        # semanageRecords.__init__() consults the policy configuration of
+        # the running system: have every record class use the test store.
+        sh = self.sh
+
+        def init(records, args=None):
+            records.sh = sh
+            records.args = args
+            records.store = ""
+            records.noreload = True
+            records.mylog = seobject.nulllogger()
+
+        patch = mock.patch.object(seobject.semanageRecords, "__init__", init)
+        patch.start()
+        self.addCleanup(patch.stop)
+        self.addCleanup(setattr, seobject.semanageRecords, "transaction", False)
+        self.addCleanup(setattr, seobject.booleanRecords, "reset_pending", [])
+
+        self.records = seobject.booleanRecords()
+
+    def active(self, name):
+        return selinux.security_get_boolean_active(name)
+
+    def customized(self):
+        return {name: value[0] for name, value in self.records.get_all(True).items()}
+
+    def customize(self, name, value):
+        self.records.modify(name, value)
+        self.assertEqual(self.customized(), {name: seobject.booleanRecords().dict[value.upper()]})
+        self.assertEqual(self.active(name), 1 - DEFAULTS[name])
+
+    def setsebool(self, name, value):
+        # as setsebool without -P does
+        selinux.security_set_boolean(name, value)
+        selinux.security_commit_booleans()
+        self.assertEqual(self.active(name), value)
+
+    def do_import(self, lines):
+        # Returns the active values after each commit of the import
+        seen = []
+        finish = seobject.semanageRecords.finish
+
+        def finish_and_look(records):
+            finish(records)
+            seen.append({name: self.active(name) for name in DEFAULTS})
+
+        args = types.SimpleNamespace(noreload=True)
+        with mock.patch.object(sys, "stdin", io.StringIO(lines)), \
+                mock.patch.object(seobject.semanageRecords, "finish", finish_and_look):
+            command.handleImport(args)
+        return seen
+
+    def assertDefault(self, name):
+        self.assertNotIn(name, self.customized())
+        self.assertEqual(self.records.get_all()[name][0], DEFAULTS[name])
+        self.assertEqual(self.active(name), DEFAULTS[name])
+
+    def test_delete(self):
+        self.customize("test_off", "on")
+        self.records.delete("test_off")
+        self.assertDefault("test_off")
+
+    def test_deleteall(self):
+        self.customize("test_off", "on")
+        self.records.deleteall()
+        self.assertDefault("test_off")
+
+    def test_import_deleteall(self):
+        self.customize("test_off", "on")
+        self.do_import("boolean -D\n")
+        self.assertDefault("test_off")
+
+    def test_import_deleteall_default_on(self):
+        self.customize("test_on", "off")
+        self.do_import("boolean -D\n")
+        self.assertDefault("test_on")
+
+    def test_import_deleteall_switched_off(self):
+        self.customize("test_off", "on")
+        self.setsebool("test_off", 0)
+        self.do_import("boolean -D\n")
+        self.assertDefault("test_off")
+
+    def test_import_deleteall_nothing(self):
+        # Nothing was customized: a value set with setsebool stays
+        self.setsebool("test_off", 1)
+        self.do_import("boolean -D\n")
+        self.assertEqual(self.customized(), {})
+        self.assertEqual(self.active("test_off"), 1)
+
+    def test_import_same(self):
+        # What semanage export writes: the boolean never leaves its value
+        self.customize("test_off", "on")
+        seen = self.do_import("boolean -D\nboolean -m -1 test_off\n")
+        self.assertEqual(self.customized(), {"test_off": 1})
+        self.assertEqual([values["test_off"] for values in seen], [1, 1])
+
+    def test_import_same_default_on(self):
+        self.customize("test_on", "off")
+        seen = self.do_import("boolean -D\nboolean -m -0 test_on\n")
+        self.assertEqual(self.customized(), {"test_on": 0})
+        self.assertEqual([values["test_on"] for values in seen], [0, 0])
+
+    def test_import_other(self):
+        self.customize("test_off", "on")
+        self.do_import("boolean -D\nboolean -m -1 test_other\n")
+        self.assertEqual(self.customized(), {"test_other": 1})
+        self.assertEqual(self.active("test_other"), 1)
+        self.assertDefault("test_off")
+
+    def test_import_module_disabled(self):
+        # The boolean goes with its module, in the transaction that removes
+        # the customization: there is nothing to reset.
+        self.customize("test_module_bool", "on")
+        self.do_import("boolean -D\nmodule -d %s\n" % MODULE)
+        self.assertEqual(self.customized(), {})
+        self.assertNotIn("test_module_bool", self.records.get_all())
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

