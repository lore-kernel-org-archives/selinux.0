Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660233;
	b=kwhp+3DUvXS7OLlPUPaFHzHt9NCTf+uHObmETyyHmMFeoMZOCkIGqXvJm7RLUvf3Np9Q
	 ZXZ6wRMpI2/0V8HH/sx/N3qf7WO8zuFgGKMKWkB+VZUVG3OkIzp0vIspZqGRBjRfv+Ac5
	 dnYAdEHXpV5JVyR1boAKNZOFs6YpgPCTWabWSDZqt2q6ffGx/KdLoan7WG7Z6dj84egLL
	 8KvA5oJebwxv/a8iy5CrHvgEuf9gcCE7Ar5OshzHM/id8YOKjOOBaIS7agEhMSdswuAlu
	 guojC+vfe9FbbIp8BLobsV9uVMdI0n9vaQVIQKSOrmcWkta2U4yvJU5sH5IDkKCHwhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CKp5mKb6iDUKNrLKcKbNjBDfxEph0jsf4DUXTSTuXek=;
	b=UhcK3fDQlYkynYEIuBgusCRVstW0EPErYcLy5pl9L6vdfLuTWuYSRcVuoqqXhYDIMmeF
	 h/GVtYEAfdvztaaJdeo/DKMDKLr3R2vitXf0tZtHpEQpwZb/R/WignnBUn6I9XCOVwt1E
	 TYGOnyFfYPm43tJl5TxZWOKAxYSWV3AvrbgtU7OXsnlZkj6rzSnllhNzy/DA06W56iVN2
	 KKkLSNpk3z+FC77WfryFuUBfmAnzrTF/yFIjw2PJs4qV+wWB+mbdvDgV37T+gEB1OryW/
	 p0s1LYc3Fs9BJfHmEtNoTTqyFdw4XH86qKaxwOklrZFzmpcBk7WUaf38BCSyoaWKJ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMSiZSwc;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB30606A68E
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB30606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMSiZSwc
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-924a08243a5so49605536d6.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660232; x=1799265032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKp5mKb6iDUKNrLKcKbNjBDfxEph0jsf4DUXTSTuXek=;
        b=NMSiZSwclf0CSbAT9CXuvShJStZ9ketai+9dTZSrrBQm/Ut3ZyA1vBJVAZNHtThjSh
         fVK5Y/iYFzvsmnh012APMVIH4mMHfOdCWuz5bogeztSbV1O/T/AF1vuiNEELzP+XKP6N
         1KsDhBNZH5DsSzGWT8JT5Nc6jEQC9W7XstGaU9Rjhbpdmy4ureB8pariLdOwD2N2pjAD
         q9Xp2Kd1GJvqNS59Embn/UR4GVnz8koJRbBeyCVT3dqn+Z/9DomGRJ407MXEw8fa+vsM
         kTRce0mW/yjk7epuVA+ihWwjJXlwHMv6XsV7NBvUEeLDHLF9HC/iOpHaBADaQbaa6bPE
         jVWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660232; x=1799265032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CKp5mKb6iDUKNrLKcKbNjBDfxEph0jsf4DUXTSTuXek=;
        b=zLUdCt8cAZN2OXt6Tbg8O7nDQH6PTgcHxjNtrWoETn1KTqOiumlTzql8fwb+z8yV6S
         /ZQ1onK77P8jeu1d2V0TMYPR0EXS4b2ZQPNrDE/2WHQFp8cp7kmdz0J+IvNK1DSkHfRd
         eQUS2gqkmEPh1Kshk5QqnhPRvawV4XxUN72G5kj2CmG4HhZQvEQNpxiq9OtSeoYGJ9vC
         zRMBhYHPCMiit8dDdpPTbd9CCdlktlsGFaPen55WBLoMDHntobOEQuryVrORir9ECU42
         fvei7doud+2cAy9eILw7Y24MYI0mrZJh0/mxYb/ld0wsMIVjbC1pDw66Vb3QetEtXe3A
         oyLQ==
X-Gm-Message-State: AB4q+uGdzi2y7zNhbSj6Vo3BALfvJQv3erwsi3IqDoE5LdCS+fN1lDFA
	qJRzB9/ftrhHXQL9VIyyAUvXkqKJlYQX3gPCzLwL09szisL1iXkSLrZDzPYOyRnH
