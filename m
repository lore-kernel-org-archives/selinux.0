Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660225;
	b=lru0VtRYKcHy7Zlio/zRu/mAW0jyBhvlXKNxihiVTf6o0bIA3qFl/PCEgPhMD1WM3hov
	 D76i19fbXg+SZGunaHIrRDMFNkVSwycaxLvGmhqy0M50TnwRGO0NFy35YZKAosP/fftZA
	 6k9JE8O/pqEX7mCLqPn+5hHOFvPkUGqqDLI752vx4NJrBI7Rd665YKPMGaDNSY7apvISG
	 Ch2PMLfUN0XCerWgi5G0j58wSsGoCL7LhclkKQlM8/DS8LZyuM2PTb1GXLu6dgRmJWFPC
	 u0H6gb9rlQwFH9zTZ0w/ceipdGZ5uYyP+CtDe2rv8DyrI+g8yW25vs16PgXtZyOSp0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mLx5i0AWNRLrrygpOqkhnG5W6pxNRZYaMH0PFXdtEBk=;
	b=bIIXmeDpWtkv64GM6X4Rxi6/RNxQOrDbKVkUVPnWbqsx8oh0rvuq7QUy6bOlXBhLM0H/
	 09EpVXON2YK2JYZsiqgTym6o9e5COuk2b+90PEuTT6uLYIDdTri5tIKZQE2867nXzkG+f
	 cQWRCYFWOHaFV5wtUhZ0hZ5fbZI8E2E6Rtl5YEe6s2nVgnxtPjRU5vd/4DpPwodexHVWV
	 DNQRu6FdI0cFQLU77gLgzBKpLx33FNdPIvkPurL35sQsdE6GZGT9LI1IeMOQAGoFBmeKg
	 CMukRC3kCM8vlP1Wz6zaWwW/ZA3eCFWZAnpblwh2n3JVIyXzZXn1jURaLGKU5OBBdTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VCZc/L+A";
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226A7606A68A
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226A7606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCZc/L+A
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55f5dd35dd8so74789331cf.2
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660224; x=1799265024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mLx5i0AWNRLrrygpOqkhnG5W6pxNRZYaMH0PFXdtEBk=;
        b=VCZc/L+Ar3CFVTLJaM5z2XW6QuLJ0cvNVZLY9SaRAdBZXfBHXyS//w4ThpjCLAVqcI
         cGsGaShnrG+iSlC3IdM9Sr6qy9dow/LFMf+fjt5gvv2BgmXC2LLyGXVtaaacXFHrLyd1
         CaPlIl7JbZ0LgOvdbqblMa6RXtb/wCcrJJ15nO7tU2xrp8Mxotq6WBga2Qh45pStEdHT
         lny9VNac4M0P22vCyoHRE/xSc8AoBg3akcciZ2oSgeRirEFWDrSnQAVaS/AW1E9qyjL/
         ixc4D9zMF/KwI79N357RlSo8HsO1cfr8mNMTtd7y3T1dP1yuJ4FulG+oo5wVxrOJSFvW
         qOmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660224; x=1799265024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mLx5i0AWNRLrrygpOqkhnG5W6pxNRZYaMH0PFXdtEBk=;
        b=JuNyo0Op091O3EX1r6w8fMuoTXPoFntCD1wmnXqGN3APme9M/qc1mG733e/Ai8Fssb
         dpjRF5zaZD3dZHiGYk/oAnMXMY8QdxOgW4rdBIlqJlncaKDxQuo1NEE/Pr7OcYo6yXal
         ugPvUrbh+PDqIhxSbbpVUmIQa6pUQpLkl3DqV7uORr219BzlUDxIQeRL2aU/46WgkvCP
         M7XxKoIWZbmqd1mqICqlCYYIu2hlzKGSJ2gMyGBJtkZsOaXtdY9A7KSFzbfm+Ii3t8ie
         jq1ezwnVret3N4i/SkMR/F+rissEEq5UX0BOFCmWQMtWEQ9kACvKj7UwfCT2qGAL95ps
         M6mg==
