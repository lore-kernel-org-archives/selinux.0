Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492198;
	b=M8wgfRHa5vw5LQW9MRdn1vWc9c4kI53YkJUrhKWtwdddZUVPoQ+k5EdA74K3WYLbd9aK
	 3agMdcAJmnN7j9Xuq8EH4Ae5ixpFYTZQe0N4W4B767sZ6Kjegiu31Uc32kIYmUROoodGa
	 5fpHVkkKsfqL9SNWqW/I6nr3LGOjVc6Wcm34t/fpLiQG7oSQITXHZeIs3P7PtTTvv66hR
	 LwgWdG4S6l+fW9dP7gjf4u8VSkOlLtQiv/LkZ6DDrdWeAWCW6kkOh8cPa7CmRosHuYbBJ
	 NsN/qy3RR6jQVER3NUTj3iCn4XbwKfGbYOjd4kzCpzHMPCRFXlZiIrFGqgtBk/sSILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sKNdOV/0g1/QA/m8r//CdHIBc2BKUr/Y1ljhrqviGNI=;
	b=S45ZDCZb5MecpjmOgOja1Gh/cb3E0J68vHZFVNONBZK+6EtRPoqIFFxGk6aRTzPEP7wn
	 vH729zGFDGtC1aAiKCLJ8X8AbMJp6GlySgljJBcBNS2yGhohidjJg6ebItE53sCP1kTgl
	 8AlOGPKG6biDKi/w6vVrRs1TF4s1ba9STb1m1ZGUJr/HMpgUIpENP2dYLUw8CM6PYmsJO
	 DZ6k2edoNWrZFN2kAdg+pfZibQwVbgYvK/Nck7MH2USHC7clAUIEm3O8J9L/zAE6zXtjw
	 eIYDGXvDJGgt5Y4bv9VGKqrEIG4TVwi7oqOGLnUyCP/7kX3nnB+rOpQ5m79WzQ4tKlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lwJoM1/o";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F31606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F31606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwJoM1/o
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952863b7614so887848985a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492197; x=1799096997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sKNdOV/0g1/QA/m8r//CdHIBc2BKUr/Y1ljhrqviGNI=;
        b=lwJoM1/opBP2519TwQu253Jr2m4WO66Ip/pnac140ghjNB0RD5Vfx7himcAWRNEj1D
         B4SNAAfdjV3oR0PsjdW42MgcyIxpboYC3lu4ijBjPqq/hxkcQIs08kfs83owdSrC/yLg
         GNE8Y/ME1c22/FY/Z6qeULjE3gxATyuXLW33LzRArTPnrvBVRABDrpRJqbdV3DaT822s
         70CfR48KYhciIyy6Xh/HLAuDS3d6d3jvEGc5j2trPSXFXhLNU6YYaCKg4FyA98H5Y4Ft
         MzutZ2EzKJnJAaryfV6Isp+7gDFDJqafPjbIuX7aY0AA6hyP0B97bMLP+KjSosVmt05+
         hupA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492197; x=1799096997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sKNdOV/0g1/QA/m8r//CdHIBc2BKUr/Y1ljhrqviGNI=;
        b=t5KCHQFop4j4HfLCsNz/fMcXrnc9QRofcTG7fTyeDbX6RYbGAU9ae484TxXXdB8QLe
         yT774PG3naq9XB4m3EsZk3eV3zuLsNplyMNrFU6DioLAht/uUxNCEuHgrqlUic9zFJqe
         rfFyRNpXOuJ2NaSLu8XQOCgIuVPOSySiJY9iIZsGasl/Ezh5f3rs0Kle2i8IXzdSVXwj
         xAv7yzkPZxB+wFYlMcl7LqwlM87ysBxMz6C5AzZ/HgW0WD14eQCX56IyDE2Wb/e8/ZVY
         ZxTfclv93uQoT+052km/b9hYSQE+jtjY8acjLu+SlFdYruyCZKnTn+Ank5hqlBrSNsRJ
         J6DA==
X-Gm-Message-State: AB4q+uGMMVN/gdVO7RzfTi7uVa92RlOUGpjk3pY+wbNaztpnpxlfUHqG
	0sZuHKSyyJx1nzC5ZJgiIrg/FRQf1MyE0z1Ba2kSfvEfxq+626qlEWofcv+dFSUV
