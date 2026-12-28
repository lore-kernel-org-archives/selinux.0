Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492179;
	b=s+BtceUc1usUpRSmgwzTRBjeJhUQxJUjr0j4UMNvU5YDDb27u0BAP3ECvMk9Rcw32EW8
	 dDW09ZeQkArWuVSKg3dHNBRgMZRn0I1VEbd3i8PcSrZ7ikwNFIZfAXBQJmGTicQIlKUWj
	 688pDysTRLf+AB+EIOtlU6H06Prsqj6gkJflpJdiq3yQIjO3iImYZOAhXy0QPZQ1HPWgR
	 S0Xj5f4vjavG+SxI1Pehf3WwaOZtH/PO0e6MT09hK4nMk5fbEkC6yZE3Z7ZH/TR8i8eCf
	 vvdY64vhmWlv0fh0dJSXF4/piId1F76rimEk1ksck3EnsHjNNOimBJVs1VXdjI2Mjlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=paa5UWML2pKiMakXD2HafZPQ3nWmELj2v2492LUvTDA=;
	b=kbxPMbQBc++keS0vlB/KOP8EjzmGx/kLwbWqgNKCfwcOlFg8hLCVzkktIzvqHOcP5jrx
	 0KP1VLB19aiJzzE44SwCQUZRcNyrqtRrwijb1HPgL7/Y5h+10CGqFZFVU3LVITRWTx6G8
	 odxw/JuPVcX8FzfU7loWFLyYMSBcjQVM9f+hOla+I/9jxkWwx2Y//fA2RuFkFuQaO1REd
	 KQjyw4T6/83xIDmUwXOlRWu9EbU7ZXyNnR/LYEmQMtE0LJLObDUXkqOpvg++BptafFaG5
	 UkRIq95bYwojxUwjpdP/tEHhAOMcFPbPN+Vuzj2AmZleyYt+0YURtz7U9YTzKehIW9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R1bD0/pY";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399AD606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399AD606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1bD0/pY
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-952e66f8555so694987085a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492178; x=1799096978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=paa5UWML2pKiMakXD2HafZPQ3nWmELj2v2492LUvTDA=;
        b=R1bD0/pYxh6krx0d6k6LMqwAiVTOwUYMi7k4F46z5CZbTs9RGQ6SVzndENdaz/c8en
         sLn3srwbNdlpX8XrS6aKFyngKbJ6cRoJVVZgnmLt5Z7oWVULXVhm9eoGtMhmFvuYST3l
         Db8JKZh2aNhEnisEr7hiXyo1E3w3YxKvRTYjBd5pof3jNVWSKSp0FbNCcbJemlAtoUlZ
         fx7LjgNAs4TeGXpzHxpmlbGOvbNoTsYISAqfaAN1U+emPGGg2nN+9SsmRSFG7lP5cpbH
         ZTuYWluv0f7iahrnRp0GTTWTBQBIAwnM8GLQBCmQep4XCZJTj3o0Ddpa0ajkJ1+Uo49b
         Anaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492178; x=1799096978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=paa5UWML2pKiMakXD2HafZPQ3nWmELj2v2492LUvTDA=;
        b=iy9RY8N4fxq/vkU+d4pPFMkUvdVUgS6ygaxQb4fUddAFAyZYKYKxnbI3e9ghA+7u1L
         TE9YFfNOyJb14rBTv/FFZPmvSBJv4bJWLI1Ak8uAZ5XS1W3N5aN2k5AL+ai1GZQAD5uI
         ixdCKiC+8ZLxtzhUdVnsCeWmoLxgg5C59GE6HSxMEHonIdkt1CjOpg+yYmlrTk4um0rX
         Se816Ur+6GkmYGo8TviFr8YJ8xUz8DO+aKLb4sZq8wpS8i+kfyckVVY6pi/uq1RqISGu
         xpUqJPIlvLi2yCnx64tiShs9A0waShMv87Kc3eP8T6W1yFNo6EhmjQ8rW6QYHmFiQTBY
         p/NQ==
X-Gm-Message-State: AB4q+uEm0NA/ULLyZy9P4zMSszMQ07pWtGsl68nfL+mDCZPuhBKVaeZB
	Dp562sn8Qb+8a+QrOj1HKWcB8uMF+J9s8frZRYfYYi5NcvT/GrqUTK8BZv6Uffrf