X-Gm-Gg: AZFdTZcwZ7dYlYycb65QbYIZBwaBrOfl9UjtNiNmTLBSUwcCmEbkmQntBY7TSxzEJPF
	bC2GUhRYx306xPq9osSJ/CbG79fUcaXe67wGQ4eJ7aLHMVFVONv3w7w3Hk8nkN1ty0NJ5r2HOqD
	0QWV+doLVgPwYAwrOd6RgzDcvgx5lJItz9NvOumawnZxTt7QjQMzBjtfQ++x/tXn3hWvs5ao4rW
	8fQnXIkUUAFC3pSGv5ir/sYvEqaupNBDz7Rt60+qGEY6hRBHgLZKp9ONEva7twVAFxizwQfXerF
	JfQiCq/WmqItZ30p507BVKdUBKBS+dFRHVpVFbC/v4wZjzLPEX7Sw119/Q1Pn9+jNM10iN9eRRL
	XXa7iEJb5V59bGqoZyIwFBx+yXB18jc7ny+MF79wI/yPMELF5sLcpbG2QONI3tBJk/6om6OfM84
	F440IKfLMyRvJxJkTp3xynfUXFy28qcjhhBm7pJHNSt/zGqhwOXDce2WUAxCUDWBRh2rEnQ6Ecr
	oBLKymkHeEPrlckNKJuuYHFe5LZegj54r35PlQzj4044o9N/0KVB1r4FDmz9YdQN5YEiHgeXHE5
	Cmd18ix98yVF//UY9N12Cq3y44eSAmW2535BNRF/RkBtavSORu1WVLBwgsCkD29VuLuzYQvWSB8
	WJiAG8QtgKYMhNlSjvfx9tXJaYtng7+0YBhA8Kk8/Xrm9Gtl3Z7Ab+/JP9DpLMy98WEE31UIcHx
	YVBm0x0LSzMfWhIRmxKjYeQ23SiIDzAURs4QsgRHOvr6T++V4FfUoJ15PujF+LmTo86onE
X-Received: by 2002:a05:6214:53c4:b0:926:92f7:fe0e with SMTP id 6a1803df08f44-92692f800ecmr102688216d6.56.1798660231893;
        Wed, 30 Dec 2026 11:50:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:31 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 18/37] semanage: import: put a deleted file context rule back where it was
Date: Wed, 30 Dec 2026 14:47:48 -0500
Message-ID: <20261230194807.4107545-19-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

Of two local file context rules that match a path, the one that comes
later in file_contexts.local gives the path its label, and a rule
that is added is the last one.  An import that fails after its
deletions adds the deleted rules again, so they end up behind the
rules that they came before.  With

    semanage fcontext -a -t test_t '/svc/.*'
    semanage fcontext -a -t new_t '/svc/item.*'

an import of

    fcontext -d '/svc/.*'
    fcontext -a -t nosuch_t /bad

fails for the type and leaves both rules, but /svc/item1 is labeled
test_t from then on, and no longer new_t.

There is no way to add a rule at a place, so when a rule that has to
be added again was followed by rules that are still there, remove
those in the same transaction and add them again behind it.  When the
deleted rules were the last ones, nothing is moved.  If a rule that is
there cannot be added again, the transaction is dropped and the
deleted rules are added at the end as before, with a message.

The rules that are there keep the order that they have now.  It need
not be the one of before the import: somebody else can have removed a
rule and added it again since, to have it apply.  Only the place of
the deleted rule among them is chosen: behind the last of the rules
that it came behind.  What was added since stays behind it.  If one
of the rules that it came before is not behind that place any more,
no place is right for both.  The rule is then added as the last one,
as "semanage fcontext -a" does, and the import names it:

    These file context rules came behind some of the others and
    before some, which are in another order now. They are added as
    the last rules:

An import can delete every local rule of a large set, and the places
are worked out under the transaction lock.  The rules of before and
the rules that are there are each gone through once for that, and no
list is searched for every rule.

Not changed: the order of the equivalences.  semanage refuses one for
a path that is below another one, so two of them only cover the same
path where one has a '*' component; a deleted one is still added at
the end.