X-Gm-Gg: AZFdTZdbqYJA59cWBWAUqyTRqqqetMDfUcOQdNewu3oJ7UTxJG+iqa0V0wJYy1wSbmT
	U7GXQUORFHlfSppdrEJr27CTf2lE0oWmOYJTBWDCUWJ4EIK3BLPk/RRcQYwLV+BUlYn0OLSyP6+
	CCgyjAORmRCNTMdv05exQBlfeGQxIsfhc+wml4M7ClSYGIoFJ1VW+yPBnYJt4oAP4GovuUgellB
	Vzr/YLurzg+JaQaW9O/eh0nd3TedwNxIBEvz2o9LITwVOR25OJUNpHlsW7US/w89r72c20V4P5r
	3ESwMp7LHM228fM+5xWhV7GxEG7AW7J4foVoJBFFiM0jE6c8BKehd2654MdpRwxextOE3Dz7tVH
	XJB3IZpYpHVT2J2kFlS69YW3OZfGDm3yQUqj4WAQogvSBOWd2R+xznzFMMwne0eBNl6VRte8QoB
	K48rcAwl9in7pG8zN9OUxJxAClOpWZm3y3tZYCgahvicckrqXuh/ZugylUoR+4MdBi2goUQ1aU5
	r7SE7k8Gc5cX8MHirkI0cc8lXFA3TOrWSizTqYsJTgWFlgdJeu7d12vNVPukCjerIp9TRkuMgCN
	SZ4o4h5MjWoR9W81UE5bY8aZrS05KpbCm+McTjI0a9LFferHV82y+iOWgAJgRczVB+HWFaojvxg
	3uBTWdtLVRx+FnzPyd2EPRZqVSS1HByBilLw/B9gyHseKOPjh7sjR2A9LzaR/hQF18zQrlDrOp/
	3DN5/VHMAWe1+ElAY/hU8uWJgD4EYzDC3yLd7WTpx4QGevNqLYWHW8rxxr4lSqLANPHtik
X-Received: by 2002:a05:620a:5405:10b0:93f:5519:5e87 with SMTP id af79cd13be357-95629264339mr2736094385a.4.1798492197310;
        Mon, 28 Dec 2026 13:09:57 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:57 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 284/423] python/semanage: export <<none>> fcontext rules and the user of a rule
Date: Mon, 28 Dec 2026 16:03:55 -0500
Message-ID: <20261228210648.3758819-284-stephen.smalley.work@gmail.com>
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

semanage export and semanage fcontext -E leave out a local file context
rule whose context is <<none>>, and write the other rules without
their SELinux user.  After

    # semanage fcontext -a -t '<<none>>' '/srv/images(/.*)?'
    # semanage fcontext -a -t var_t -s staff_u '/srv/payroll(/.*)?'

the export has one line for the two rules:

    fcontext -a -f a -t var_t -r 's0' '/srv/payroll(/.*)?'

An export starts with "fcontext -D".  semanage import of it, on
another machine or on the one that wrote it, therefore removes the
<<none>> rules and gives every other rule the user system_u, or the
user of a rule that the policy has for the same file specification,
and ends without an error.

fcontextRecords.customized() skips a rule for which get_all() has no
context, which is what it has for a <<none>> rule, and writes only the
type and the range of the others.

Write a <<none>> rule with -t '<<none>>', as semanage fcontext -a takes
it, and the user of every other rule with -s:

    fcontext -a -f a -t '<<none>>' '/srv/images(/.*)?'
    fcontext -a -f a -t var_t -s staff_u -r 's0' '/srv/payroll(/.*)?'

The user is written also when it is system_u: where the policy has a
rule for the file specification, a line without -s modifies that rule
and keeps its user.  -s comes after -t, since sepolicy gui and
dbus/selinux_client.py take the file type and the type of a line by
their position.

An import of a rule whose user the policy does not have now fails when
it is committed, where the rule got system_u before.  A user that the
same import adds with a "user -a" line is known by then.

Not changed: an export that was written before is as incomplete as it
was.  semanage import takes a line with -d or -D anywhere in it, also
in a file specification, for a deletion and commits it before the
users of the import are added; such a rule with one of these users
fails the import now, where it got system_u before.