X-Gm-Message-State: AB4q+uGBk8ASiZO3+26VjIGIUnjTAERTdVq68Xdm5VNLHPKwIZADPVoB
	5BlhwQliGCyXuE+ZEcrkTxlo+wja6v8rRfNLGvIWvknLad5wVYmnGQNR+ApYskiX
X-Gm-Gg: AZFdTZdlWvZWuqZMQu6GtmGtC97wzxCSuR8pprLxH5fCmM9AXzMesx179Ml7kgMB6NB
	ZgBtAx5TgcICI0GQ36X/gBsT958DE1H7K5XEkqCVBo/TgpVhDGbMu/5XunxFsy9t0kZ1BKFlV4e
	EVXhtRMaWKKOSNHdBT2mT5pi8wRs9nfjMR8r3pQ/6DmxzO7wYI2UuJbybxbr1u1HqLfjrVU3rRJ
	xEPPBtyaOCTu0nttkEwQIKsQYKWrgPDPVThzI2xMWWCKMX3aHMIdjDjmxGQhKs9Xax39trZoAge
	lKWa3ySZDhgGcrdjAT3QMTP1sSk8Z/ENy1ESusw0OhhHzGNAYUCnALImLwZyqr6yW6xXrIemzWI
	tP+3n1LO4RKcYrK4Pxw8lj8+HtAoILPqAx3JyytzMCumZhrgBxo8OF9fzwxsjOp6DSCUo9Cz/RD
	wryuAdFExnfYYQmaeVIzW9HUg6uh9jPNGymz2SHtlJo1YtiiGNRMs3l22gZqRhiXraFqgJh8upA
	FKU+wM/fcEN8/NzMWVLe0BFhAoQpsfE/5KeXWz+WpsLuK2bAB7fxeMs7bhskpTEEv6GOAEz+FVr
	H5P7kkFBCm6yQo7UohYPvOUS2XQ/n9QUvvIvRZ7BfHK6b1W3End77vuewP9MTSPgHbesAMY/I6e
	iT+6Af3EHjP8gnqPGjF0BDvJWkuWgk+8WWcH4dvpLokmZqfMmHVV8MqLHNgzuY4aOEstOYNHO5/
	Cac9JYi345SF/7gOSDvSWMfLAGqJpnaBAQ30smhDBZtfQbKpC4EkABnWFx//UDUPdBL6GXq1Fa9
	M2vrgTRaenvf5OHRcQ=
X-Received: by 2002:a05:622b:303:b0:560:66b4:27b2 with SMTP id d75a77b69052e-5608f3bec82mr478101981cf.8.1798660224106;
        Wed, 30 Dec 2026 11:50:24 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 05/37] semanage: import: look for what to put back in the restoring transaction
Date: Wed, 30 Dec 2026 14:47:35 -0500
Message-ID: <20261230194807.4107545-6-stephen.smalley.work@gmail.com>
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

When "semanage import" fails after it has committed its deletions, it
compares the local customizations of before with those that are left
and adds the missing ones again.  It looked at what is left before it
started the transaction that adds them, and returned when nothing was
missing.

What it looked at need not be the store that the next transaction is
made on.  When the commit of the second transaction fails as the
policy is loaded and libsemanage cannot move its store out of the way
again, the active store stays the one of the failed commit, and the
next transaction takes it back when it begins.  With

    fcontext -D
    fcontext -a -f a -t test_t -r 's0' '/prior(/.*)?'
    fcontext -a -f a -t test_t -r 's0' '/rejected(/.*)?'

where /prior was a local customization before, that store has /prior,
so nothing was found to be missing and nothing was put back.  The next
transaction of anybody then went back to the store of after the
deletion, and /prior was gone.  Nor was the store locked between the
look and the transaction.

Start the transaction first and look at the customizations in it:
libsemanage has taken back a failed commit by then, and nobody else
changes the store until the missing lines are committed.  The same is
done before every further try of the lines that could not be added.
When nothing is missing, the transaction is given up.

When that transaction cannot start, or the customizations cannot be
listed in it, say so and end with the failure of the import, not with
this one.

The test has load_policy refuse the policy of the second transaction
and leave a directory where libsemanage moves the refused store.

