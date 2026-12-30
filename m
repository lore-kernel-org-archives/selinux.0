Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660236;
	b=40vT1BZXNe49MC11feB6FRFTdj45wEocIcLnOC+te0ImY8TKywWXccr9uZfHUFth8H6d
	 LliXeDSaxZr5mVnRh3m/djBezLG1+PB/X/IZBoFtMO3HA8x9Ywd3VxHkS8tUNK0qpTz4x
	 vzKXoCC1HAWHPhrn+m6Jcq1q3O/OeUqG9eWsPQv5v5/mxPpqw04LBv+3q9NPzQfJUJ9rF
	 a1klEuQk0giHgd5/svj7jZ+/te7TOuFdzijtrnZpEkBcX9foYwP6GQFPO59Rwb16H/b3/
	 KplJ/msSglz277G6la0wbKsK2eNKvlnAapCyJontK7PZx++x3hRuBhQFcp8M3poXC4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GzPd4iAjUA/OXluRce/QcupX7qlFEW86ZEkXc0Wbng4=;
	b=zhOWMyNtjALDe8Rl0bzpoGaeSzqayVKuAib7O8Z3mMT/nZEojlLaXF5asDzqk8F9NJqK
	 0oXHiMjYV00yZLxB85E4YA8jwcnTFqKBpw7HAV4ed1fef8pzOLdBWFrZKXlQI5G7ogLYg
	 /ZWE/9GOq/h7qVzEyNL0KKbWNPQvOxg7JM1bkKQfzOlecfarXKRjZLb1h9auuZ6Qys8Yz
	 La62cz/7mvaHyJQHliA3Gt/TTqfBiROn0Zwo/S/OeyNcJ9hU8y5WSU5IdxiFkB0xq2meO
	 KjWu+Zztbo9dyhaS8NnIsN4LcKf9jWQJt6PQ1k5yIiLEq5mVRqZJIxVOluYZCkSJStQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjJHkq2W;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FF1606A686
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FF1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjJHkq2W
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56081eabcefso64653881cf.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660235; x=1799265035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzPd4iAjUA/OXluRce/QcupX7qlFEW86ZEkXc0Wbng4=;
        b=CjJHkq2WIBJV51+AxcZOmhZqOL3oIkKWJjfpEK+/0fA4hS/1sp0bPUf/VVZC4nP68J
         JZkfnEi68DWBj+wfTVLr0E2b+MqtX+ogC7h8z9puPBGMZ+P9McGrZ0C1DImG1xoXVdxB
         9TwjJchibWyMiWkuwIba23RM0OHDygwde8FZ92E7I9gWvR5+LG4jnj0jUrgsQnIJ5P3M
         LG94gfh5PbAnrw3eVmLPhs4lk824wq0WL4+qP00GySEFfJDyVW3t7mevrSfkGfVw+4dh
         xuthNUgz0p3b92x26VPdWpp108yjD/2EUHkmCEE1IUkNdM5VVEr4Ze2nDkqrogGme44U
         J9Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660235; x=1799265035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GzPd4iAjUA/OXluRce/QcupX7qlFEW86ZEkXc0Wbng4=;
        b=nNoyCcfKnmkCTNrIUXnrmmkucGOqB+Gjm0uID0xt4me5auvNtRZzn4gNeLQ2fVq7Ep
         XyIx74EF8Qu8rHXWEkJfVmfnSoX5i1/lOLaekYApBn8yI+ikZR93exWJJpgobpdL+NUy
         RloCzRkyJcbCnJs0xggAJSimAFXtE69W3UDvhM8ydo3Vq0jbPR4d7ozEN0iEjt7McR0u
         KM2+PpKuCtxdqHE42YhAS+V2/O9wlXJUhqu5QQ1mDXaYasbOL/4XorwR392Lnn/27ywj
         KNqGnpn59CLDDIBV7UHXrZ5yw5XU4Q7aTdqYGLGUKKLsU4oa4ixQ/5oYfQuAbemgDMMZ
         Wh+w==
X-Gm-Message-State: AB4q+uE2Trw6tgud0sRSnvAmNBts+N8zJZoT6uo3/m3tJG8JOlHipZ1X
	G2X4c3Aq5TGaQSI4qwPVYlMAczzvjQ/FCT7RsObcNv2UHdY1eoMGapxgJAwc9Dmv
