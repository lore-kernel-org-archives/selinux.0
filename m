Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660232;
	b=qMnA9lFXHpCl7n+a1MgGqHsnAD0cYkesbnxM19RoRQYxlI7gw4AMW9JLM1JS+3/EpaVX
	 yZ34hM2dqYFpC1q0iCBWOimHz5tDPS/MnuKiwIwco+RwNviubwOGAzUNuTZEKBbczbKap
	 DY5hDtjJh9kHAKWlOAO3mbA/L2s1PBqHjBZNyoxaSqgLmzhP2yKKb1RfUz3OHbOCy4rYc
	 qOYvTaUQY+ngkY94CYs3jUiCoicNJJCQAab5FoMX05f5ghFc1w74ijsuX9RS9v/1RTeBD
	 7W/M7deDcX0MwR/CLbogYQq8Wd0KwbkulL9p5bOgBed0JeTHSil32nqvPYXsCKHCy6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yBcpidxbo3uJJfc7eP2NMWRUsEcrYHNkDgC3kDDUCNk=;
	b=uI092K5d/uxe00dQVv0MR8kfG1BDkeQxbKObQhEib8ZNwB6K9wx1fPYYx9XG6Hk7fGBR
	 ZBRCHwPjWLYVscB+99VXcaBLxaAesx+YkSJJrAlB40ysWXuVsCTHFF1pmM0X7tYK34Q2W
	 gt+hV3hXWitAaVs1PIdWoeqmzrMg8vEfkOgaAPY9/AmwHoNk7QYq/m20JMpCiSveTAmeQ
	 ag8LwxdmYKWuP2ktNKlRY2pp8veXmk09Bwb8r4hRv8zqqH3LIog2dAQFt9VQFlu7jTJOC
	 JsSEC08xeWZB4Fcwzb8SVtO3aiOS0F2u2LjtkH8DmwFOSWpS6pQ4+Q5hZYYW6EGHR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uL1e15fn;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674D7606A689
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674D7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uL1e15fn
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92489d5040fso63811906d6.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660231; x=1799265031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yBcpidxbo3uJJfc7eP2NMWRUsEcrYHNkDgC3kDDUCNk=;
        b=uL1e15fnayGanTTwyn1OLlqUQhsHrofofAFY+M4GEo6jRrff3Y3HeM/xt1sXA8jx8a
         SR9MyDNLcE2m7eDHc1U9kYK+3MivZgwGX2zhKiwwJTHlEZKZCX0vKpUc0lKUGw0BHjlL
         2WF94YbwoYaAPn06vOEBfMs6x34RqNWRhbNjm946tgknRwOMMxlhAsrPDiZ6a1A9lMvS
         ZR50fLArPb2HeFL9uyHhVswYO9ot7E3Ipq8gPoEcyxksDvKG6fUZgosFTOz1z93XYNzt
         Ii0xU4Rqw7CheCQcx5uqciO9wPQ9t/0d2C+kvqESeZWJPFC1zrvBFcTYKO7nxlfAOc52
         mh5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660231; x=1799265031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yBcpidxbo3uJJfc7eP2NMWRUsEcrYHNkDgC3kDDUCNk=;
        b=mUT4T/6+SlYNRDmY6S68X0xZEXmcK4ugbHQPAycrYyHg9vh5Pxyb9HpxNmw/o+m4/3
         q9A9VRyjd7Z2NxwaqSYnrReEMw7sGdXIpK5IdCnZNE6uetKXwBG/6CWsrB4dsk/HdxRN
         XulzpymfXpiaHJBL9U2ohCFg4Zzh0F+AMe05aYJozRxZsrurAJuLhVweH+p/O2Hv9e8i
         776eyFTnPSdDL24USq1TViAY82VkKVzn/21rDVuEu/ddN1PnxXtOYOFwh07sdp4WzcJd
         TamKbyUvObwJnxtpeGariPtDAqiFJWfJduzq5Qz6YehWhHgYyCmu+nFmIJ6I1Y0HQs3p
         buGQ==
X-Gm-Message-State: AB4q+uHq3hs1Z7VyqWabPpWRxUM2KkKQcj4dqK3I3eBrNNT9eHb6SU4x
	/emVuF6aghry94Ux8ena7DWZlkgkZi1OXAvcz2/FzriN4iBWLAwY2Zvu4/Du+M8l
