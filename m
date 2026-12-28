Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492096;
	b=N4qD/WBbfHfWjM82iAG20mKuVjRM3sd04YpfWCAnBXnMhozqHR7iSU9zA2dezE9+Spwq
	 nrHS0nuEKlYuo1DrtOXBgj76NWnuVRLK46q15U+NaEUOK1Y4SchAFSVKLG70x613KM660
	 V1852ajSKgll5u+dfm4ZiNnVEoMYcyT6t/RjJl9x0DJz4ar9ePiSAlHiDy6FDE3OXpVJp
	 WhYbk0z0pezn59NWy+ZRfUC9H3cNCcd55JC/aZX6N4l98hyUzR2MRZpaR1FlB8Tmlkpti
	 HpSVmKaG64sOhOtRgEtDecwK02OlNDwGhB8dhhWIdZZbbU5uBgvv3UVsbAbUBjhXMwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S7Ch7fDOJ7lNkZroQk5GqyL7atABGQGZ0PPUD2bEsR8=;
	b=bdLgcS2BlINegtQgZBy50sQyn9XsOxYT+N+Vm5Mxkamtlhe/d3uYEGbWYVhgD2kBzgJw
	 XrBt2+56WidIUma93HZQQIHxMt4lxamgdEI4ByDNdNvJvnbEinliSAkXOts+pEM7xS9do
	 ncPZrarQGpyBloo6ZEHhRIfaKzsr7+Xcm5Zy1ujwQu5q8AD+52qc9DQQSoD0FBeEaeRIQ
	 X2pqlTHC1y1Ew4iA+bZzsPiLmUmF0Fpp3DTdjkv+PkCbywJ/RQ9VC9+5Tzpx6yNBaMxKZ
	 vZHZumr91tjItzkjSIWkWcZKs0H0oWoh0AbfIvV0vIWsNDNXrQgmLQrakd1ezQUt2Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnlCul4W;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EF8606A335
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EF8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnlCul4W
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-954596b8e8cso609917285a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492095; x=1799096895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7Ch7fDOJ7lNkZroQk5GqyL7atABGQGZ0PPUD2bEsR8=;
        b=YnlCul4WcXLZJp1/nwNK54xRYIdOiE0Cu0VGu+ZaVHzztdT7zKVtv4HeTK7et+iIFm
         8ukNZmi6ElHo14PwE19Y/1GA2M2qpXlsJzVCuJFWyRtXw9BNIScAY805WUo4IqtmumtJ
         6ixE6QLX2L6ytzNqhAnRdFX5naI84+FCBMICYxz0+qid81JrflSy1ihqOj+FoLGuTdHR
         CyzciA6etXgZDpcZHXvfrF65Rajvk51NgZYO9RWwaamC2ZhFN5apFTj4M9iNnHQWECgV
         xDaZNZEOX+TMQ93IUfH4pcU76UdgTWtvGMC81iPWTN0FgHEMiHBLVD4/WvUqvFWrxOXS
         Euug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492095; x=1799096895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7Ch7fDOJ7lNkZroQk5GqyL7atABGQGZ0PPUD2bEsR8=;
        b=qoTw/BGQMOB+7iErYeOetClJ7PwIgxyKCwkZ2qEx7lv2SA81MCLUsWDsGBcPGG/H5a
         J2W7GaoCMjjTzVDFKtmZGcVbhwjKXFZcTH7AYFpp+g8Nc47AqHywP6PJRAqO/Uv2y7sI
         dT/b9ZMsQek9O7pfTVkmibZWlwpEzeDe5cPd6rSQSRzl8+TkhayA87MIr9P2D0rlESC1
         qdq/oqvLA0ozklhZuYf5r11hvDX6lLn1Y+aDKW4bdjOMOwPzMBxvbHh2IzzG4x6t6+IZ
         u04VPDrNUCplpuiOKlQb5CS76S/feq0f96DWwNWiHioBgzmanAzSN9LDL5XIbg0B1wO5
         eQaQ==