X-Gm-Gg: AZFdTZdaGWO0fh9mRlftWRuDI1Dl8J0e1cX7MqhU7NAGyMK2H6TJzhCO1t7fPCHp1O1
	qV3iqrw5o+83mY6/b5/SkmQ0DZkHFuI9qtgjFVZf6bv08G4aNUTLMTRtVkP7zqbeJ4sEIloVHMG
	CxCDRB/3NO0e6z9GFHRx1hoaqVfnWwrkkI5qNS5BrnqbbTunSJ48rtWFvJx95fPjQxZwUS/JmaI
	GjjOjQ1Svy2xgfsE78ppBPuXtYn78nFkOZtk3QnjMy0hnbahP20u1IFaQ0lamncgz/YBAESiUBf
	kAA6E6bXK55Et1sSb6HBqfjV4FC0nyABUJHTbWzwwpKEGtfk3O/z1rFR5JerfYeSauPbuDYrIyX
	L87vGnv31OgkNIVFtKtm87lz4OHxw1Hce1Ahs8Oo0RxBbJ/X/M83fw9yvl0ND9DmeAMJK8CY5G9
	bxuG+R5fw7QBBIjJCjPNtulrZfMlZNjm3SsJekXwze0dYHDdXMtCAJCOLqXgtfYN7fmyvoVRGaq
	zn66VbuZZrHzVFBdkalcnOw0lLOhLfwi8zAHKIakT3O7F0lsCxQScYqmhno3uYqe+K1d5BaY7XN
	Ma8R2KL2XvdHaezI6z59/1IlV2AXnoTvTTS8oU5KqckZYPKkl6q0tm1P4Fwnf1f+CX++WduupZO
	NJJJx5bKDnEhMG3m+Z2dE/dbl/W4nY1u7ARQ2hVwNHtOpy2LRYXHIGhPpGDXVV0IyPadpgAj1wN
	DBz/30nOAnpK+b0zRmttVsjGqeeYFzbQVyQK3Ng2lvy27uYC1GXGPEc5AFuNWgDkW8Emvq8BkwN
	tg09OiNFvR9T8PffA==
X-Received: by 2002:a05:620a:17a8:b0:94c:96cb:96fd with SMTP id af79cd13be357-955a1c82586mr3883085085a.16.1798492177842;
        Mon, 28 Dec 2026 13:09:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 250/423] semanage: do not crash on -m without -t
Date: Mon, 28 Dec 2026 16:03:21 -0500
Message-ID: <20261228210648.3758819-250-stephen.smalley.work@gmail.com>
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

semanage dies with a segmentation fault when the range of a port, a
node, an ibpkey or an ibendport is changed and no type is given:

    # semanage port -m -r s0:c1 -p tcp 8080
    Segmentation fault

It dies in the same way when neither -t nor -r is given, where it is
meant to say "Requires setype or serange".  The record stays as it
was.

seobject takes the empty string for "no type".  Since commit
c1f763e2933c ("Convert semanage command to use argparse") the -t
option has no default, so that a type that was not given is None and
is handed to libsemanage as the new type, where libsepol calls
strdup() on a null pointer.

Give -t the default that -r and -s have.

Reference: ANT-2026-4L9HJZ6A
Fixes: c1f763e2933c ("Convert semanage command to use argparse")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile                    |   1 +
 python/semanage/semanage                    |   2 +-
 python/semanage/test-import-deletions.py    |  10 +-
 python/semanage/test-modify-without-type.py | 209 ++++++++++++++++++++
 4 files changed, 216 insertions(+), 6 deletions(-)
 create mode 100755 python/semanage/test-modify-without-type.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index b82673061d31..5dbbf46b5d01 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -38,6 +38,7 @@ test:
 	@$(PYTHON) test-boolean-import.py
 	@$(PYTHON) test-boolean-delete.py
 	@$(PYTHON) test-boolean-store.py
+	@$(PYTHON) test-modify-without-type.py
 	@$(PYTHON) test-import-deletions.py
 	@$(PYTHON) test-fcontext-no-audit.py
 	@$(PYTHON) test-port-zero.py
diff --git a/python/semanage/semanage b/python/semanage/semanage
index a9868334d2b3..596c90a0fdac 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -232,7 +232,7 @@ def parser_add_add(parser, name):
 
 
 def parser_add_type(parser, name):
-    parser.add_argument('-t', '--type', help=_('SELinux Type for the object'))
+    parser.add_argument('-t', '--type', default='', help=_('SELinux Type for the object'))
 
 
 def parser_add_level(parser, name):
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 8a1615955504..4d690a15103a 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -395,13 +395,13 @@ class ImportDeletionsTests(unittest.TestCase):
             "login -m -s test_u alice\n"
             "login -m -r 's0' alice\n"
             "port -m -t test_data_t -p tcp 8089\n"