X-Gm-Gg: AZFdTZc5d4zyYLaDynL6/VeZ7s/8QdmnKGIRAatCh/HlZMexzVKn0FoIV2LjyTpzxwL
	Sh6NmRbaGSo7thqL0j+tR7bXHAY4la0AZHCNuXpSl6vCVMaotn7c/Da0KtsQs8BmLlTbiIt6Hlf
	KQKiKTclBL2UpMYa4SCTddySDpiEzIbsqIJPEGfva24+gqjGxnweBxPwMM4+Kudyx8T0T3VsmJy
	IUG8Vjh/heOdd8bAZuMIKODtRKgRgS9gk+jIcEJ4TprqW+Yb6PT9TvI8R22tjBHRKKDWpBOmKS2
	9BrCja008jeuAMlfYS1Lx8GpUCQghOcvZ3XsteK56GW4JDyDH72UTeqtEWrtv+xnVVKirUfO06w
	VXLggSOkSnKrBR4rMGt5DVZPyOICThN1x+t+BM2xWRK+0FI7ei+WwCPPKtkIBDiCNreIRzUsruS
	FfIjoqfYmaMhj6e61twh9eyT+LkP0vZgkXoNdtl22S9BiCV/O2Y1gJqUG7ikfzsWv1wMCQrF5Xy
	WRZ1wr9C+duW3bcUjonTMCkIWXTvU8aT3qcaECIuyxGCH+ojH52rRfuaUM3wACdD+CnrUlNm6j5
	1B6NjxlKnfpPNbPAmkpye9FPyCahrJkPYLRKmiqHbevqSzqDuibx3sTuaWKDo9NFeq2jTpkHU1j
	x31Qv45aSVscyomeaWYDoAL64RRsC9krxnFF8mo+Z+lx3mhr3DkynAdLapk2fbAdmgYKpP+LWnI
	B5AGvtK24TyIupMHkQVbpokmJQVbYLOMR97oFIWEW6fl+a3p97zkfNPLyh2+Kh9Y/kOUq/
X-Received: by 2002:a05:6214:4687:b0:926:847b:661a with SMTP id 6a1803df08f44-926847b752dmr185328096d6.50.1798660231329;
        Wed, 30 Dec 2026 11:50:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.30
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
Subject: [PATCH 17/37] semanage: import: put back only the records that the import has deleted
Date: Wed, 30 Dec 2026 14:47:47 -0500
Message-ID: <20261230194807.4107545-18-stephen.smalley.work@gmail.com>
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

An import that fails after its deletions are committed adds again
what it finds missing of the customizations that it took before them.
That list has every customization of the kinds with a deletion, not
only the deleted ones, and the import holds no lock between its two
transactions.  A record that somebody else changes in that time is not
on the list as it is now, so its old line is taken for a missing one,
and adding a record that exists sets it:

With local rules for /prior and /unrelated, an import of

    fcontext -d -f a /prior
    fcontext -a -t nosuch_t /bad

deletes /prior and then fails for the type.  If "semanage fcontext -m"
gives /unrelated another type between the two transactions, the
import sets it back to the old one when it restores /prior.

Take the customizations a second time when the deletions are made,
before they are committed and while nobody else can change a record.
What is not there then is what this import removes, and only those
lines are put back.

The list is made before the commit and not after it.  An interrupt
that arrives while libsemanage commits the deletions is raised by
Python when the call returns, and a list that is made after that
would still be empty for the handler, which then put nothing back.
If the commit is not made, every line of the list is found in the
store and nothing is added.

One of them can have been added again by somebody else since.  The
line is then compared by the record that it names, which is what the
command parser has for it without the values that are set: a record
that is there with other values is left as it is, and the import says
which ones these are.

The tests have somebody else change records between the two
transactions, and raise an interrupt as the first commit returns.