Reference: ANT-2026-6TQDBCCD
Fixes: f3fbc5d6dee7 ("policycoreutils: semanage: introduce extraction of local configuration")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile                 |   1 +
 python/semanage/seobject.py              |   7 +-
 python/semanage/test-fcontext-export.py  | 221 +++++++++++++++++++++++
 python/semanage/test-import-deletions.py |  17 +-
 4 files changed, 239 insertions(+), 7 deletions(-)
 create mode 100755 python/semanage/test-fcontext-export.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index 79cdc7d8b3c3..ee34de6a9568 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -42,6 +42,7 @@ test:
 	@$(PYTHON) test-boolean-store.py
 	@$(PYTHON) test-modify-without-type.py
 	@$(PYTHON) test-user-modify.py
+	@$(PYTHON) test-fcontext-export.py
 	@$(PYTHON) test-import-deletions.py
 	@$(PYTHON) test-fcontext-equiv.py
 	@$(PYTHON) test-fcontext-no-audit.py
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index f86f87101ecf..bcc17dc2678e 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -2847,9 +2847,12 @@ class fcontextRecords(semanageRecords):
         for k in fcon_dict.keys():
             if fcon_dict[k]:
                 if fcon_dict[k][3]:
-                    l.append("-a -f %s -t %s -r '%s' '%s'" % (file_type_str_to_option[k[1]], fcon_dict[k][2], fcon_dict[k][3], k[0]))
+                    l.append("-a -f %s -t %s -s %s -r '%s' '%s'" % (file_type_str_to_option[k[1]], fcon_dict[k][2], fcon_dict[k][0], fcon_dict[k][3], k[0]))
                 else:
-                    l.append("-a -f %s -t %s '%s'" % (file_type_str_to_option[k[1]], fcon_dict[k][2], k[0]))
+                    l.append("-a -f %s -t %s -s %s '%s'" % (file_type_str_to_option[k[1]], fcon_dict[k][2], fcon_dict[k][0], k[0]))
+            else:
+                # no context: a "<<none>>" rule, which excludes the files from labeling
+                l.append("-a -f %s -t '<<none>>' '%s'" % (file_type_str_to_option[k[1]], k[0]))
 
         if len(self.equiv):
             for target in self.equiv.keys():
