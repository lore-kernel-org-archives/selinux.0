Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492097;
	b=TV6gtbbVtcxnNoAJH2GezvmoOg01tjRX+FF1dKKnktLlPltiPst0eA1+N7lG6zizA6B5
	 4pZzre3r3cc6+hw2QJ9iUSB2QbZ2pDVu/bOZkV8esaHY670A0yjtOSZZkwAshKFLBf8FU
	 v2NuKGooUXuwQUjIYvJ54O+PMum9Nk5ceDyNJxKEyXGXwXyhw6kz2qz+i/kvp+2KtaEnE
	 vBYn3PSWxULwOfdOTpXWIEzb0b5wXicC++7mUUg0TrHbxZijNKUoDQ51pROkJTS+ai+Zq
	 OAragQwiG+t5VbBQNIKXUDuJRxymeFFE00C0cE4YyYYBcL2o6goUhcopGSEkLpCYE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GXtcIPpJVTVlqyf4pSi0mG6Dn5O/ikK4URM3vQXybOg=;
	b=t6Iyx/vjHYRWsnaEWcBt1L8iYbuy6QtT6ECGxmBXv5P5tdr/9cySKbJ74DNkEZNSjrV/
	 f8kKm+Q6ixnmXstupkEnvgUUre7BkhtSE+JAJBiu4/YcQR9+zEIlE0Wnmd3eyoe/k8EhN
	 h31V7NaEPETvBj7UdVzJEHz/Esd1SGQEiEgxk6q6VCNZB1H1gcYVWhUdhd9rMAMuM0nlo
	 +jJmx0tirncXmWtJ8CFlZXMPFIfnosNcFTN1+7jSx1nvPirpIVQFHDoQM9ZcT4jXyuJsj
	 7+kHMSFrZaKVdOZACqSMLcsPBSZX5vXUZEi1e7MQ04FHELpf80PU2vEdyDH8sn2iwZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4T0FMRX;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A73F606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A73F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4T0FMRX
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9528b562a48so671783085a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492095; x=1799096895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXtcIPpJVTVlqyf4pSi0mG6Dn5O/ikK4URM3vQXybOg=;
        b=W4T0FMRXSLTQWCBLPzDX7y8Rl9t3xx42QZ32IBHBNu3OuAfJovMK6tigVEx02TZviJ
         3AEfTedGaeALs9f0dk10pS5ZqfZTpSYfogo9SFOXWHsRFSK2BNzP8NKxJ8vlQC06jD1I
         d3dHsPNduG/5qDsvIZw2+R4xyFnpE8teLQSpru2t8K+896VasZ0/tCm6xn6EcyDbK5Io
         nfJhdahKUOkTjC6ck1Ud0lcMedbGsF59/N5ivMTDgbjoW3/LAmqmYg8TqYtfjNuepM3u
         IHR8JICP2etRzcfqvKzCuoOmYaNRMb56ukm2+uMLDA+vMhc7cbzIvwiF5t7H11BA89r4
         qBew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492095; x=1799096895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXtcIPpJVTVlqyf4pSi0mG6Dn5O/ikK4URM3vQXybOg=;
        b=Hf0C4YDXZeoE5nUk8gxe24gxmm4Jt6XFgl5H+m61KwZGM9XsjRZPC/rJez0ezbIvvP
         uV3fhFSwhPZhJcn3rp7B4B0hRNnYi4r3oheCjT6WUSI+ImSFPN+RaLUX/NCRLBAjJ7Jf
         9R1YOZj69rgmF/DlY0SMkhbuWth0Xxhxe46jULxLx4zFcuU8LBZ79sVHWR1uNqLefsol
         sP49jrKPdmNqFxGTeY/K0A/s3lDrtMfqf3lDnekSiwo1GN+NaLpA+7JHJSirrL62RuU7
         c5I7t+9VnVC3U0NIC9+I/Nf9ByOlmlmc+xjPCYTrWBM/asXeAsKr7jVQLB6C/P/ciYW7
         UMTg==