X-Gm-Message-State: AB4q+uFgRAjAw5Z7DLnsr+evypPuLbh6L9j3mIfu6RkLg2/e9vit7K3a
	M60Nw+y91f8ZOXPGjpD9063Zqrro/IujydEnGtiWxveG8htLv7/U7hbTfte7Dg8Z
X-Gm-Gg: AZFdTZeH6K3XR+8p6RV/Ap8WJjMFIrM1qrmoX3Kr8ut+zatdBrSaafJEXlVIJ5PbFBb
	OtvdHwZlTYbUNSO++2J9cIzggbQGfj+zOgsqEvfy56u6XWVHIPWn6yUONiVgqbYx+1QRXJANWY/
	L/JhpiYv0wBh0kCfo8pHd+x4Wxutqk9yyzNcdxeFNcPIwEy6NnAM7Alg3JflAhB25clyYu7tmMe
	L6dbAKL1ijBRPow8bP6it8DRCa5Co5wxEiKSthGGZE1ncdVv/9UVBoDd4/QDT2PiuubV8RrbPqo
	Keu44iNv8OMVIGSjANoZgEmQHvu1p29itQ7q+LYZKmnVaSZAMfb0kbu/GBpZZvY1/TTwCy0AUA1
	wmUEU4Zeqtr/BqgGrU6cjfc9c+6/j40HK/kvYb/GZ2Gvy6yJJ2G5iv4zDFX77B1o6VY0IAlD+kn
	h2oM7GQ13u6nGJh06onSNSw3OIfrrQOAzqRkoNzJGjUm3FrXe7Ak3BBO+cOJYHTtwLp9keEGKC6
	fIzpM92+z9AST2okvzFYMcKEFu0j78lSHUjbSUyWlmj7nOa4/pNZ/YzsofgyX55jlWQg8Bkodft
	WAaIZAf/oVqx+UWalOGR0IJThCgR4iO8idVLkFn8QT6xpriL/kStLRkuZcwdVdYtezT3ZsIbu6U
	yd02mFQAGt3KI2NlThEaDJ4GUDYaTCFWAW+JQlBNfaCkozKonrj3kAiKzk9bUXjL0vodMBVDvFT
	8bzMNerQ/oE3720+bLWFPH6ZGp+O+XPnW1ofISJYhvZ/xWq3eoV1ZM3Oqvq//p0ZANg1z+
X-Received: by 2002:a05:620a:a78d:b0:951:ff81:1d96 with SMTP id af79cd13be357-9562d089ecemr2580971785a.72.1798492094768;
        Mon, 28 Dec 2026 13:08:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:14 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 108/423] python/semanage: do not take "-d" in a path for a deletion on import
Date: Mon, 28 Dec 2026 16:00:59 -0500
Message-ID: <20261228210648.3758819-108-stephen.smalley.work@gmail.com>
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

semanage import commits the lines that delete in a first transaction
and applies the other lines after it.  It takes every line that has
"-d" or "-D" anywhere in it for one that deletes, so that a record
with that text in a path or in a name is applied before the lines in
front of it.  With these two lines, as semanage export writes them,

    fcontext -a -f a -t var_t -s system_u -r 's0' '/srv(/.*)?'
    fcontext -a -f a -t postgresql_db_t -s system_u -r 's0' '/srv/pg-data(/.*)?'

the import adds the rule for /srv/pg-data first and exits with status
0.  Of the local rules that match a path, the one that was added last
gives the label, so that a lookup of a file under /srv/pg-data now
returns var_t.

A login mapping with such a name fails the import when its SELinux
user is added by the same import:

    login -a -s web_u -r 's0' www-data
    user -a -L s0 -r s0 -R 'staff_r' web_u

The mapping is committed alone in the first transaction, where
libsemanage rejects it with "selinux user web_u does not exist".