diff --git a/python/semanage/test-fcontext-export.py b/python/semanage/test-fcontext-export.py
new file mode 100755
index 000000000000..be149557390b
--- /dev/null
+++ b/python/semanage/test-fcontext-export.py
@@ -0,0 +1,221 @@
+#!/usr/bin/python3
+#
+# Check that the lines which semanage export and semanage fcontext -E write
+# for the local file context rules bring every rule back when semanage
+# import reads them: also a rule with the context <<none>>, and the SELinux
+# user of a rule. This uses a private, throw-away policy store and needs
+# neither root nor an SELinux enabled system, only the semanage bindings
+# and seobject importable.
+
+import importlib.machinery
+import importlib.util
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
+# uses it here only to resolve the name of a type, which setUp() replaces.
+# Provide empty placeholders when setools is not available, e.g. in CI.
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
+# Test the seobject.py and the semanage command next to this file.
+SRCDIR = os.path.dirname(os.path.abspath(__file__))
+sys.path.insert(0, SRCDIR)
+
+import seobject  # noqa: E402
+
+# The semanage command has no .py suffix, so name its loader explicitly.
+loader = importlib.machinery.SourceFileLoader("semanage_command", os.path.join(SRCDIR, "semanage"))
+semanage_command = importlib.util.module_from_spec(importlib.util.spec_from_loader(loader.name, loader))
+sys.dont_write_bytecode = True
+loader.exec_module(semanage_command)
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
+(userrange system_u ((s0) (s0 (c0))))
+(user staff_u)
+(userrole staff_u object_r)
+(userlevel staff_u (s0))
+(userrange staff_u ((s0) (s0 (c0))))
+(role object_r)
+(roletype object_r test_t)
+(roletype object_r other_t)
+(type test_t)
+(type other_t)
+(sidcontext security (system_u object_r test_t ((s0) (s0))))
+(class test_class (test_perm))
+(classorder (test_class))
+(allow test_t self (test_class (test_perm)))
+(filecon "/policy(/.*)?" any (staff_u object_r test_t ((s0) (s0))))
+"""
+
+STORE = "store"
+
+# For each local rule: the arguments of fcontextRecords.add() (file
+# specification, type, file type option, range, SELinux user), the context
+# that the rule then has (user, role, type, range; None for <<none>>), and
+# the line that is exported for it.
+RULES = [
+    (("/range(/.*)?", "test_t", "a", "s0:c0", ""),
+     ("system_u", "object_r", "test_t", "s0:c0"),
+     "-a -f a -t test_t -s system_u -r 's0:c0' '/range(/.*)?'"),
+    (("/user(/.*)?", "test_t", "d", "", "staff_u"),
+     ("staff_u", "object_r", "test_t", "s0"),
+     "-a -f d -t test_t -s staff_u -r 's0' '/user(/.*)?'"),
+    (("/none(/.*)?", "<<none>>", "a", "", ""),
+     None,
+     "-a -f a -t '<<none>>' '/none(/.*)?'"),
+    (("/none/file", "<<none>>", "f", "", ""),
+     None,
+     "-a -f f -t '<<none>>' '/none/file'"),
+    # The policy has a rule for this specification, with another user. An
+    # import line without the user would keep the user of that rule.
+    (("/policy(/.*)?", "other_t", "a", "", "system_u"),
+     ("system_u", "object_r", "other_t", "s0"),
+     "-a -f a -t other_t -s system_u -r 's0' '/policy(/.*)?'"),
+]
+
+
+class FcontextExportTests(unittest.TestCase):
+
+    def setUp(self):
+        self.root = tempfile.mkdtemp(prefix="semanage-fcontext-test-")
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
+        semanage.semanage_set_root(self.root)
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
+        # Build the policy of the store once: the rules are checked against
+        # it, and one of them replaces a rule of the policy.
+        self.assertGreaterEqual(semanage.semanage_begin_transaction(self.sh), 0)
+        semanage.semanage_set_rebuild(self.sh, 1)
+        self.assertGreaterEqual(semanage.semanage_commit(self.sh), 0)
+        semanage.semanage_set_rebuild(self.sh, 0)
+
+        # Bypass semanageRecords.__init__() and fcontextRecords.__init__(),
+        # which consult the policy configuration of the running system.
+        self.records = object.__new__(seobject.fcontextRecords)
+        self.records.sh = self.sh
+        self.records.noreload = True
+        self.records.mylog = seobject.nulllogger()
+        self.records.valid_types = ["test_t", "other_t"]
+        self.records.equiv = {}
+        self.records.equiv_dist = {}
+        self.records.equal_ind = False
+
+        # seobject defines is_mls_enabled only once it has connected, and
+        # has the audit module only where python-audit is installed.
+        replaced = [(seobject, "is_mls_enabled", semanage.semanage_mls_enabled(self.sh)),
+                    (seobject.sepolicy, "get_real_type_name", lambda name: name)]
+        if not hasattr(seobject, "audit"):
+            replaced.append((seobject, "audit", types.SimpleNamespace(
+                audit_encode_nv_string=lambda name, value, length: "%s=%s" % (name, value))))
+        for target, name, value in replaced:
+            patcher = mock.patch.object(target, name, value, create=True)
+            patcher.start()
+            self.addCleanup(patcher.stop)
+        self.addCleanup(setattr, seobject.semanageRecords, "transaction", False)
+
+    def tearDown(self):
+        semanage.semanage_disconnect(self.sh)
+        semanage.semanage_handle_destroy(self.sh)
+        semanage.semanage_set_root("/")
+        shutil.rmtree(self.root)
+
+    def import_line(self, line):
+        # What semanage import does with a line of an export, on the
+        # records of the test store.
+        parser = semanage_command.createCommandParser(importing=True)
+        args = parser.parse_args(semanage_command.mkargv("fcontext %s\n" % line))
+        self.assertEqual(args.action, "add")
+        self.records.add(args.file_spec, args.type, args.ftype, args.range, args.seuser)
+
+    def test_export_import(self):
+        self.assertEqual(seobject.is_mls_enabled, 1)
+        rules = {}
+        self.records.start()
+        for (target, setype, ftype, serange, seuser), context, line in RULES:
+            self.records.add(target, setype, ftype, serange, seuser)
+            rules[(target, semanage.semanage_fcontext_get_type_str(seobject.file_types[ftype]))] = context
+        self.records.finish()
+        self.assertEqual(self.records.get_all(True), rules)
+
+        exported = self.records.customized()
+
+        # An export starts with "fcontext -D", and semanage import commits
+        # the deletions before it adds the rules.
+        self.records.start()
+        for (target, setype, ftype, serange, seuser), context, line in RULES:
+            self.records.delete(target, ftype)
+        self.records.finish()
+        self.assertEqual(self.records.get_all(True), {})
+
+        self.records.start()
+        for line in exported:
+            self.import_line(line)
+        self.records.finish()
+        self.assertEqual(self.records.get_all(True), rules)
+
+        # -f and -t stay the first options after -a: sepolicy gui and the
+        # D-Bus client read the file type and the type by their position.
+        self.assertEqual(exported, [line for args, context, line in RULES])
+
+
+if __name__ == "__main__":
+    unittest.main()
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 721abeff5f01..299afe3c0e6b 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -414,7 +414,7 @@ class ImportDeletionsTests(unittest.TestCase):
             "ibendport": ["-a -t test_data_t -r 's0:c0' -z mlx5_0 2"],
             "node": ["-a -M 255.255.255.0 -p ipv4 -t test_data_t -r 's0:c0' 10.0.0.0"],
             "interface": ["-a -t test_data_t -r 's0:c0' eth9"],
-            "fcontext": ["-a -f a -t test_data_t -r 's0:c0' '/opt(/.*)?'"]})
+            "fcontext": ["-a -f a -t test_data_t -s system_u -r 's0:c0' '/opt(/.*)?'"]})
 
     def test_add_and_modify(self):
         # A record that is added by an import can be modified by it
@@ -430,21 +430,28 @@ class ImportDeletionsTests(unittest.TestCase):
         tenants = "/srv/tenants(/.*)?"
         local = seobject.fcontextRecords().customized
         self.fcontext("-a", "-f", "a", "-t", "test_t", "-r", "s0", tenants)
-        self.assertEqual(local(), ["-a -f a -t test_t -r 's0' '%s'" % tenants])
+        self.assertEqual(local(), ["-a -f a -t test_t -s system_u -r 's0' '%s'" % tenants])
         self.fcontext("-m", "-f", "a", "-t", "test_data_t", tenants)
-        self.assertEqual(local(), ["-a -f a -t test_data_t -r 's0' '%s'" % tenants])
+        self.assertEqual(local(), ["-a -f a -t test_data_t -s system_u -r 's0' '%s'" % tenants])
 
         # ... also when it is modified twice by one import
         self.do_import(
             "fcontext -m -f a -t test_t -r 's0-s0:c0' '%s'\n"
             "fcontext -m -f a -t test_data_t '%s'\n" % (tenants, tenants), lambda: None)
-        self.assertEqual(local(), ["-a -f a -t test_data_t -r 's0-s0:c0' '%s'" % tenants])
+        self.assertEqual(local(), ["-a -f a -t test_data_t -s system_u -r 's0-s0:c0' '%s'" % tenants])
+
+        # A local <<none>> has no context to keep: the one of the policy
+        # is what is modified then
+        self.fcontext("-m", "-f", "a", "-t", "<<none>>", tenants)
+        self.assertEqual(local(), ["-a -f a -t '<<none>>' '%s'" % tenants])
+        self.fcontext("-m", "-f", "a", "-t", "test_data_t", tenants)
+        self.assertEqual(local(), ["-a -f a -t test_data_t -s system_u -r 's0:c0' '%s'" % tenants])
 
         # Without a local rule the one of the policy is modified
         self.fcontext("-d", "-f", "a", tenants)
         self.assertEqual(local(), [])
         self.fcontext("-m", "-f", "a", "-t", "test_data_t", tenants)
-        self.assertEqual(local(), ["-a -f a -t test_data_t -r 's0:c0' '%s'" % tenants])
+        self.assertEqual(local(), ["-a -f a -t test_data_t -s system_u -r 's0:c0' '%s'" % tenants])
 
     def test_deleteall(self):
         self.assertEqual(self.do_import(SRV, self.specs), [["/srv(/.*)?"]])
-- 
2.56.1