-            "port -m -t test_data_t -r 's0:c0' -p tcp 8089\n"
+            "port -m -r 's0:c0' -p tcp 8089\n"
             "ibpkey -m -t test_data_t -x fe80:: 0x10\n"
-            "ibpkey -m -t test_data_t -r 's0:c0' -x fe80:: 0x10\n"
+            "ibpkey -m -r 's0:c0' -x fe80:: 0x10\n"
             "ibendport -m -t test_data_t -z mlx5_0 2\n"
-            "ibendport -m -t test_data_t -r 's0:c0' -z mlx5_0 2\n"
+            "ibendport -m -r 's0:c0' -z mlx5_0 2\n"
             "node -m -M 255.255.255.0 -p ipv4 -t test_data_t 10.0.0.0\n"
-            "node -m -M 255.255.255.0 -p ipv4 -t test_data_t -r 's0:c0' 10.0.0.0\n"
+            "node -m -M 255.255.255.0 -p ipv4 -r 's0:c0' 10.0.0.0\n"
             "interface -m -t test_t -r 's0:c0' eth9\n"
             "interface -m -t test_data_t eth9\n"
             "fcontext -m -f a -t test_t -r 's0:c0' '/opt(/.*)?'\n"
@@ -420,7 +420,7 @@ class ImportDeletionsTests(unittest.TestCase):
         # A record that is added by an import can be modified by it
         self.do_import(
             "port -a -t test_t -r 's0' -p tcp 8090\n"
-            "port -m -t test_t -r 's0:c0' -p tcp 8090\n", lambda: None)
+            "port -m -r 's0:c0' -p tcp 8090\n", lambda: None)
         self.assertEqual(seobject.portRecords().customized(),
                          ["-a -t test_t -r 's0:c0' -p tcp 8090"])
 