X-Gm-Message-State: AB4q+uH6s1y1ZvllD4QOWe530bKzGmNRVh19epjz/Z3vO7nArrcHxrhn
	c+dOYvbUn/MaSfxbFpc3NjpNU3oYAUSWmhH1+htGntJGlza24mcdNiUrv1DUcGnY
X-Gm-Gg: AZFdTZcVu9pKtKtKvafoaXsIqBzykNjR4kPrBmu2AtHVULqhJTeF7yz6ws7J18OdvNX
	n3nWaYx1g5Ni5GWH+aN8IyPBW6no3GKssNRyDIphC6+Dgx9WnXLJ8Er8pPwYrOAWfcExoxbcYOI
	w42Nc5/BmSdWpBjaV5cFN6+axkp1nWALjFDKH/3x9/J3dcLlqhrZ8J3amglmahvvrV6KbIB+MMo
	ZMRML/t6WXOrsmHx1/Awoe/r85zrvmMbHZyaRZF8mZO0HGFbVh/i6Qsi077VAAshWgPpVHNZ4mm
	N7KpSFz15PkLlM1KCtCSawpNRDFJGkLP45CDao0F597QYWJjdthhtZdWUG8R7rsH6fYPB8bNFzH
	6xgN9+ENkcmwAflFARBQ+UXE8HVaU6w0HU+ad3gPW4VSolbUJpLWjb/eSZBVMOoY0wwL7UaSk2b
	PeV6KG50Kn7HF9rfk6rB80eD0Lw6E59La92UYERjmCRqhXoR27QQxIRv7x2G6/zL7zfOflJsLB/
	TgFcLHkaC0n0cbSD9BakU2iRC1ChJKkgN1Yrv9BUH480yMhvHdW8vPdvhLzt71aXCFvSjQBMt1h
	nNetPtM9LS5afRvwZC9yEK7f6Kiuh6kGO+LLPX7VjmO8umvAk70AbiZWHHpjLjtHFgRU/WpYINe
	/WNweAxg+gypQpLqGkc5h16ytzPoWPP7m5TcBNage3qU6uiIAZns11139xk9oaROJ70+hgAqXBZ
	MNKHgGjzYYEzJvGlzUUAqFrFyD9SHR8fgrM4vWjkFCUFIHbXxoQB2KLqv2eX7LkO1CpL1Z
X-Received: by 2002:a05:620a:408b:b0:949:7bb1:ac5d with SMTP id af79cd13be357-9562b93e290mr3871872985a.38.1798492095320;
        Mon, 28 Dec 2026 13:08:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 109/423] semanage: import: put back what was deleted when the import fails
Date: Mon, 28 Dec 2026 16:01:00 -0500
Message-ID: <20261228210648.3758819-109-stephen.smalley.work@gmail.com>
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

When "semanage import" fails at one of its lines, the local
customizations that the file told it to delete stay deleted.  The
output of "semanage export" starts with a -D line for every kind of
record, so one line that fails or cannot be parsed, as in

    login -D
    user -D
    port -D
    login -a -s staff_u -r 's0' admin
    port -a -t nosuch_t -p tcp 8090

ends with exit status 1 and no local logins, users and ports any
more; the logins get the default mapping of the policy.