X-Gm-Gg: AZFdTZef+GA/tYbqitJ5H/Jl/tVW+JfXsrqV1GvkL2BLpWZ2qDDvSKzDMis91MWb09A
	63+dxbez1gq2nZ0t4ORGA03yNXIc8A2ck5WChG2ddSw/B2MlBZTjiih44+DgMaE4YfJisc5C/ig
	yIx8wyjGse+0tsB+HlEDalL0tCN0g2wje5MqDT/T97ph8EmjU+Gpt7iyvzONEfXIq6sT2ktc5qF
	rdmBsY2wFeJeg8SKDGQmTUHX55y/Mk0Y69Pbqy4EULqIRNjM1E7pxYQoxcsBOiZNm10RcoSOYKs
	JZij3ifZ52cwNInIWVcRzyhDH+XpHo0gnexf3XfWwqsK+hxxW0EAvDSjPksaSvsluHeaqBEGc+N
	+Urnzky/4uvHHAa1P7kkXapC5nOkJDlOysVWc0uKxmr9BB/Gs1s5QY4uU6dkymFb4N3CzZHW5UH
	NLve5sHTyzClbL9Zn9Pzg6oYbQpGXe0r3BApmOV1WpX8VHWpFFl9KoAxvBaPLQodJjIUlco404D
	bULozvIw6TX7onIv/TuBOrXgOpznPd1H2b0rnFUkqhUyevYTWy6h8lxQ5SkxzFTkn9jMEZHwBAn
	FDO3oZAg7W7TldQYyl1X2KztYdNz9RUxxk2iBVLNY9A0O2FscZYKUGFPC9kwqrKqZZkg7LwKtQi
	TO48NJOTrsDuC5LIYPMf4kqWvXX6IRkAnbiRoE254YlVsYvZbnABWgaQ/z/0jv4BG2tTlyh53HU
	p1nrW9YKxVl/NJyNky0DUeKM0/z9sR/8yI5LGYMZvpd4nhGlkEKs9WWfx1SqeGF2HY3WED2DIIF
	fKir+SiAXJL9aB9iQ==
X-Received: by 2002:a05:622a:1b92:b0:562:3f5f:d697 with SMTP id d75a77b69052e-5623f5fd832mr168044751cf.41.1798660234508;
        Wed, 30 Dec 2026 11:50:34 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 22/37] semanage: import: ignore SIGINT while restoring deleted customizations
Date: Wed, 30 Dec 2026 14:47:52 -0500
Message-ID: <20261230194807.4107545-23-stephen.smalley.work@gmail.com>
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

When an import fails or is interrupted after its deletions have been
committed, semanage re-adds the customizations that it deleted.  If
another interrupt arrived during that restore, the restore was
abandoned: whatever had not been re-added yet stayed deleted, and
nothing told the user which customizations those were.  Pressing
Ctrl-C twice is enough to trigger this (once after the deletions and
once during the restore), as is a single Ctrl-C after a line of the
import has failed.

Ignore SIGINT during the restore.  Recording the signal and carrying
on, as is done during a commit, is not sufficient here.  For much of
the restoring commit, libsemanage is waiting for a helper program
(to compile the file contexts or to load the policy).  If Python has
a handler installed, the signal interrupts that wait: waitpid() fails
with EINTR, and semanage_exec_prog() treats that as a failure of the
helper.  In addition, Ctrl-C on a terminal is delivered to the helper
as well, which terminates it.  Either way the commit fails and the
customizations stay deleted.  An ignored signal does not interrupt
the wait, and the helpers inherit the ignored disposition.

The interrupt is not re-raised afterwards.  The import is already
ending, either with the failure that triggered the restore or with
the earlier interrupt, and it exits with that status.

As for the commits, this is only done when the SIGINT handler is
Python's default one, which raises KeyboardInterrupt.

The tests send SIGINT while the first deleted record is being
re-added, both after an earlier interrupt and after a failing line.
They also send it, to semanage and to the helper, while the restoring
commit waits for the program that loads the policy.  They check that
all customizations are present afterwards and how the import exits.