Fixes: 3c64392f1850 ("semanage: import: put back what was deleted when the import fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/semanage                 | 76 ++++++++++++++++++++---
 python/semanage/test-import-deletions.py | 78 +++++++++++++++++++++++-
 2 files changed, 142 insertions(+), 12 deletions(-)

diff --git a/python/semanage/semanage b/python/semanage/semanage
index 2100608bbb26..306fe1f6c504 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -892,11 +892,21 @@ def handleImport(args):
 
     # The deletions are committed before the rest is applied. If the
     # import fails after that, what they removed is put back: take the
-    # customizations of the kinds of records that have a deletion.
+    # customizations of the kinds of records that have a deletion, and
+    # take them again when the deletions are made, before anybody else
+    # can change a record. What is not there the second time is what
+    # this import removes with the commit. That is known before the
+    # commit and not after it: an interrupt that arrives while the
+    # commit is made is raised when it returns, before anything here
+    # could note that it was made. Whether it was is found in the store,
+    # where restoreDeleted() looks for the records.
     kinds = [i for i in manageditems if any(mkargv(l)[0] == i for l in deleteCommands)]
     before = customizations(args, kinds)
+    removed = []
     try:
         importHelper(deleteCommands)
+        kept = set(customizations(args, kinds))
+        removed = [l for l in before if l not in kept]
         trans.finish()
         trans.start()
         # The policy has the default values of the booleans only now
@@ -908,17 +918,53 @@ def handleImport(args):
         importHelper(commands)
         trans.finish()
     except (SystemExit, ValueError, OSError, KeyboardInterrupt):
-        restoreDeleted(trans, args, kinds, before)
+        restoreDeleted(trans, args, kinds, removed)
         raise
 
 
-def restoreDeleted(trans, args, kinds, before):
+# What tells one record of a kind from another, as the command parser names
+# it. The other options of a line of semanage export are what the record
+# is set to.
+recordNames = {
+    "boolean": ("boolean",),
+    "login": ("login",),
+    "interface": ("interface",),
+    "user": ("selinux_name",),
+    "port": ("proto", "port"),
+    "node": ("node", "netmask", "proto"),
+    "fcontext": ("file_spec", "ftype"),
+    "module": ("action_disable",),
+    "ibendport": ("ibdev_name", "ibendport"),
+    "ibpkey": ("subnet_prefix", "ibpkey"),
+    "permissive": ("type",),
+}
+
+
+def recordKey(parser, line):
+    # The record that a line of semanage export sets
+    try:
+        argv = mkargv(line)
+        cmd = parser.parse_args(argv)
+        key = [argv[0]] + [str(getattr(cmd, name)) for name in recordNames[argv[0]]]
+    except (SystemExit, ValueError, KeyError, IndexError):
+        # not a line to take apart: it is only like itself
+        return (line,)
+    if argv[0] == "fcontext":
+        # a path can have a file context rule and an equivalence
+        key.append(bool(cmd.equal))
+    return tuple(key)
+
+
+def restoreDeleted(trans, args, kinds, removed):
     # Add the customizations again that a failed import has removed
     if seobject.semanageRecords.transaction:
         trans.abort()
     seobject.booleanRecords.reset_pending = []
-    lines = before
+    lines = removed
+    removed = set(removed)
     announced = False
+    changed = []
+    parser = createCommandParser(importing=True)
 
     # A line can need what another one adds, so the lines that fail are
     # tried again, in a transaction of their own, as long as others
@@ -932,7 +978,13 @@ def restoreDeleted(trans, args, kinds, before):
         try:
             trans.start()
             try:
-                left = set(customizations(args, kinds))
+                current = customizations(args, kinds)
+                # Adding a record that is there sets it: one that somebody
+                # has added again since, with other values, is theirs.
+                left = set(current)
+                theirs = {recordKey(parser, l): l for l in current if l not in removed}
+                changed += [theirs[k] for k in (recordKey(parser, l) for l in lines) if k in theirs]
+                lines = [l for l in lines if l not in left and recordKey(parser, l) not in theirs]
             except BaseException:
                 trans.abort()
                 raise
@@ -943,10 +995,9 @@ def restoreDeleted(trans, args, kinds, before):
                 break
             sys.stderr.write(_("The import failed: the local customizations that it has deleted could not be restored\n"))
             return
-        lines = [l for l in lines if l not in left]
         if not lines:
             trans.abort()
-            return
+            break
         if not announced:
             sys.stderr.write(_("The import failed: restoring the local customizations that it has deleted\n"))
             announced = True
@@ -968,9 +1019,14 @@ def restoreDeleted(trans, args, kinds, before):
             break
         lines = failed
 
-    sys.stderr.write(_("These local customizations could not be restored:\n"))
-    for l in lines:
-        sys.stderr.write(l + "\n")
+    if changed:
+        sys.stderr.write(_("These local customizations have been set again since the import began to delete them. They are left as they are now:\n"))
+        for l in changed:
+            sys.stderr.write(l + "\n")
+    if lines:
+        sys.stderr.write(_("These local customizations could not be restored:\n"))
+        for l in lines:
+            sys.stderr.write(l + "\n")
 
 
 def importHelper(commands):
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 09d234a27f61..224284a1dea0 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -235,15 +235,18 @@ class ImportDeletionsTests(unittest.TestCase):
             command.handleImport(args)
         return seen
 
-    def fail_import(self, lines):
+    def fail_import(self, lines, between=None):
         # Returns the commits of an import that fails, its exit status and
-        # what it writes to standard error
+        # what it writes to standard error. between() is what somebody
+        # else does after the first commit of the import, the deletions.
         commits = []
         finish = seobject.semanageRecords.finish
 
         def finish_and_count(records):
             finish(records)
             commits.append(1)
+            if between and len(commits) == 1:
+                between()
 
         args = types.SimpleNamespace(noreload=True)
         stderr = io.StringIO()
@@ -322,6 +325,77 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertEqual(seen, [{}, {"www-data": "test_u"}])
         self.assertEqual(sorted(command.customizations(args)), sorted(exported))
 
+    def fcontexts(self):
+        # The types of the local file context rules
+        return {spec[0]: context[2] for spec, context in seobject.fcontextRecords().get_all(True).items()}
+
+    def test_restores_only_what_it_deleted(self):
+        # Somebody else changes records between the deletions of an import
+        # and its failure. What the import puts back is what it has
+        # deleted, and not a record that has been set again since.
+        self.do_import("fcontext -a -f a -t test_t -r 's0' /prior\n"
+                       "fcontext -a -f a -t test_t -r 's0' /unrelated\n"
+                       "fcontext -a -f a -t test_t -r 's0' /again\n"
+                       "port -a -t test_t -r 's0' -p tcp 8088\n"
+                       "port -a -t test_t -r 's0' -p tcp 8089\n", self.specs)
+
+        def others():
+            with mock.patch.object(sys, "stdout", io.StringIO()):
+                seobject.fcontextRecords().modify("/unrelated", "test_data_t", "a", "", "")
+                seobject.fcontextRecords().add("/again", "test_data_t", "a", "s0", "system_u")
+                seobject.portRecords().modify("8088", "tcp", "", "test_data_t")
+                seobject.portRecords().add("8089", "tcp", "s0", "test_data_t")
+
+        commits, code, stderr = self.fail_import(
+            "fcontext -d -f a /prior\nfcontext -d -f a /again\nport -d -p tcp 8089\n"
+            "fcontext -a -t nosuch_t /bad\n", others)
+        self.assertEqual(code, 1)
+        self.assertIn("nosuch_t", stderr)
+        # /prior is back, the changed records are as they were changed
+        self.assertEqual(self.fcontexts(), {"/prior": "test_t", "/unrelated": "test_data_t",
+                                            "/again": "test_data_t"})
+        ports = {str(port[0]): context[0] for port, context in seobject.portRecords().get_all(True).items()}
+        self.assertEqual(ports, {"8088": "test_data_t", "8089": "test_data_t"})
+        # and the import says which of its deletions it has not undone
+        told = stderr[stderr.index("have been set again since"):]
+        self.assertIn("'/again'", told)
+        self.assertIn("-p tcp 8089", told)
+        self.assertNotIn("/unrelated", told)
+        self.assertNotIn("8088", told)
+        self.assertNotIn("could not be restored", stderr)
+
+    def test_interrupt_as_the_deletions_are_committed(self):
+        # An interrupt that arrives while libsemanage commits the
+        # deletions is raised when the call returns: the commit is made
+        # and the import has not gone on to anything after it. What it
+        # has deleted is put back, in its place.
+        exported = self.customize()
+        args = types.SimpleNamespace(noreload=True)
+        specs = self.specs()
+        commits = []
+        finish = seobject.semanageRecords.finish
+
+        def finish_and_interrupt(records):
+            finish(records)
+            commits.append(1)
+            if len(commits) == 1:
+                raise KeyboardInterrupt
+
+        stderr = io.StringIO()
+        with mock.patch.object(sys, "stdin", io.StringIO("fcontext -D\nlogin -D\n" + SRV_DATA)), \
+                mock.patch.object(sys, "stderr", stderr), \
+                mock.patch.object(sys, "stdout", io.StringIO()), \
+                mock.patch.object(seobject.semanageRecords, "finish", finish_and_interrupt), \
+                self.assertRaises(KeyboardInterrupt):
+            command.handleImport(args)
+        # the deletions, and what puts them back
+        self.assertEqual(len(commits), 2)
+        self.assertIn("restoring the local customizations", stderr.getvalue())
+        self.assertNotIn("could not be restored", stderr.getvalue())
+        self.assertEqual(command.customizations(args), exported)
+        self.assertEqual(self.specs(), specs)
+        self.assertEqual(self.logins(), {"www-data": "test_u"})
+
     def test_failed_load_restores(self):
         # The policy with what the import adds is refused when it is
         # loaded, and libsemanage cannot move its store out of the way:
-- 
2.56.1