The tests look up the label that the installed file contexts give to
a path, and no longer only compare the sorted lines.  They also have
somebody else change the order of the rules between the deletions of
the import and its failure, and count how often rules are compared
when all the rules of a set are put back.

Fixes: 3c64392f1850 ("semanage: import: put back what was deleted when the import fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/semanage                 |  96 ++++++++++++-
 python/semanage/test-import-deletions.py | 166 ++++++++++++++++++++++-
 2 files changed, 256 insertions(+), 6 deletions(-)

diff --git a/python/semanage/semanage b/python/semanage/semanage
index 306fe1f6c504..3b5b8734ff3e 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -918,7 +918,7 @@ def handleImport(args):
         importHelper(commands)
         trans.finish()
     except (SystemExit, ValueError, OSError, KeyboardInterrupt):
-        restoreDeleted(trans, args, kinds, removed)
+        restoreDeleted(trans, args, kinds, before, removed)
         raise
 
 
@@ -955,7 +955,69 @@ def recordKey(parser, line):
     return tuple(key)
 
 
-def restoreDeleted(trans, args, kinds, removed):
+def fcontextOrder(parser, before, current, missing):
+    # Of two local file context rules that match a path, the later one
+    # gives it its label, and a rule that is added comes after all the
+    # others. For a rule that the import has removed to get its place
+    # back, the ones behind that place are removed and added again as
+    # well, as they are now and in the order that they have now: that
+    # order may be the work of somebody else since, and is not changed.
+    #
+    # The place of a rule is behind the last of the rules that it came
+    # behind before the import. What is there now and was not there
+    # before was added since and stays behind it. If one of the rules
+    # that it came before is not behind that place any more, there is no
+    # place for it that is right for both: it is added as the last rule,
+    # which is what adding a rule does.
+    #
+    # Returns the lines of the rules to remove, the lines to add in their
+    # order, and the lines of the rules that have no place.
+    #
+    # An import can delete every local rule of a large set, and this is
+    # done under the transaction lock: each list is gone through once.
+    def rules(lines):
+        keys = [(recordKey(parser, l), l) for l in lines]
+        return [(k, l) for k, l in keys if k[0] == "fcontext" and k[-1] is False]
+
+    have = rules(current)
+    old = rules(before)
+    missing = set(missing)
+    # where each rule that is there is now
+    place = {k: i for i, (k, l) in enumerate(have)}
+    # for each rule of before, the first place that a rule which came
+    # behind it has now
+    first = [len(have)] * (len(old) + 1)
+    for i in range(len(old) - 1, -1, -1):
+        first[i] = min(first[i + 1], place.get(old[i][0], len(have)))
+    # The missing rules by the rule that they are added before, in the
+    # order of before: a rule that was missing before it comes before it
+    # there as well. Without a rule that was there before, that is all of
+    # them in their order, before what was added since.
+    ahead = [[] for i in range(len(have) + 1)]
+    last = []
+    seen = set()
+    # one behind the last of the rules that came before
+    behind = 0
+    for i, (k, l) in enumerate(old):
+        if k in place:
+            behind = max(behind, place[k] + 1)
+        elif l in missing and k not in seen:
+            seen.add(k)
+            if first[i + 1] < behind:
+                last.append(l)
+            else:
+                ahead[behind].append(l)
+    kept = 0
+    while kept < len(have) and not ahead[kept]:
+        kept += 1
+    add = []
+    for i in range(kept, len(have)):
+        add += ahead[i]
+        add.append(have[i][1])
+    return [l for k, l in have[kept:]], add + ahead[len(have)] + last, last
+
+
+def restoreDeleted(trans, args, kinds, before, removed):
     # Add the customizations again that a failed import has removed
     if seobject.semanageRecords.transaction:
         trans.abort()
@@ -964,6 +1026,8 @@ def restoreDeleted(trans, args, kinds, removed):
     removed = set(removed)
     announced = False
     changed = []
+    unplaced = []
+    ordered = True
     parser = createCommandParser(importing=True)
 
     # A line can need what another one adds, so the lines that fail are
@@ -1003,18 +1067,40 @@ def restoreDeleted(trans, args, kinds, removed):
             announced = True
 
         failed = []
+        lost = False
         # The messages of the commands are those of the restoring
         with contextlib.redirect_stdout(io.StringIO()):
-            for l in lines:
+            # First the file context rules, with the ones that have to
+            # move for them. A rule that is there is not given up for the
+            # order: if it cannot be added again, nothing is moved.
+            remove, add, noplace = fcontextOrder(parser, before, current, lines) if ordered else ([], [], [])
+            try:
+                for l in remove:
+                    cmd = parser.parse_args(mkargv(l))
+                    object_dict["fcontext"](args).delete(cmd.file_spec, cmd.ftype)
+            except (ValueError, OSError, SystemExit):
+                lost = True
+            added = set(add)
+            for l in (add + [l for l in lines if l not in added]) if not lost else []:
                 try:
                     cmd = createCommandParser(importing=True).parse_args(mkargv(l))
                     cmd.func(cmd)
                 except (ValueError, OSError, SystemExit):
+                    if l in left:
+                        lost = True
+                        break
                     failed.append(l)
+        if lost:
+            trans.abort()
+            sys.stderr.write(_("The file context rules that the import has deleted cannot be put back in their places among the others\n"))
+            ordered = False
+            continue
         try:
             trans.finish()
         except (ValueError, OSError):
             failed = lines
+        told = set(failed).union(unplaced)
+        unplaced += [l for l in noplace if l not in told]
         if len(failed) == len(lines):
             break
         lines = failed
@@ -1023,6 +1109,10 @@ def restoreDeleted(trans, args, kinds, removed):
         sys.stderr.write(_("These local customizations have been set again since the import began to delete them. They are left as they are now:\n"))
         for l in changed:
             sys.stderr.write(l + "\n")
+    if unplaced:
+        sys.stderr.write(_("These file context rules came behind some of the others and before some, which are in another order now. They are added as the last rules:\n"))
+        for l in unplaced:
+            sys.stderr.write(l + "\n")
     if lines:
         sys.stderr.write(_("These local customizations could not be restored:\n"))
         for l in lines:
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 224284a1dea0..22064047370f 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -290,12 +290,13 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertEqual(self.logins(), {"www-data": "test_u"})
         self.assertEqual(self.disabled(), [MODULE])
 
-        # Only what was removed is added again, behind what was kept
+        # What was removed gets its place back: the rule that came after
+        # it is behind it again
         commits, code, stderr = self.fail_import(
             "fcontext -d -f a '/srv(/.*)?'\nport -D\nport -a -t nosuch_t -r 's0' -p tcp 8090\n")
         self.assertEqual((commits, code), (2, 1))
-        self.assertEqual(self.specs(), ["/opt(/.*)?", "/srv(/.*)?"])
-        self.assertEqual(sorted(command.customizations(args)), sorted(exported))
+        self.assertEqual(self.specs(), ["/srv(/.*)?", "/opt(/.*)?"])
+        self.assertEqual(command.customizations(args), exported)
 
         # A line that lacks an option is only refused when it is run
         commits, code, stderr = self.fail_import(
@@ -325,6 +326,165 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertEqual(seen, [{}, {"www-data": "test_u"}])
         self.assertEqual(sorted(command.customizations(args)), sorted(exported))
 
+    def label(self, path):
+        # The type that the installed file contexts of the store give to
+        # a path
+        selinux = seobject.selinux
+        system = selinux.selinux_policy_root()
+        if system:
+            self.addCleanup(selinux.selinux_set_policy_root, system)
+        self.assertEqual(selinux.selinux_set_policy_root(
+            os.path.join(self.root, "etc", "selinux", STORE)), 0)
+        handle = selinux.selabel_open(selinux.SELABEL_CTX_FILE, None, 0)
+        self.assertIsNotNone(handle)
+        try:
+            return selinux.selabel_lookup_raw(handle, path, 0)[1].split(":")[2]
+        finally:
+            selinux.selabel_close(handle)
+
+    def test_failed_import_restores_order(self):
+        # Of two rules that match a path the later one gives it its label.
+        # An import that removes the earlier one and then fails must not
+        # leave it as the later one.
+        args = types.SimpleNamespace(noreload=True)
+        lines = ("fcontext -a -f a -t test_t -r 's0' '/svc/.*'\n"
+                 "fcontext -a -f a -t test_data_t -r 's0' '/svc/item.*'\n"
+                 "fcontext -a -f a -t test_t -r 's0' '/svc/item/www(/.*)?'\n"
+                 "fcontext -a -e /svc /mnt\n")
+        self.do_import(lines, self.specs)
+        exported = command.customizations(args)
+
+        def check():
+            self.assertEqual(command.customizations(args), exported)
+            self.assertEqual(self.specs(), ["/svc/.*", "/svc/item.*", "/svc/item/www(/.*)?"])
+            self.assertEqual(self.label("/svc/item1"), "test_data_t")
+            self.assertEqual(self.label("/svc/other"), "test_t")
+            self.assertEqual(self.label("/mnt/item/www"), "test_t")
+
+        check()
+        for deletion in ("fcontext -d -f a '/svc/.*'\n", "fcontext -d -f a '/svc/item.*'\n",
+                         "fcontext -d -f a '/svc/.*'\nfcontext -d -e /svc /mnt\n"
+                         "fcontext -d -f a '/svc/item/www(/.*)?'\n"):
+            commits, code, stderr = self.fail_import(deletion + "fcontext -a -t nosuch_t /bad\n")
+            self.assertEqual((commits, code), (2, 1))
+            self.assertIn("nosuch_t", stderr)
+            self.assertNotIn("could not be restored", stderr)
+            self.assertNotIn("cannot be put back", stderr)
+            check()
+
+        # Somebody else has added a rule since: it stays the last one
+        def other():
+            with mock.patch.object(sys, "stdout", io.StringIO()):
+                seobject.fcontextRecords().add("/svc/item1", "test_t", "a", "s0", "system_u")
+
+        commits, code, stderr = self.fail_import(
+            "fcontext -d -f a '/svc/.*'\nfcontext -a -t nosuch_t /bad\n", other)
+        self.assertEqual(code, 1)
+        self.assertEqual(self.specs(), ["/svc/.*", "/svc/item.*", "/svc/item/www(/.*)?", "/svc/item1"])
+        self.assertEqual(self.label("/svc/item1"), "test_t")
+        self.assertEqual(self.label("/svc/item2"), "test_data_t")
+
+    def test_restoring_keeps_the_order_of_others(self):
+        # Somebody else changes the order of the rules that the import
+        # has left, by removing one and adding it again, between the
+        # deletions of the import and its failure. What they have
+        # committed stays: the deleted rule is put back without moving
+        # their rule to where it was before.
+        lines = ("fcontext -a -f a -t test_t -r 's0' '/svc/.*'\n"
+                 "fcontext -a -f a -t test_data_t -r 's0' '/svc/item.*'\n"
+                 "fcontext -a -f a -t test_t -r 's0' '/other(/.*)?'\n")
+        self.do_import(lines, self.specs)
+        self.assertEqual(self.label("/svc/item1"), "test_data_t")
+
+        def again(spec):
+            def other():
+                with mock.patch.object(sys, "stdout", io.StringIO()):
+                    seobject.fcontextRecords().delete(spec, "a")
+                    seobject.fcontextRecords().add(spec, "test_t", "a", "s0", "system_u")
+            return other
+
+        # The deleted rule was the last one and matches nothing that the
+        # others match.
+        commits, code, stderr = self.fail_import(
+            "fcontext -d -f a '/other(/.*)?'\nfcontext -a -t nosuch_t /bad\n", again("/svc/.*"))
+        self.assertEqual(code, 1)
+        self.assertEqual(self.specs(), ["/svc/item.*", "/svc/.*", "/other(/.*)?"])
+        self.assertEqual(self.label("/svc/item1"), "test_t")
+        self.assertNotIn("another order", stderr)
+
+        # The deleted rule was between two that are the other way round
+        # now: it becomes the last rule, and the import says so.
+        self.do_import("fcontext -D\n" + lines, self.specs)
+        commits, code, stderr = self.fail_import(
+            "fcontext -d -f a '/svc/item.*'\nfcontext -a -t nosuch_t /bad\n", again("/svc/.*"))
+        self.assertEqual(code, 1)
+        self.assertEqual(self.specs(), ["/other(/.*)?", "/svc/.*", "/svc/item.*"])
+        self.assertEqual(self.label("/svc/item1"), "test_data_t")
+        told = stderr[stderr.index("another order"):]
+        self.assertIn("'/svc/item.*'", told)
+        self.assertNotIn("could not be restored", stderr)
+
+    def test_order_of_restored_file_contexts(self):
+        def rule(path, setype="test_t"):
+            return "fcontext -a -f a -t %s -s system_u '%s'" % (setype, path)
+
+        parser = command.createCommandParser(importing=True)
+        a, b, c, x = (rule(path) for path in ("/a", "/b", "/c", "/x"))
+        port = "port -a -t test_t -r 's0' -p tcp 8088"
+        e = "fcontext -a -e /srv /mnt/e"
+        # the last one is missing: nothing has to move
+        self.assertEqual(command.fcontextOrder(parser, [a, b, c], [a, b], [c]), ([], [c], []))
+        # the first one is: the others follow it again, and behind them
+        # comes what was added since. Other records are not moved.
+        self.assertEqual(command.fcontextOrder(parser, [a, port, e, b, c], [e, b, x, port], [a, c]),
+                         ([b, x], [a, b, c, x], []))
+        # a rule that somebody else has removed since is not put back
+        self.assertEqual(command.fcontextOrder(parser, [a, b, c], [c], [a]), ([c], [a, c], []))
+        # one that somebody else has changed keeps its place as it is
+        changed = rule("/b", "test_data_t")
+        self.assertEqual(command.fcontextOrder(parser, [a, b], [changed], [a]), ([changed], [a, changed], []))
+        # The rules that are there keep the order that they have now,
+        # whatever it was before: somebody else has made /a the last
+        # rule, and the missing one came behind both.
+        self.assertEqual(command.fcontextOrder(parser, [a, b, c], [b, a], [c]), ([], [c], []))
+        self.assertEqual(command.fcontextOrder(parser, [a, b, c], [b, x, a], [c]), ([], [c], []))
+        # It goes behind the rule that it came behind, and what was added
+        # since stays behind it.
+        self.assertEqual(command.fcontextOrder(parser, [a, b, c], [a, x], [b]), ([x], [b, x], []))
+        # With nothing left that it came behind, it is the first rule
+        self.assertEqual(command.fcontextOrder(parser, [a, b], [x], [a, b]), ([x], [a, b, x], []))
+        # /b came behind /a and before /c, and /c is before /a now: no
+        # place is behind the one and before the other. It is added as
+        # the last rule, and returned as one without a place.
+        self.assertEqual(command.fcontextOrder(parser, [a, b, c], [c, a], [b]), ([], [b], [b]))
+        # A rule that has its place, /x behind the others, comes before it
+        self.assertEqual(command.fcontextOrder(parser, [a, b, c, x], [c, a], [b, x]), ([], [x, b], [b]))
+
+        # An import can delete all the rules of a large set. They are put
+        # back in their order, and the lists are not searched for each
+        # of them: the rules are compared with one another a number of
+        # times that grows with their number, and not with its square.
+        class Key(tuple):
+            compared = 0
+            __hash__ = tuple.__hash__
+
+            def __eq__(self, other):
+                Key.compared += 1
+                return tuple.__eq__(self, other)
+
+        key = command.recordKey
+        many = [rule("/many/%d" % i) for i in range(300)]
+        with mock.patch.object(command, "recordKey", lambda parser, line: Key(key(parser, line))):
+            self.assertEqual(command.fcontextOrder(parser, many, [], many), ([], many, []))
+            self.assertLessEqual(Key.compared, 4 * len(many))
+            # and with rules that are left, among what was added since
+            Key.compared = 0
+            left = [x, many[100], many[200], a]
+            gone = [line for line in many if line not in left]
+            self.assertEqual(command.fcontextOrder(parser, many, left, gone),
+                             (left, many[:100] + [x] + many[100:] + [a], []))
+            self.assertLessEqual(Key.compared, 4 * len(many))
+
     def fcontexts(self):
         # The types of the local file context rules
         return {spec[0]: context[2] for spec, context in seobject.fcontextRecords().get_all(True).items()}
-- 
2.56.1