Fixes: 3c64392f1850 ("semanage: import: put back what was deleted when the import fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/semanage                 |  21 +++-
 python/semanage/test-import-deletions.py | 133 +++++++++++++++++++++++
 2 files changed, 151 insertions(+), 3 deletions(-)

diff --git a/python/semanage/semanage b/python/semanage/semanage
index aeda1c71f776..e6b3f1766595 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -862,13 +862,21 @@ def mkargv(line):
 
 
 @contextlib.contextmanager
-def interruptHeld():
+def interruptHeld(drop=False):
     # An interrupt that arrives while libsemanage makes a commit is raised
     # when the call returns, before the caller could note that the commit
     # is made. Hold it until the block is left, where that is known. That
     # is done for the handler of Python which raises the interrupt, and
     # for no other. The programs that the commit runs get the signal as
     # they always do.
+    #
+    # With drop, the interrupt is ignored: for a block that the caller ends
+    # with an exception of its own, and that is not to fail for the
+    # interrupt either. A signal that is noted still ends the wait of
+    # libsemanage for a program that it runs, and an interrupt from the
+    # terminal goes to that program as well, so that the commit fails
+    # either way. A signal that is ignored does neither: the programs
+    # inherit that.
     seen = []
     old = signal.getsignal(signal.SIGINT)
     if old is not signal.default_int_handler or threading.current_thread() is not threading.main_thread():
@@ -877,7 +885,7 @@ def interruptHeld():
         # interrupt is raised for it. Or no handler can be set here.
         yield
         return
-    signal.signal(signal.SIGINT, lambda signum, frame: seen.append(signum))
+    signal.signal(signal.SIGINT, signal.SIG_IGN if drop else lambda signum, frame: seen.append(signum))
     try:
         yield
     finally:
@@ -931,6 +939,12 @@ def handleImport(args):
     # Once the second commit is made there is nothing to put back. An
     # interrupt is held while it is made, so that this is known when the
     # interrupt is raised, and while the first one is made as well.
+    #
+    # Putting back is not interrupted either: what it has not added yet
+    # when it ends would stay deleted. An interrupt that arrives then is
+    # ignored, also by the programs that its commit runs, as the import
+    # ends in any case with what made it fail, or with the interrupt that
+    # it has got before.
     kinds = [i for i in manageditems if any(mkargv(l)[0] == i for l in deleteCommands)]
     before = customizations(args, kinds)
     removed = []
@@ -954,7 +968,8 @@ def handleImport(args):
             imported = True
     except (SystemExit, ValueError, OSError, KeyboardInterrupt):
         if not imported:
-            restoreDeleted(trans, args, kinds, before, removed)
+            with interruptHeld(drop=True):
+                restoreDeleted(trans, args, kinds, before, removed)
         raise
 
 
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 71bc0b67cd8c..5523ee8d4bd0 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -608,6 +608,139 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertIn("restoring the local customizations", stderr)
         self.assertEqual(command.customizations(args), exported)
 
+    def test_interrupt_while_restoring(self):
+        # The import puts back what it has deleted, and the signal
+        # arrives before all of that is added again: a second Ctrl-C,
+        # or the first one after a line of the import has failed. The
+        # rest is added all the same, and the import ends as it would
+        # have without that signal.
+        exported = self.customize()
+        args = types.SimpleNamespace(noreload=True)
+        finish = seobject.semanageRecords.finish
+        add = seobject.fcontextRecords.add
+        restore = command.restoreDeleted
+        self.addCleanup(signal.signal, signal.SIGINT, signal.getsignal(signal.SIGINT))
+        signal.signal(signal.SIGINT, signal.default_int_handler)
+
+        def interrupted(lines, first, expected):
+            commits = []
+            restoring = []
+            sent = []
+
+            def finish_and_signal(records):
+                finish(records)
+                commits.append(1)
+                if first and len(commits) == 1:
+                    os.kill(os.getpid(), signal.SIGINT)
+                    time.sleep(0)
+
+            def restore_and_note(*rest):
+                restoring.append(1)
+                return restore(*rest)
+
+            def add_and_signal(records, *rest):
+                # the first rule that is put back: the other rules, the
+                # login, the user, the port and the module are still to
+                # come
+                if restoring and not sent:
+                    sent.append(1)
+                    os.kill(os.getpid(), signal.SIGINT)
+                    time.sleep(0)
+                return add(records, *rest)
+
+            stderr = io.StringIO()
+            with mock.patch.object(sys, "stdin", io.StringIO(lines)), \
+                    mock.patch.object(sys, "stderr", stderr), \
+                    mock.patch.object(sys, "stdout", io.StringIO()), \
+                    mock.patch.object(command, "restoreDeleted", restore_and_note), \
+                    mock.patch.object(seobject.fcontextRecords, "add", add_and_signal), \
+                    mock.patch.object(seobject.semanageRecords, "finish", finish_and_signal), \
+                    self.assertRaises(expected) as cm:
+                command.handleImport(args)
+            self.assertEqual(sent, [1])
+            self.assertIs(signal.getsignal(signal.SIGINT), signal.default_int_handler)
+            self.assertFalse(seobject.semanageRecords.transaction)
+            self.assertIn("restoring the local customizations", stderr.getvalue())
+            self.assertNotIn("could not be restored", stderr.getvalue())
+            self.assertEqual(command.customizations(args), exported)
+            return cm.exception
+
+        deleteall = "".join("%s -D\n" % kind for kind in command.manageditems)
+        # interrupted after the deletions, and again
+        interrupted(deleteall + SRV_DATA, True, KeyboardInterrupt)
+        # a line fails, and the interrupt comes after that: the import
+        # ends with the failure
+        failure = interrupted(deleteall + "fcontext -a -t nosuch_t /bad\n", False, SystemExit)
+        self.assertEqual(failure.code, 1)
+
+    def test_interrupt_while_restoring_loads(self):
+        # The signal arrives while the commit that puts the deletions back
+        # waits for the program that loads the policy, and that program
+        # gets it as well, as both do for Ctrl-C on a terminal. Neither
+        # the wait nor the program ends for it: the commit is made, and
+        # everything is back.
+        exported = self.customize()
+        args = types.SimpleNamespace(noreload=True)
+        restore = command.restoreDeleted
+        marker = os.path.join(self.root, "interrupt")
+        survived = os.path.join(self.root, "survived")
+        loader = os.path.join(self.root, "load.sh")
+        with open(loader) as f:
+            saved = f.read()
+
+        def put_loader_back():
+            with open(loader, "w") as f:
+                f.write(saved)
+
+        self.addCleanup(put_loader_back)
+        for name in (marker, survived):
+            self.addCleanup(lambda name=name: os.path.exists(name) and os.unlink(name))
+        with open(loader, "w") as f:
+            f.write("cd %s || exit 2\n" % self.root)
+            f.write("[ -e interrupt ] || exit 0\n")
+            f.write("rm interrupt\n")
+            # to the process that waits for this one, and to this one
+            f.write("kill -INT $PPID\n")
+            f.write("kill -INT $$\n")
+            f.write(": > survived\n")
+        self.addCleanup(signal.signal, signal.SIGINT, signal.getsignal(signal.SIGINT))
+        signal.signal(signal.SIGINT, signal.default_int_handler)
+
+        def restore_and_arm(*rest):
+            open(marker, "w").close()
+            return restore(*rest)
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
+        deleteall = "".join("%s -D\n" % kind for kind in command.manageditems)
+        stderr = io.StringIO()
+        with mock.patch.object(sys, "stdin", io.StringIO(deleteall + "fcontext -a -t nosuch_t /bad\n")), \
+                mock.patch.object(sys, "stderr", stderr), \
+                mock.patch.object(sys, "stdout", io.StringIO()), \
+                mock.patch.object(seobject, "semanage_set_reload", lambda sh, load: None), \
+                mock.patch.object(command, "restoreDeleted", restore_and_arm), \
+                self.assertRaises(SystemExit) as cm:
+            command.handleImport(args)
+        self.assertEqual(cm.exception.code, 1)
+        # the program was run for the commit that puts back, got the
+        # signal and went on
+        self.assertFalse(os.path.exists(marker))
+        self.assertTrue(os.path.exists(survived))
+        self.assertIs(signal.getsignal(signal.SIGINT), signal.default_int_handler)
+        self.assertFalse(seobject.semanageRecords.transaction)
+        self.assertIn("restoring the local customizations", stderr.getvalue())
+        self.assertNotIn("could not be restored", stderr.getvalue())
+        semanage.semanage_set_reload(self.sh, 0)
+        self.assertEqual(command.customizations(args), exported)
+
     def test_ignored_interrupt_stays_ignored(self):
         # A signal that is ignored stays ignored, as for a command that
         # a shell has started in the background: the import is not
-- 
2.56.1

