Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492196;
	b=d57OZCNKgjINDcj53LjQU4it5LWCDbyYzmbEgbFNpqkm1mBX31mWa705nqnbv56AmASZ
	 MPifFJ2JQ6/aWccJybrSsnTGOZCVtSvW9Q23yC16UN781LnTPxasrfZdR2AOHrucTxczN
	 mpGm/9kBP8fsJ1ARl66JopFn229CMH1rNWL/y+1W9HHoCcY82LzWYT+EOYM6DT0c7MLOl
	 Bk7zgy0qE77ggWMzb8nwA2pfoMmzogbYlgOyxJ8WhZXycF9iKNBHCO1Mg3TcmPSPeGF8A
	 jE57mJNY5AwhpsGP4wy6KfVOvEO0UUteeVi1VQhfdcWNAX/LNBx7odY2nLjHBGwRq0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NuPN6F/liSs0UP0LfVnwkhGZlTTCbAU0je8xRpJc/6U=;
	b=vmUpeAu9M2MsI0xtNZWbsuB6jBOhSgCIUeRonNctbyTS4N5ZauRlosnsWilg+lET81nO
	 O9Syp8rboqKJE2UqYhPic1IkZMJHV+Q2VLgyUA4izE0a4zfgQj0KrAYmmX3CnXmX/fEeV
	 sh+aZsDiMmOb972GAMGxsgvEzRH9YbykRd9514CuD7FPqyCOETD73ecgR+RtZ0IqkyGBQ
	 UbQMT4uJdZfilZJ8nAApi9E764fqLmBXsrRq4+c3MVVfPPQOAGAhZ6fpj3GKd7tw0TZtT
	 7TZ6UwVDGpevWZtyU+X8uxGOITEgL1whf2ttQBlh8ezMAIgpA5YrsgXuzLDgDNg8W3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYQndKg8;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801BE606A699
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801BE606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYQndKg8
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-95270c9b52eso632493085a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492194; x=1799096994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NuPN6F/liSs0UP0LfVnwkhGZlTTCbAU0je8xRpJc/6U=;
        b=ZYQndKg8JF69QoV9IV6ln3ngLXSOxv06wQqbn2eOmvKCef882I7u5xWaZuXFrHJ1Sl
         H2q0lXO7J8ZynvcQa+AbXukaO4TSm0XOh0+y9lFusdnSUQVmI01wORxCdEDjZAg8yCYI
         WS+5FjQx1tkPWm5zCpfQXxe4A04MvhwJUV2aBkqi6dw7RLpSrJcOuBkLI+VxSaeGI2O5
         jEEBbfx6MXblt/5CTV8EdhAFUnZ7qQrMXvyHCthuPkhZCrfyCD8xGPKmDlo3lCQe3yF1
         0FFhF0r2xOYkihqAYQM5YEa1dKcQVojWPFsf4PFEyw4bzuq8eXTXoKuhsYG4L7aFKJ9c
         iwZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492194; x=1799096994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NuPN6F/liSs0UP0LfVnwkhGZlTTCbAU0je8xRpJc/6U=;
        b=WT93CbgLzU2tIOB5Hx//eFZ9quWpARl8BJI0eUiQm/Lblk8heDVl9D8eI5Jcz7Myyl
         JZoO8i2PGrtHRkDwcbvLZJB1Uowwir15GYqL1ts1AcpPQp3zYmuUXsWWWAmQwsiAWWnZ
         QMR9M1OWUvoShu1Tsn2DfYFqqCfWe5eOz5JnzgcHD+nUafvuSIYQVTwcHQqpm5uL5lsQ
         6o/ViRhjvcUReDSO8nXy5kpPuvW9BwrHVNqqEoCoSQ0CtezwJq2Xyap0+HUCb1ECWz4F
         m+2BhCpc8eduCe07V8RFy4YFrpQMPWO250zPV9S8KdR4XX8n2ud5nyGZFMQgK8XgyGfV
         Dokw==
X-Gm-Message-State: AB4q+uHynLb9aNCYK7vLhUE1ow9QJY5TDbcFcV961wgR4tlFkvzkRHgj
	UCBkjnS7e5ofuxMUjIKrbhJ3vTuPd1TcQih+C+RfD604R4QbGmNSXEB032IF/cEz