The test on the text of the line came with the two transactions, in
commit abaf812c3877 ("python: Split "semanage import" into two
transactions").

Parse a line that has the text, and apply it with the first
transaction only if the text is the option: -d or --delete, -D or
--deleteall, and -d or --disable of a module, which has been applied
there since that commit.  A line without the text is handled as
before.

The new test imports such lines into a private policy store and looks
at the local file context rules, the login mappings and the disabled
modules after each commit.

Not changed: an option letter that is combined with another one, as in
"fcontext -Nd", is not seen as the option, and the line is still
applied in the second transaction.  So is module -r.

Reference: ANT-2026-S7LA944H
Fixes: abaf812c3877 ("python: Split "semanage import" into two transactions")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile                 |   1 +
 python/semanage/semanage                 |   8 +
 python/semanage/test-import-deletions.py | 258 +++++++++++++++++++++++
 3 files changed, 267 insertions(+)
 create mode 100755 python/semanage/test-import-deletions.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index 6b5895ed739e..fdb2eaba0bbe 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -37,6 +37,7 @@ test:
 	@$(PYTHON) test-login-import.py
 	@$(PYTHON) test-boolean-import.py
 	@$(PYTHON) test-boolean-store.py
+	@$(PYTHON) test-import-deletions.py
 	@$(PYTHON) test-port-zero.py
 	@$(PYTHON) test-semanage.py -a
 clean:
diff --git a/python/semanage/semanage b/python/semanage/semanage
index cc597dd33303..47964f7b20ed 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -849,10 +849,18 @@ def handleImport(args):
     commands = []
     # separate commands for deletion from the rest so they can be
     # applied in a separate transaction
+    commandParser = createCommandParser(importing=True)
     for l in sys.stdin.readlines():
         if len(l.strip()) == 0:
             continue
+        deletion = False
         if "-d" in l or "-D" in l:
+            # The text can also be a part of a name or of a path, as in
+            # '/srv/pg-data(/.*)?': only the parsed command tells whether
+            # it is the option (-d is --disable for a module).
+            cmd = commandParser.parse_args(mkargv(l))
+            deletion = cmd.action in ("delete", "deleteall") or getattr(cmd, "action_disable", None)
+        if deletion:
             deleteCommands.append(l)
         else:
             commands.append(l)
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
new file mode 100755
index 000000000000..0c1643ea06ec
--- /dev/null
+++ b/python/semanage/test-import-deletions.py
@@ -0,0 +1,258 @@
+#!/usr/bin/python3
+#
+# Run semanage import against a private, throw-away policy store and check
+# which lines it applies first, in a transaction of their own: the lines
+# that delete, and not a line that only has "-d" in a path or in a name.
+# This needs neither root nor an SELinux enabled system, only the semanage
+# bindings and seobject importable.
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
+import semanage
+
+# seobject imports sepolicy (which requires setools) at module level. Provide
+# empty placeholders when they are not available, e.g. in CI; the few
+# attributes used here are replaced for each test anyway.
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
+(role user_r)
+(roletype user_r test_t)
+(roletype object_r test_t)
+(roletype object_r test_data_t)
+(type test_t)
+(type test_data_t)
+(sidcontext security (system_u object_r test_t ((s0) (s0))))
+(class test_class (test_perm))
+(classorder (test_class))
+(allow test_t self (test_class (test_perm)))
+"""
+
+MODULE_CIL = b"""
+(type test_module_t)
+"""
+
+STORE = "store"
+MODULE = "test_module"
+
+# Local file context rules are matched last to first: where two of them
+# match a path, the one that was added later gives the label.
+SRV = "fcontext -a -f a -t test_t -r 's0' '/srv(/.*)?'\n"
+SRV_DATA = "fcontext -a -f a -t test_data_t -r 's0' '/srv/pg-data(/.*)?'\n"
+SRV_UPPER = "fcontext -a -f a -t test_data_t -r 's0' '/srv/pg-Data(/.*)?'\n"
+OPT = "fcontext -a -f a -t test_t -r 's0' '/opt(/.*)?'\n"
+
+
+class ImportDeletionsTests(unittest.TestCase):
+
+    # libsemanage computes its paths once per process, so the tests share
+    # one root and each gets a new store.
+    @classmethod
+    def setUpClass(cls):
+        cls.root = tempfile.mkdtemp(prefix="semanage-import-test-")
+        os.makedirs(os.path.join(cls.root, "etc", "selinux"))
+        with open(os.path.join(cls.root, "etc", "selinux", "semanage.conf"), "w") as f:
+            f.write("disable-genhomedircon = true\n")
+            f.write("[sefcontext_compile]\n")
+            f.write("path = /bin/true\n")
+            f.write("args = $@\n")
+            f.write("[end]\n")
+        semanage.semanage_set_root(cls.root)
+
+    @classmethod
+    def tearDownClass(cls):
+        semanage.semanage_set_root("/")
+        shutil.rmtree(cls.root)
+
+    def setUp(self):
+        for name in (STORE, "final", "subs"):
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
+        self.sh = semanage.semanage_handle_create()
+        self.assertIsNotNone(self.sh)
+        self.addCleanup(semanage.semanage_handle_destroy, self.sh)
+        semanage.semanage_set_create_store(self.sh, 1)
+        semanage.semanage_set_reload(self.sh, 0)
+        # Do not spawn setfiles to validate the file contexts: the one of
+        # the host may not match the libsepol this test runs with.
+        semanage.semanage_set_check_contexts(self.sh, 0)
+        semanage.semanage_set_store_root(self.sh, "")
+        semanage.semanage_select_store(self.sh, STORE, semanage.SEMANAGE_CON_DIRECT)
+        self.assertGreaterEqual(semanage.semanage_connect(self.sh), 0)
+        self.addCleanup(semanage.semanage_disconnect, self.sh)
+
+        # Build the policy of the new store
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
+        # Answer for the policy of the test store what seobject and the
+        # command ask sepolicy about the running one, and keep the file
+        # context equivalences, the accounts, the login mappings and the
+        # audit bindings of this system out of it.
+        subs = os.path.join(self.root, "subs")
+        os.mkdir(subs)
+        types_of = [{"types": ["test_t", "test_data_t"]}]
+        audit = types.SimpleNamespace(
+            audit_encode_nv_string=lambda name, value, size: "%s=%s" % (name, value))
+        for target, name, value in (
+                (seobject.semanageRecords, "__init__", init),
+                (seobject, "is_mls_enabled", 1),
+                (seobject, "untranslate", lambda level: level),
+                (seobject, "audit", audit),
+                (seobject.sepolicy, "ATTRIBUTE", "attribute"),
+                (seobject.sepolicy, "info", lambda setype, name: iter(types_of)),
+                (seobject.sepolicy, "get_real_type_name", lambda name: name),
+                (seobject.sepolicy, "get_all_roles", lambda: ["user_r"]),
+                (seobject.selinux, "selinux_file_context_subs_path",
+                 lambda: os.path.join(subs, "file_contexts.subs")),
+                (seobject.selinux, "selinux_file_context_subs_dist_path",
+                 lambda: os.path.join(subs, "file_contexts.subs_dist")),
+                (seobject.selinux, "getseuserbyname", mock.Mock(side_effect=OSError)),
+                (seobject.pwd, "getpwnam", mock.Mock())):
+            patch = mock.patch.object(target, name, value, create=True)
+            patch.start()
+            self.addCleanup(patch.stop)
+        self.addCleanup(setattr, seobject.semanageRecords, "transaction", False)
+
+    def specs(self):
+        # The local file context rules, in the order of file_contexts.local
+        rc, fcontexts = semanage.semanage_fcontext_list_local(self.sh)
+        self.assertGreaterEqual(rc, 0)
+        return [semanage.semanage_fcontext_get_expr(fcontext) for fcontext in fcontexts]
+
+    def logins(self):
+        return {name: login[0] for name, login in seobject.loginRecords().get_all(True).items()}
+
+    def disabled(self):
+        return [module[0] for module in seobject.moduleRecords().get_all() if not module[1]]
+
+    def do_import(self, lines, look):
+        # Returns what look() finds after each commit of the import
+        seen = []
+        finish = seobject.semanageRecords.finish
+
+        def finish_and_look(records):
+            finish(records)
+            seen.append(look())
+
+        args = types.SimpleNamespace(noreload=True)
+        with mock.patch.object(sys, "stdin", io.StringIO(lines)), \
+                mock.patch.object(seobject.semanageRecords, "finish", finish_and_look):
+            command.handleImport(args)
+        return seen
+
+    def test_path_with_option_text(self):
+        # "-d" and "-D" are parts of these paths, nothing is deleted
+        seen = self.do_import(SRV + SRV_DATA + SRV_UPPER + OPT, self.specs)
+        self.assertEqual(seen, [["/srv(/.*)?", "/srv/pg-data(/.*)?", "/srv/pg-Data(/.*)?", "/opt(/.*)?"]])
+
+    def test_export_import(self):
+        specs = ["/srv(/.*)?", "/srv/pg-data(/.*)?"]
+        self.assertEqual(self.do_import(SRV + SRV_DATA, self.specs), [specs])
+        # What semanage export writes for the file contexts
+        lines = ["fcontext -D\n"]
+        lines += ["fcontext %s\n" % line for line in seobject.fcontextRecords().customized()]
+        self.assertEqual(len(lines), 3)
+        self.assertEqual(self.do_import("".join(lines), self.specs), [[], specs])
+
+    def test_name_with_option_text(self):
+        # The login is mapped to a user that the same transaction adds,
+        # in the order of semanage export
+        lines = ("login -a -s test_u -r 's0' www-data\n"
+                 "user -a -L s0 -r s0 -R 'user_r' test_u\n")
+        self.assertEqual(self.do_import(lines, self.logins), [{"www-data": "test_u"}])
+        seen = self.do_import("login -D\nuser -D\n" + lines, self.logins)
+        self.assertEqual(seen, [{}, {"www-data": "test_u"}])
+
+    def test_delete(self):
+        self.assertEqual(self.do_import(SRV + OPT, self.specs), [["/srv(/.*)?", "/opt(/.*)?"]])
+        # A rule is removed first and then added again, behind the others
+        seen = self.do_import(SRV + "fcontext -d -f a '/srv(/.*)?'\n", self.specs)
+        self.assertEqual(seen, [["/opt(/.*)?"], ["/opt(/.*)?", "/srv(/.*)?"]])
+        seen = self.do_import(OPT + "fcontext --delete -f a '/opt(/.*)?'\n", self.specs)
+        self.assertEqual(seen, [["/srv(/.*)?"], ["/srv(/.*)?", "/opt(/.*)?"]])
+
+    def test_deleteall(self):
+        self.assertEqual(self.do_import(SRV, self.specs), [["/srv(/.*)?"]])
+        seen = self.do_import(OPT + "fcontext -D\n", self.specs)
+        self.assertEqual(seen, [[], ["/opt(/.*)?"]])
+        seen = self.do_import(SRV + "fcontext --deleteall\n", self.specs)
+        self.assertEqual(seen, [[], ["/srv(/.*)?"]])
+
+    def test_module_disable(self):
+        # -d of a module disables it, in the first transaction as well
+        seen = self.do_import(SRV + "module -d %s\n" % MODULE, self.disabled)
+        self.assertEqual(seen, [[MODULE], [MODULE]])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