Fixes: 3c64392f1850 ("semanage: import: put back what was deleted when the import fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/semanage                 | 47 +++++++++---
 python/semanage/test-import-deletions.py | 93 ++++++++++++++++++++++++
 2 files changed, 128 insertions(+), 12 deletions(-)

diff --git a/python/semanage/semanage b/python/semanage/semanage
index 0a02e1e107fa..2100608bbb26 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -917,17 +917,41 @@ def restoreDeleted(trans, args, kinds, before):
     if seobject.semanageRecords.transaction:
         trans.abort()
     seobject.booleanRecords.reset_pending = []
-    left = set(customizations(args, kinds))
-    lines = [l for l in before if l not in left]
-    if not lines:
-        return
-    sys.stderr.write(_("The import failed: restoring the local customizations that it has deleted\n"))
+    lines = before
+    announced = False
 
     # A line can need what another one adds, so the lines that fail are
-    # tried again as long as others succeed.
-    while lines:
+    # tried again, in a transaction of their own, as long as others
+    # succeed.
+    while True:
+        # What is missing is looked up in the transaction that adds it. A
+        # commit that failed and could not be undone has left its records
+        # in the active store, and the next transaction takes them back
+        # when it begins: only then is the store the one to compare with,
+        # and nobody else changes it before the lines are added.
+        try:
+            trans.start()
+            try:
+                left = set(customizations(args, kinds))
+            except BaseException:
+                trans.abort()
+                raise
+        except (ValueError, OSError) as e:
+            # The failure of the import is the one to end with
+            sys.stderr.write("%s: %s\n" % (e.__class__.__name__, str(e)))
+            if announced:
+                break
+            sys.stderr.write(_("The import failed: the local customizations that it has deleted could not be restored\n"))
+            return
+        lines = [l for l in lines if l not in left]
+        if not lines:
+            trans.abort()
+            return
+        if not announced:
+            sys.stderr.write(_("The import failed: restoring the local customizations that it has deleted\n"))
+            announced = True
+
         failed = []
-        trans.start()
         # The messages of the commands are those of the restoring
         with contextlib.redirect_stdout(io.StringIO()):
             for l in lines:
@@ -944,10 +968,9 @@ def restoreDeleted(trans, args, kinds, before):
             break
         lines = failed
 
-    if lines:
-        sys.stderr.write(_("These local customizations could not be restored:\n"))
-        for l in lines:
-            sys.stderr.write(l + "\n")
+    sys.stderr.write(_("These local customizations could not be restored:\n"))
+    for l in lines:
+        sys.stderr.write(l + "\n")
 
 
 def importHelper(commands):
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 7d6f6bb8e7e6..09d234a27f61 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -112,6 +112,20 @@ class ImportDeletionsTests(unittest.TestCase):
             f.write("path = /bin/true\n")
             f.write("args = $@\n")
             f.write("[end]\n")
+            f.write("[load_policy]\n")
+            f.write("path = /bin/sh\n")
+            f.write("args = %s\n" % os.path.join(cls.root, "load.sh"))
+            f.write("[end]\n")
+        # The program that loads the policy, for the tests that have one
+        # loaded: it refuses once when the file "refuse" is there, and then
+        # also leaves a directory where libsemanage moves the store that
+        # it has to take back.
+        with open(os.path.join(cls.root, "load.sh"), "w") as f:
+            f.write("cd %s || exit 2\n" % cls.root)
+            f.write("[ -e refuse ] || exit 0\n")
+            f.write("rm refuse\n")
+            f.write("mkdir -p %s/tmp/in-the-way\n" % STORE)
+            f.write("exit 1\n")
         semanage.semanage_set_root(cls.root)
 
     @classmethod
@@ -308,6 +322,80 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertEqual(seen, [{}, {"www-data": "test_u"}])
         self.assertEqual(sorted(command.customizations(args)), sorted(exported))
 
+    def test_failed_load_restores(self):
+        # The policy with what the import adds is refused when it is
+        # loaded, and libsemanage cannot move its store out of the way:
+        # until the next transaction takes it back, the active store has
+        # the records of the import, the one that the import deleted and
+        # added again among them.
+        self.assertEqual(self.do_import(SRV, self.specs), [["/srv(/.*)?"]])
+        args = types.SimpleNamespace(noreload=True)
+        refuse = os.path.join(self.root, "refuse")
+        commits = []
+        finish = seobject.semanageRecords.finish
+
+        def finish_and_refuse(records):
+            # the second commit of the import is the one that is refused
+            if len(commits) == 1:
+                open(refuse, "w").close()
+            commits.append(1)
+            finish(records)
+
+        # libsemanage loads the policy of the store that libselinux has as
+        # the one of the system, if seobject does not turn that off
+        selinux = seobject.selinux
+        system = selinux.selinux_policy_root()
+        if system:
+            self.addCleanup(selinux.selinux_set_policy_root, system)
+        self.assertEqual(selinux.selinux_set_policy_root(
+            os.path.join(self.root, "etc", "selinux", STORE)), 0)
+        semanage.semanage_set_reload(self.sh, 1)
+        self.addCleanup(semanage.semanage_set_reload, self.sh, 0)
+        stderr = io.StringIO()
+        with mock.patch.object(sys, "stdin", io.StringIO("fcontext -D\n" + SRV + OPT)), \
+                mock.patch.object(sys, "stderr", stderr), \
+                mock.patch.object(sys, "stdout", io.StringIO()), \
+                mock.patch.object(seobject, "semanage_set_reload", lambda sh, load: None), \
+                mock.patch.object(seobject.semanageRecords, "finish", finish_and_refuse), \
+                self.assertRaises((ValueError, OSError)):
+            command.handleImport(args)
+        self.assertFalse(os.path.exists(refuse))
+        self.assertFalse(seobject.semanageRecords.transaction)
+        # the deletion, the commit that was refused, and the one that puts
+        # back what the deletion removed
+        self.assertEqual(len(commits), 3)
+        self.assertIn("restoring the local customizations", stderr.getvalue())
+        self.assertNotIn("could not be restored", stderr.getvalue())
+        self.assertEqual(self.specs(), ["/srv(/.*)?"])
+
+        # and so it stays with the next transaction
+        semanage.semanage_set_reload(self.sh, 0)
+        self.assertEqual(self.do_import(OPT, self.specs), [["/srv(/.*)?", "/opt(/.*)?"]])
+
+    def test_restoring_cannot_start(self):
+        # The transaction that puts back cannot begin: the import still
+        # ends with its own failure, and says what was not done.
+        self.assertEqual(self.do_import(SRV, self.specs), [["/srv(/.*)?"]])
+        start = seobject.semanageRecords.start
+        starts = []
+
+        def start_twice(records):
+            starts.append(1)
+            if len(starts) > 2:
+                raise ValueError("Could not start semanage transaction")
+            start(records)
+
+        with mock.patch.object(seobject.semanageRecords, "start", start_twice):
+            commits, code, stderr = self.fail_import(
+                "fcontext -D\nport -a -t nosuch_t -r 's0' -p tcp 8090\n")
+        self.assertEqual((commits, code, len(starts)), (1, 1, 3))
+        self.assertIn("nosuch_t", stderr)
+        self.assertIn("Could not start semanage transaction", stderr)
+        self.assertIn("could not be restored", stderr)
+        self.assertNotIn("restoring the local customizations", stderr)
+        self.assertFalse(seobject.semanageRecords.transaction)
+        self.assertEqual(self.specs(), [])
+
     def test_failed_deletion_changes_nothing(self):
         exported = self.customize()
         args = types.SimpleNamespace(noreload=True)
@@ -319,6 +407,11 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertEqual((commits, code), (0, 1))
         self.assertNotIn("restoring the local customizations", stderr)
         self.assertEqual(sorted(command.customizations(args)), sorted(exported))
+        # The transaction in which that was found is ended: the next
+        # import has its own.
+        self.assertFalse(seobject.semanageRecords.transaction)
+        specs = self.specs()
+        self.assertEqual(self.do_import(SRV_DATA, self.specs), [specs + ["/srv/pg-data(/.*)?"]])
 
     def test_line_that_cannot_be_parsed(self):
         exported = self.customize()
-- 
2.56.1