diff --git a/python/semanage/test-modify-without-type.py b/python/semanage/test-modify-without-type.py
new file mode 100755
index 000000000000..7c2c1295c738
--- /dev/null
+++ b/python/semanage/test-modify-without-type.py
@@ -0,0 +1,209 @@
+#!/usr/bin/python3
+#
+# Run "semanage port|node|ibpkey|ibendport -m" without -t against a private,
+# throw-away policy store. These commands may change only the MLS/MCS range
+# of a record, in which case no type must be handed down to libsemanage.
+# This needs neither root nor an SELinux enabled system, only the semanage
+# bindings importable.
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
+# seobject imports sepolicy (which requires setools) at module level. Provide
+# empty placeholders when they are not available, e.g. in CI; the few
+# attributes seobject uses here are replaced for each test anyway.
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
+# Test the seobject.py and the semanage command next to this directory.
+SRCDIR = os.path.dirname(os.path.abspath(__file__))
+sys.path.insert(0, SRCDIR)
+
+import seobject
+
+# The semanage command has no .py suffix, so name its loader explicitly.
+loader = importlib.machinery.SourceFileLoader("semanage_command", os.path.join(SRCDIR, "semanage"))
+semanage_command = importlib.util.module_from_spec(importlib.util.spec_from_loader(loader.name, loader))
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
+(category c1)
+(categoryorder (c0 c1))
+(sensitivitycategory s0 (c0 c1))
+(user system_u)
+(userrole system_u object_r)
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s0 (c0 c1))))
+(role object_r)
+(roletype object_r test_t)
+(roletype object_r test_port_t)
+(roletype object_r test_node_t)
+(roletype object_r test_ibpkey_t)
+(roletype object_r test_ibendport_t)
+(type test_t)
+(type test_port_t)
+(type test_node_t)
+(type test_ibpkey_t)
+(type test_ibendport_t)
+(sidcontext security (system_u object_r test_t ((s0) (s0))))
+(class test_class (test_perm))
+(classorder (test_class))
+(allow test_t self (test_class (test_perm)))
+"""
+
+STORE = "store"
+
+# What the policy queries of seobject are answered with: the types that
+# carry each of these attributes.
+TYPES = {"port_type": ["test_port_t"],
+         "node_type": ["test_node_t"],
+         "ibpkey_type": ["test_ibpkey_t"],
+         "ibendport_type": ["test_ibendport_t"]}
+
+
+class FakeTypeQuery:
+
+    def __init__(self, policy, attrs):
+        self.attrs = attrs
+
+    def results(self):
+        return TYPES[self.attrs[0]]
+
+
+fake_sepolicy = types.SimpleNamespace(
+    ATTRIBUTE="attribute",
+    info=lambda setype, name: iter([{"name": name, "types": TYPES[name]}]),
+    get_real_type_name=lambda name: name,
+    get_store_policy=lambda store: None)
+
+# For each kind of record: the options of -a, the options selecting the
+# record for -m, and how "semanage <kind> -E" shows it with a given range.
+RECORDS = {
+    "port": (["-t", "test_port_t"], ["-p", "tcp", "8080"],
+             "-a -t test_port_t -r '%s' -p tcp 8080"),
+    "node": (["-t", "test_node_t"], ["-M", "255.255.255.255", "-p", "ipv4", "192.0.2.1"],
+             "-a -M 255.255.255.255 -p ipv4 -t test_node_t -r '%s' 192.0.2.1"),
+    "ibpkey": (["-t", "test_ibpkey_t"], ["-x", "fe80::", "100"],
+               "-a -t test_ibpkey_t -r '%s' -x fe80:: 100"),
+    "ibendport": (["-t", "test_ibendport_t"], ["-z", "mlx5_0", "1"],
+                  "-a -t test_ibendport_t -r '%s' -z mlx5_0 1"),
+}
+
+
+class ModifyWithoutTypeTests(unittest.TestCase):
+
+    def setUp(self):
+        self.root = tempfile.mkdtemp(prefix="semanage-modify-test-")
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
+        # Do not spawn setfiles to validate file contexts: the test policy
+        # defines none, and the host setfiles may not match the libsepol
+        # this test was built against (or may not exist at all).
+        semanage.semanage_set_check_contexts(self.sh, 0)
+        semanage.semanage_set_store_root(self.sh, "")
+        semanage.semanage_select_store(self.sh, STORE, semanage.SEMANAGE_CON_DIRECT)
+        self.assertGreaterEqual(semanage.semanage_connect(self.sh), 0)
+
+        # Build the policy of the store once, as the record operations are
+        # checked against it.
+        self.assertGreaterEqual(semanage.semanage_begin_transaction(self.sh), 0)
+        semanage.semanage_set_rebuild(self.sh, 1)
+        self.assertGreaterEqual(semanage.semanage_commit(self.sh), 0)
+
+        # Make every record class use this handle instead of connecting to
+        # the policy store of the running system, answer their questions
+        # about the policy from TYPES, and keep them from logging the changes.
+        for target, name, value in ((seobject.semanageRecords, "handle", self.sh),
+                                    (seobject, "is_mls_enabled", semanage.semanage_mls_enabled(self.sh)),
+                                    (seobject, "sepolicy", fake_sepolicy),
+                                    (seobject, "SELinuxPolicy", lambda path: None),
+                                    (seobject, "TypeQuery", FakeTypeQuery),
+                                    (seobject, "logger", seobject.nulllogger)):
+            # seobject defines is_mls_enabled only once it has connected
+            patcher = mock.patch.object(target, name, value, create=True)
+            patcher.start()
+            self.addCleanup(patcher.stop)
+
+        self.parser = semanage_command.createCommandParser()
+
+    def tearDown(self):
+        semanage.semanage_disconnect(self.sh)
+        semanage.semanage_handle_destroy(self.sh)
+        semanage.semanage_set_root("/")
+        shutil.rmtree(self.root)
+
+    def semanage(self, *argv):
+        args = self.parser.parse_args(argv)
+        args.func(args)
+
+    def customized(self, kind):
+        return semanage_command.object_dict[kind]().customized()
+
+    def test_modify_without_type(self):
+        self.assertEqual(seobject.is_mls_enabled, 1)
+        for kind, (settype, key, extract) in RECORDS.items():
+            with self.subTest(kind=kind):
+                self.semanage(kind, "-a", "-N", *settype, "-r", "s0:c0", *key)
+                self.assertEqual(self.customized(kind), [extract % "s0:c0"])
+
+                # With -r alone, only the range changes.
+                self.semanage(kind, "-m", "-N", "-r", "s0:c1", *key)
+                self.assertEqual(self.customized(kind), [extract % "s0:c1"])
+
+                # With neither -t nor -r, there is nothing to change.
+                with self.assertRaises(ValueError):
+                    self.semanage(kind, "-m", "-N", *key)
+                self.assertEqual(self.customized(kind), [extract % "s0:c1"])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