X-Gm-Gg: AZFdTZexuuWqtog+to/D9prrBPBJUl0ZjPnp4nrg3WPsMxkgGnwgv7K4rUOXqI5nS30
	5HoZhGmXlWA/PVrHxlUyejK8Wdc3PDDrikSo5U5wiH1nutJURl2c8kDH0UiwYkTmuYu+1oWZemS
	u/CzKCB9nzolKTOXngwU74T1ReMljXZxTW+XELXiHr48H20GOEpqo2yB/TXVHMV2paqaTX2Ngrl
	U6CXI8rCc1vrGvPKdB8McQg7+iw43sjKBN//glOwWhXsPWBIdDb0NGlC3FgZ39ZH5ObvHNk9YjI
	E6EJN1FGTwjWDcZOxc418NfG9bXSsAbJSdZ3g/ghoDJzZR+0vUdDSjT5pMCIqVPldvtMOT9PaV+
	id2AgTuI3X98z8AW2yGq/5VObJsyddOm0YOLmxNacbMfZq0KL7I+qP0F8QPTa0l3OnOX5F3mMXx
	Tm324gUrCMMzJ/c5Bwcvyd6TovK3ARYXcWbjqcbR3VWcsc7NnesItqvyh4TAEq93WPJnKL22/8Q
	8+vpYmEyfDJCtpwjUl1YtokL5k5LZZ3U7zC5lt2S0Ncm7RI/G2nv7x2P+FQPC9jJYA8db3TWj/5
	CCRAWso+0ALuvwreMBsVuyDgudfmnD1nbyap5UlQ32UhTbVJ7Rhb14dsN2Iu0UAsKCcLbttBwih
	c+YpGfkv+qTlebfurBDAmK02dwd9J4YNfYCFQxAJJ9eW30UJ8jOPSR9u1WUdH8GO3JJ37TbX2I5
	Zar6jMYow051QMUBtvULDjP/XXgNaeJaULkljobdUei7La8Zl/t0xsXUCJhXVZkO0ckvTL
X-Received: by 2002:a05:620a:408c:b0:949:57b4:387a with SMTP id af79cd13be357-9562ad920bcmr3857416785a.36.1798492194543;
        Mon, 28 Dec 2026 13:09:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 279/423] python/semanage: write the records of an import when it is committed
Date: Mon, 28 Dec 2026 16:03:50 -0500
Message-ID: <20261228210648.3758819-279-stephen.smalley.work@gmail.com>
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

semanage writes an audit record, or a line to syslog where the audit
bindings are missing, for every change of an SELinux user, a port, a
node, an interface or a file context.  The same change made by semanage
import is committed without one:

    # semanage user -a -R staff_r one_u
    # echo 'user -a -R staff_r two_u' | semanage import

adds both users, with a ROLE_ASSIGN record for one_u only.  The semanage
method of the org.selinux D-Bus service, which the sepolicy GUI uses to
apply its changes, runs semanage import.

seobject queues the records of a change in the logger of the object
that made it and writes them in commit(), once semanage_commit() has
returned.  In a transaction opened with start(), commit() returns early
and leaves the work to finish(), which writes the queue of the object
that it is called on.  semanage import makes a new object for every
line and calls finish() on the one that started the transaction, whose
queue is empty.  The queues with the records are dropped.

Give an object that is created during a transaction the logger of the
object that started it, so that finish() writes the records of all the
lines after the commit.  When there are lines that delete, semanage
import commits those first and starts a second transaction on the same
object.  The audit logger empties its queue when it has written it; the
syslog logger kept it and would write the records of the deletions a
second time, so empty it there as well.

If seobject rejects a line that changes an SELinux user, the records of
the lines before it are now written as failed: seluserRecords writes
the queue with that result on an error, and nothing of that import is
committed.

The new test changes SELinux users and an interface in a private policy
store, in the transactions that an import makes, and looks at what is
handed to audit or to syslog.

Not changed: a rejected line of another kind writes no records, and
neither does a transaction that fails in semanage_commit(), which
raises OSError in the python bindings.  A single command writes nothing
in these two cases either.  Login mappings are not concerned, their
records are written by libsemanage.

Reference: ANT-2026-74AZRQYI
Fixes: a0e538c208e5 ("policycoreutils: semanage: proper auditting of user changes for LSPP")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile             |   1 +
 python/semanage/seobject.py          |   8 ++
 python/semanage/test-import-audit.py | 197 +++++++++++++++++++++++++++
 3 files changed, 206 insertions(+)
 create mode 100644 python/semanage/test-import-audit.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index a82fdce36df4..79cdc7d8b3c3 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -33,6 +33,7 @@ install: all
 
 test:
 	@$(PYTHON) test-permissive-store.py
+	@$(PYTHON) test-import-audit.py
 	@$(PYTHON) test-ibendport-store.py
 	@$(PYTHON) test-login-import.py
 	@$(PYTHON) test-boolean-import.py
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index 2671b167e7df..f86f87101ecf 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -186,6 +186,8 @@ except (OSError, ImportError):
             for l in self.log_list:
                 syslog.syslog(syslog.LOG_INFO, message + l)
 
+            self.log_list = []
+
 
 class nulllogger:
 
@@ -248,6 +250,7 @@ def untranslate(trans, prepend=1):
 
 class semanageRecords:
     transaction = False
+    transaction_log = None
     handle = None
     store = None
     args = None
@@ -278,6 +281,10 @@ class semanageRecords:
             selinux.selinux_set_policy_root("%s%s" % (selinux.selinux_path(), self.store))
             self.mylog = nulllogger()
 