Since commit abaf812c3877 ("python: Split "semanage import" into two
transactions") the lines that delete are committed before the others
are applied, and the first of those that fails ends the program.
Going back to one transaction is not what this does: within a
transaction the records are still looked up as they were committed,
which is what that commit was for.

Parse every line before anything is changed, so that a line that
cannot be parsed, or that selects a store, ends the import while the
store is as it was.  Then take what "semanage export" would write for
the kinds of records that have a deletion among the lines, and if the
import fails later, give up its transaction and add again, in a new
one, the lines that are no longer there.  A line that cannot be added
is tried again as long as others can be, and what is left is listed:

    The import failed: restoring the local customizations that it has deleted
    These local customizations could not be restored:
    login -a -s staff_u -r 's0' admin

The exit status is that of the failure.  An import that is
interrupted from the keyboard is treated in the same way and still
ends with 0.

A file context equivalence is written when its line is run and not
with the transaction; one that a failed import removed is put back as
well, also when the first transaction is the one that fails.

The changes of the transaction that is given up are logged as failed.
The manual pages said that the file is applied in a single
transaction; they now say what is done.

Not changed: the deletions are still committed first, so the store is
without the deleted customizations until the rest is committed or
they are put back.  A line whose options do not fit its action is
only refused when it is run.  Nothing is put back when the program is
killed.

Reference: ANT-2026-49H34DDB
Fixes: abaf812c3877 ("python: Split "semanage import" into two transactions")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/semanage                 |  99 ++++++++++++++++----
 python/semanage/semanage-export.8        |   2 +-
 python/semanage/semanage-import.8        |   4 +-
 python/semanage/seobject.py              |  10 ++
 python/semanage/test-boolean-import.py   |  12 +++
 python/semanage/test-import-deletions.py | 113 ++++++++++++++++++++++-
 6 files changed, 220 insertions(+), 20 deletions(-)

diff --git a/python/semanage/semanage b/python/semanage/semanage
index 47964f7b20ed..243db272fb84 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -24,6 +24,8 @@
 #
 
 import argparse
+import contextlib
+import io
 import os
 import re
 import seobject
@@ -771,14 +773,24 @@ def setupDontauditParser(subparsers):
     dontauditParser.set_defaults(func=handleDontaudit)
 
 
+manageditems = ["boolean", "login", "interface", "user", "port", "node", "fcontext", "module", "ibendport", "ibpkey", "permissive"]
+
+
+def customizations(args, items=manageditems):
+    # The lines of semanage export that add the local customizations
+    lines = []
+    for i in items:
+        OBJECT = object_dict[i](args)
+        for c in OBJECT.customized():
+            lines.append("%s %s" % (i, str(c)))
+    return lines
+
+
 def handleExport(args):
-    manageditems = ["boolean", "login", "interface", "user", "port", "node", "fcontext", "module", "ibendport", "ibpkey", "permissive"]
     for i in manageditems:
         print("%s -D" % i)
-    for i in manageditems:
-        OBJECT = object_dict[i](args)
-        for c in OBJECT.customized():
-            print("%s %s" % (i, str(c)))
+    for l in customizations(args):
+        print(l)
 
     sys.exit(0)
 
@@ -843,7 +855,6 @@ def mkargv(line):
 
 def handleImport(args):
     trans = seobject.semanageRecords(args)
-    trans.start()
 
     deleteCommands = []
     commands = []
@@ -853,19 +864,32 @@ def handleImport(args):
     for l in sys.stdin.readlines():
         if len(l.strip()) == 0:
             continue
-        deletion = False
-        if "-d" in l or "-D" in l:
-            # The text can also be a part of a name or of a path, as in
-            # '/srv/pg-data(/.*)?': only the parsed command tells whether
-            # it is the option (-d is --disable for a module).
-            cmd = commandParser.parse_args(mkargv(l))
-            deletion = cmd.action in ("delete", "deleteall") or getattr(cmd, "action_disable", None)
-        if deletion:
+        # Every line is parsed before anything is changed: one that cannot
+        # be parsed ends the import here. Only the parsed command tells
+        # whether "-d" or "-D" is the option, as the text can also be a
+        # part of a name or of a path, as in '/srv/pg-data(/.*)?' (and -d
+        # is --disable for a module).
+        cmd = commandParser.parse_args(mkargv(l))
+        if hasattr(cmd, "store"):
+            commandParser.error(_("Select the policy store on the import command, not in an import record"))
+        if getattr(cmd, "action", None) in ("delete", "deleteall") or getattr(cmd, "action_disable", None):
             deleteCommands.append(l)
         else:
             commands.append(l)
 
-    if deleteCommands:
+    trans.start()
+
+    if not deleteCommands:
+        importHelper(commands)
+        trans.finish()
+        return
+
+    # The deletions are committed before the rest is applied. If the
+    # import fails after that, what they removed is put back: take the
+    # customizations of the kinds of records that have a deletion.
+    kinds = [i for i in manageditems if any(mkargv(l)[0] == i for l in deleteCommands)]
+    before = customizations(args, kinds)
+    try:
         importHelper(deleteCommands)
         trans.finish()
         trans.start()
@@ -875,8 +899,49 @@ def handleImport(args):
         if seobject.booleanRecords.reset_pending:
             seobject.booleanRecords(args).reset_deleted()
 
-    importHelper(commands)
-    trans.finish()
+        importHelper(commands)
+        trans.finish()
+    except (SystemExit, ValueError, OSError, KeyboardInterrupt):
+        restoreDeleted(trans, args, kinds, before)
+        raise
+
+
+def restoreDeleted(trans, args, kinds, before):
+    # Add the customizations again that a failed import has removed
+    if seobject.semanageRecords.transaction:
+        trans.abort()
+    seobject.booleanRecords.reset_pending = []
+    left = set(customizations(args, kinds))
+    lines = [l for l in before if l not in left]
+    if not lines:
+        return
+    sys.stderr.write(_("The import failed: restoring the local customizations that it has deleted\n"))
+
+    # A line can need what another one adds, so the lines that fail are
+    # tried again as long as others succeed.
+    while lines:
+        failed = []
+        trans.start()
+        # The messages of the commands are those of the restoring
+        with contextlib.redirect_stdout(io.StringIO()):
+            for l in lines:
+                try:
+                    cmd = createCommandParser(importing=True).parse_args(mkargv(l))
+                    cmd.func(cmd)
+                except (ValueError, OSError, SystemExit):
+                    failed.append(l)
+        try:
+            trans.finish()
+        except (ValueError, OSError):
+            failed = lines
+        if len(failed) == len(lines):
+            break
+        lines = failed
+
+    if lines:
+        sys.stderr.write(_("These local customizations could not be restored:\n"))
+        for l in lines:
+            sys.stderr.write(l + "\n")
 
 
 def importHelper(commands):
diff --git a/python/semanage/semanage-export.8 b/python/semanage/semanage-export.8
index 5198479306df..4f0b1b444f23 100644
--- a/python/semanage/semanage-export.8
+++ b/python/semanage/semanage-export.8
@@ -15,7 +15,7 @@ can be used to extract the SELinux modifications from one machine and apply them
 .B semanage export
 start with
 .I <command> -D
-for all semanage sub-commands. You can put a whole group of semanage commands within a file and apply them to a machine in a single transaction.
+for all semanage sub-commands. You can put a whole group of semanage commands within a file and apply them to a machine with one command.
 
 .SH "OPTIONS"
 .TP
diff --git a/python/semanage/semanage-import.8 b/python/semanage/semanage-import.8
index 041e9ab052fb..ebcc1dc78313 100644
--- a/python/semanage/semanage-import.8
+++ b/python/semanage/semanage-import.8
@@ -15,7 +15,9 @@ can be used to extract the SELinux modifications from one machine and apply them
 .B semanage export
 start with
 .I <command> -D
-for all semanage sub-commands. You can put a whole group of semanage commands within a file and apply them to a machine in a single transaction.
+for all semanage sub-commands. You can put a whole group of semanage commands within a file and apply them to a machine with one command.
+
+Every line of the file is parsed before anything is changed. The lines that delete are then applied in a first transaction and the other lines in a second one. If the import fails after the first transaction, the local customizations that it has deleted are added again, and those that cannot be added again are listed.
 
 .SH "OPTIONS"
 .TP
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index c7f3b5aeed52..96f59969dc9b 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -348,6 +348,16 @@ class semanageRecords:
         semanageRecords.transaction = False
         self.commit()
 
+    # Give up the transaction in progress: nothing of it is committed.
+    def abort(self):
+        if not semanageRecords.transaction:
+            raise ValueError(_("Semanage transaction not in progress"))
+        semanageRecords.transaction = False
+        self.mylog.commit(0)
+        # libsemanage drops the transaction of a handle that disconnects
+        if semanage_disconnect(self.sh) < 0 or semanage_connect(self.sh) < 0:
+            raise ValueError(_("Could not abandon semanage transaction"))
+
 
 class moduleRecords(semanageRecords):
 
diff --git a/python/semanage/test-boolean-import.py b/python/semanage/test-boolean-import.py
index 0e9fd6be32e8..c3b2443570d0 100755
--- a/python/semanage/test-boolean-import.py
+++ b/python/semanage/test-boolean-import.py
@@ -251,6 +251,18 @@ class BooleanImportTests(unittest.TestCase):
         self.assertEqual(self.customized(), {"test_on": 0})
         self.assertEqual([values["test_on"] for values in seen], [0, 0])
 
+    def test_import_fails(self):
+        # The customization that the import has removed is there again
+        self.customize("test_off", "on")
+        with mock.patch.object(sys, "stderr", io.StringIO()) as stderr, \
+                self.assertRaises(SystemExit) as cm:
+            self.do_import("boolean -D\nboolean -m -1 test_other\nboolean -m -1 nosuch_bool\n")
+        self.assertEqual(cm.exception.code, 1)
+        self.assertIn("restoring the local customizations", stderr.getvalue())
+        self.assertEqual(self.customized(), {"test_off": 1})
+        self.assertEqual(self.active("test_off"), 1)
+        self.assertDefault("test_other")
+
     def test_import_other(self):
         self.customize("test_off", "on")
         self.do_import("boolean -D\nboolean -m -1 test_other\n")
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 0c1643ea06ec..a8a8cae4a39f 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -2,7 +2,8 @@
 #
 # Run semanage import against a private, throw-away policy store and check
 # which lines it applies first, in a transaction of their own: the lines
-# that delete, and not a line that only has "-d" in a path or in a name.
+# that delete, and not a line that only has "-d" in a path or in a name;
+# and that an import which fails leaves the customizations as they were.
 # This needs neither root nor an SELinux enabled system, only the semanage
 # bindings and seobject importable.
 
@@ -210,6 +211,116 @@ class ImportDeletionsTests(unittest.TestCase):
             command.handleImport(args)
         return seen
 
+    def fail_import(self, lines):
+        # Returns the commits of an import that fails, its exit status and
+        # what it writes to standard error
+        commits = []
+        finish = seobject.semanageRecords.finish
+
+        def finish_and_count(records):
+            finish(records)
+            commits.append(1)
+
+        args = types.SimpleNamespace(noreload=True)
+        stderr = io.StringIO()
+        with mock.patch.object(sys, "stdin", io.StringIO(lines)), \
+                mock.patch.object(sys, "stderr", stderr), \
+                mock.patch.object(sys, "stdout", io.StringIO()), \
+                mock.patch.object(seobject.semanageRecords, "finish", finish_and_count), \
+                self.assertRaises(SystemExit) as cm:
+            command.handleImport(args)
+        return len(commits), cm.exception.code, stderr.getvalue()
+
+    def customize(self):
+        # Customizations of several kinds, and what semanage export writes
+        lines = (SRV + OPT +
+                 "fcontext -a -e /srv /mnt/srv\n"
+                 "login -a -s test_u -r 's0' www-data\n"
+                 "user -a -L s0 -r s0 -R 'user_r' test_u\n"
+                 "port -a -t test_t -r 's0' -p tcp 8088\n"
+                 "module -d %s\n" % MODULE)
+        self.do_import(lines, self.specs)
+        exported = command.customizations(types.SimpleNamespace(noreload=True))
+        self.assertEqual(len(exported), 7)
+        return exported
+
+    def test_failed_import_restores(self):
+        exported = self.customize()
+        args = types.SimpleNamespace(noreload=True)
+        deleteall = "".join("%s -D\n" % kind for kind in command.manageditems)
+
+        # A line of the second transaction fails, after lines that work
+        lines = deleteall + OPT + "port -a -t test_t -r 's0' -p tcp 8089\n" + \
+            "port -a -t nosuch_t -r 's0' -p tcp 8090\n" + SRV
+        commits, code, stderr = self.fail_import(lines)
+        self.assertEqual(code, 1)
+        self.assertIn("nosuch_t", stderr)
+        self.assertIn("restoring the local customizations", stderr)
+        self.assertNotIn("could not be restored", stderr)
+        # the deletions, and what puts back all that they removed
+        self.assertEqual(commits, 2)
+        self.assertEqual(sorted(command.customizations(args)), sorted(exported))
+        self.assertEqual(self.logins(), {"www-data": "test_u"})
+        self.assertEqual(self.disabled(), [MODULE])
+
+        # Only what was removed is added again, behind what was kept
+        commits, code, stderr = self.fail_import(
+            "fcontext -d -f a '/srv(/.*)?'\nport -D\nport -a -t nosuch_t -r 's0' -p tcp 8090\n")
+        self.assertEqual((commits, code), (2, 1))
+        self.assertEqual(self.specs(), ["/opt(/.*)?", "/srv(/.*)?"])
+        self.assertEqual(sorted(command.customizations(args)), sorted(exported))
+
+        # A line that lacks an option is only refused when it is run
+        commits, code, stderr = self.fail_import(
+            "login -D\nuser -D\n" + OPT + "port -a -t test_t -p tcp\n")
+        self.assertEqual((commits, code), (2, 2))
+        self.assertEqual(sorted(command.customizations(args)), sorted(exported))
+        self.assertEqual(self.logins(), {"www-data": "test_u"})
+
+        # An import that is interrupted, at the first port that it adds
+        add = seobject.portRecords.add
+        calls = []
+
+        def interrupted_add(records, *arguments):
+            calls.append(arguments)
+            if len(calls) == 1:
+                raise KeyboardInterrupt
+            return add(records, *arguments)
+
+        with mock.patch.object(seobject.portRecords, "add", interrupted_add):
+            commits, code, stderr = self.fail_import(
+                deleteall + OPT + "port -a -t test_t -r 's0' -p tcp 8089\n")
+        self.assertEqual((commits, code), (2, 0))
+        self.assertEqual(sorted(command.customizations(args)), sorted(exported))
+
+        # The import of what was exported still works afterwards
+        seen = self.do_import(deleteall + "".join(line + "\n" for line in exported), self.logins)
+        self.assertEqual(seen, [{}, {"www-data": "test_u"}])
+        self.assertEqual(sorted(command.customizations(args)), sorted(exported))
+
+    def test_failed_deletion_changes_nothing(self):
+        exported = self.customize()
+        args = types.SimpleNamespace(noreload=True)
+        # The first transaction fails: nothing is committed, and the
+        # equivalence, which is not part of the transaction, is put back
+        commits, code, stderr = self.fail_import(
+            "fcontext -D\nport -d -p tcp 8089\n" + OPT)
+        self.assertEqual((commits, code), (1, 1))
+        self.assertIn("restoring the local customizations", stderr)
+        self.assertEqual(sorted(command.customizations(args)), sorted(exported))
+
+    def test_line_that_cannot_be_parsed(self):
+        exported = self.customize()
+        args = types.SimpleNamespace(noreload=True)
+        for line in ("fcontext --nosuchoption\n", "nosuchobject -a x\n",
+                     "port -a -t test_t -p tcp 8089 -S other\n"):
+            with self.subTest(line=line):
+                commits, code, stderr = self.fail_import(
+                    "fcontext -D\nlogin -D\n" + OPT + line + SRV)
+                self.assertEqual((commits, code), (0, 2))
+                self.assertNotIn("restoring", stderr)
+                self.assertEqual(sorted(command.customizations(args)), sorted(exported))
+
     def test_path_with_option_text(self):
         # "-d" and "-D" are parts of these paths, nothing is deleted
         seen = self.do_import(SRV + SRV_DATA + SRV_UPPER + OPT, self.specs)
-- 
2.56.1