+        if semanageRecords.transaction:
+            # finish() commits the transaction and writes its records
+            self.mylog = semanageRecords.transaction_log
+
     def set_reload(self, load):
         self.noreload = not load
 
@@ -325,6 +332,7 @@ class semanageRecords:
             raise ValueError(_("Semanage transaction already in progress"))
         self.begin()
         semanageRecords.transaction = True
+        semanageRecords.transaction_log = self.mylog
 
     def begin(self):
         if semanageRecords.transaction:
diff --git a/python/semanage/test-import-audit.py b/python/semanage/test-import-audit.py
new file mode 100644
index 000000000000..07b5784eb9a6
--- /dev/null
+++ b/python/semanage/test-import-audit.py
@@ -0,0 +1,197 @@
+#!/usr/bin/python3
+#
+# Change SELinux users and an interface in transactions, as semanage import
+# does, against a private, throw-away policy store, and check the records
+# that seobject hands to audit or, without the audit bindings, to syslog.
+# This needs neither root nor an SELinux enabled system, only the semanage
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
+# the user and interface record operations exercised here never use it.
+# Provide an empty placeholder when setools is not available, e.g. in CI,
+# so that the bindings themselves are still exercised.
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
+(user system_u)
+(userrole system_u object_r)
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s0)))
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
+class ImportAuditTests(unittest.TestCase):
+
+    # libsemanage computes its paths once per process, so all tests share a
+    # store and use different names.
+    @classmethod
+    def setUpClass(cls):
+        cls.root = tempfile.mkdtemp(prefix="semanage-audit-test-")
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
+    def setUp(self):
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
+
+        # Build the policy of the new store
+        self.assertGreaterEqual(semanage.semanage_begin_transaction(sh), 0)
+        semanage.semanage_set_rebuild(sh, 1)
+        self.assertGreaterEqual(semanage.semanage_commit(sh), 0)
+
+        # semanageRecords.__init__() takes the handle that is there. Collect
+        # the records where they would leave the process.
+        self.records = []
+        patches = [
+            mock.patch.object(seobject.semanageRecords, "handle", sh),
+            mock.patch.object(seobject, "is_mls_enabled", 1, create=True),
+            mock.patch.object(seobject, "untranslate", lambda level: level),
+            mock.patch.object(seobject.syslog, "syslog", self.syslog)]
+        if hasattr(seobject, "audit"):
+            patches += [
+                mock.patch.object(seobject.audit, function, self.audit)
+                for function in ("audit_log_semanage_message",
+                                 "audit_log_user_comm_message")]
+        for patch in patches:
+            patch.start()
+            self.addCleanup(patch.stop)
+
+        self.trans = seobject.semanageRecords()
+        self.addCleanup(setattr, seobject.semanageRecords, "transaction", False)
+
+    def audit(self, *args):
+        self.records.append((args[-1], " ".join(str(arg) for arg in args[2:-1])))
+
+    def syslog(self, priority, message):
+        result, text = message.split(": ", 1)
+        self.records.append((int(result == "Successful"), text))
+
+    def results(self, name):
+        return [success for success, text in self.records if name in text]
+
+    # semanage import makes a new object for every line
+    def add_user(self, name, role="user_r"):
+        seobject.seluserRecords().add(name, [role], "s0", "s0", "user")
+
+    def delete_user(self, name):
+        seobject.seluserRecords().delete(name)
+
+    def test_command(self):
+        self.add_user("command_u")
+        self.assertEqual(self.results("command_u"), [1])
+
+    def test_import(self):
+        self.trans.start()
+        self.add_user("first_u")
+        seobject.interfaceRecords().add("first0", "s0", "test_t")
+        self.assertEqual(self.records, [])
+        self.trans.finish()
+        self.assertEqual(self.results("first_u"), [1])
+        self.assertEqual(self.results("first0"), [1])
+        self.assertEqual(len(self.records), 2)
+
+    def test_import_delete(self):
+        self.add_user("second_u")
+        self.records.clear()
+        # The lines that delete are committed first, and the others in a
+        # second transaction of the same object.
+        self.trans.start()
+        self.delete_user("second_u")
+        self.trans.finish()
+        self.assertEqual(self.results("second_u"), [1])
+        self.trans.start()
+        self.add_user("third_u")
+        self.trans.finish()
+        self.assertEqual(self.results("second_u"), [1])
+        self.assertEqual(self.results("third_u"), [1])
+        self.assertEqual(len(self.records), 2)
+
+    def test_import_rejected_line(self):
+        self.trans.start()
+        self.add_user("fourth_u")
+        with self.assertRaises(ValueError):
+            self.delete_user("missing_u")
+        self.assertEqual(self.results("fourth_u"), [0])
+        self.assertEqual(len(self.records), 1)
+
+    def test_import_failed_commit(self):
+        self.trans.start()
+        self.add_user("fifth_u", "missing_r")
+        with self.assertRaises((OSError, ValueError)):
+            self.trans.finish()
+        self.assertNotIn(1, self.results("fifth_u"))
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

