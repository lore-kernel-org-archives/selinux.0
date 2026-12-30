Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660235;
	b=fXjWA+WO9qSNKDoBIL7bsHsTAAkuaWyGEaKIn9sIxpvH2FCGhBui35tC4p6sJWkJzkze
	 7yd/GbPNuaiwfHZ/k8mtAPw86Fx/wB3/wdcWM9m/n0R+4/LTtSYvrW8rQnj4jteS/kamA
	 ZnBFbW3OGDaaUFvf40UDTJd36iU+K3GUSBC6Gp3TjeXV68KtLdoGhy3uN5qp7Ltv/08+U
	 dwlBDQof8VExwm2Eo1rfMxuIowfcJEwnfHv/eHeCr/T4gyCCVB2lxD/VGxJTLQFykkFKC
	 yB8hMPXEPvBorPW6qGhIottSD3NVWJ+05/NajbgPmiyVJfB0c7IwV1WnCR+84YvBC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VbaElKzD8LGmvjWntTjzZn2x2a3qUlciEFbLxYfV+PQ=;
	b=AFLMAguqRavgDptEy2Jk40pH1GpCFAM0HAJFAE0dGkGpjBjsAWR0pmHEb282crIMPBf6
	 /b2SG4xqL5rv6rl+1x7xf/OuJ7/r81HtznMun6tFxncQlWyeCnBFK/iUuLcIuosvp+Gvv
	 U2HAKkaBNDqvTxtlRZ85UglR7J3agZZ4A2ffrLhQEMk7hsHgtBbr0X+L3ix9TcXkzZRkT
	 /7igVzMvgpPkZI8rdWYDOKZr86kHtPer/OrWivDhwf2wXF/5XoLn5t/eI6aJSru/4/LSx
	 Tj7yYt+eurtfx7Ztx776STITcY5qRI1ltNeoWjuUeDmR8ozarXi5eHRNug32hcXil+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdjEQqwE;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40B6606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D40B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdjEQqwE
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-560203069c7so87390371cf.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660233; x=1799265033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VbaElKzD8LGmvjWntTjzZn2x2a3qUlciEFbLxYfV+PQ=;
        b=jdjEQqwEXxmxZonSpZn4t/oxWePMZT205+6utzsBkfxWyT6vR04etZX2Zo73wn5GLP
         2ImPnlTVY0wg1y0cbFFRfMRllKtLVR3PiGBbxyT/7L108pkulAs8cz7Vy6So1OUXrllf
         p0vHSQ82Cm6oD5Nuav3dq5bmX54h1nJg3IFH0dqIieTGGqM+pt0QuFo3LZ+9UDVjZKRh
         ebr7Sih7ouINv2iR3HU+TH/LwyavY8w3T8IjHrHI6FM06iHXMEMp9fyJ0Xn9Tn21T5sW
         OhKKS2wqr4V+MN4fH6xVJqR/55p0iBQH1Tazr+d+FkmZtM6kgT9PNbyfcHVU+aHliB3h
         VjoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660233; x=1799265033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VbaElKzD8LGmvjWntTjzZn2x2a3qUlciEFbLxYfV+PQ=;
        b=QipF+wklHHEBt2Q0wbN6CTXl7Ff56O2ewUNvovhWvxA6dTd6cYBZEd00NUmijPolA2
         eJhVZPP7np32ajcMosKEPKRy4mfRIR1GN3b9s/YOcor2Tc3hcnPsGf6uMRt4bbrI67vm
         EbES+CZysfbKAaCOZtpizp2qMNa8+DBgrffC+cLOxMrXwoq9+P3lR7KHSigTulxAfzcW
         8kzY3HlIs8F3oZx+jIYTHtY61HQPVAqZGiQGlAZT0+erW6/vqOqzHI4G4mtb8T8IzeWb
         Ajm3yZPUT9CkSj3+BS3YrxBPWgIIy5AH+SVL2KdKJ8rGQ4hBohM8h3DmXgjtAvrEQvii
         hgXQ==
X-Gm-Message-State: AB4q+uG8UB/7gthxYmE6VPo6hpKrjvQGNAfDe1wXqQ90vA/9e5Lsj01y
	z629Xz4+OHovnQeUvfZfPAScAX+O0C5k0vkNe+KQHHB+eq/uSlKnlDYAZ8lTDVJw
X-Gm-Gg: AZFdTZd5xhYuK8yhw1C1thH3Yi77E+OMaPFkf7iINMXWA+Rt3CwZ4XMfGG29oZE0De8
	K2YncS5/DN9CGhLImhZ5BWETwYo52G96qchLWrJZJNy9T35KJawuccytw0gK+/rlGKE4UZhpgBP
	q+4H4tT6tslPPNE24RsQaklYedyBAl+feF7x4s1Oz1uHRihb4I+O2l5T8/xxGTlPzZhiv9CzMtq
	5QxibsoHqsVANtYmiCcWDZnT90Vj4F8JSsdYeLTBBgYVAC2YOkw3aQdD9LYO4yN79UZ1pBG7ogg
	vXYqFpfpXqNmy6fx1j1WvYmE9XFEFUTyIsO/sNxYZP2KauBe2Mz+YEMcx4BxAzQ71wx/mUCAKcO
	5JKdmwGG4a8iRgN9v0sovlnP51ezffQdRUBBas1G97hTDmfk88Y/fVgaMzVls3ytINRad6VFpti
	G2wm/SwPXUbGxAZ9C4ya329Ec2tRverq5GuIibOUvi1jCsXykn+xsPCzN3dgmcljIWAuhp2+x0j
	z/2f50ip9lI7Sy98AOoq7GA1Nf37dtDCkJPO81ctPqgEX8TGWJuHR5elFN0E8mTqm/SMfYMaoFP
	FqvVVPQUrZaz2/+wHz+dFz1mT+t1TRGT4hcf0Rb9fKnw70OMENmTtsAYYvHPyaAazJKcsFsYMGf
	9HhUJiGziHjNaK7K7AHJcW1zfpjD86R0aOuCM6FxpCkJUYDcKojzDIy7w4sGBR5bsrFGTwRplst
	39TPrDVIkyE8qI2lSMGpwQfKuEmHTGRtq4ME/X18U4Ssvr7HlpAtcwvdDZbJxRLQru1c0k
X-Received: by 2002:a05:622a:5c16:b0:560:758c:2017 with SMTP id d75a77b69052e-5608f4961e0mr710349991cf.59.1798660233277;
        Wed, 30 Dec 2026 11:50:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 20/37] semanage: import: hold an interrupt while a commit is made
Date: Wed, 30 Dec 2026 14:47:50 -0500
Message-ID: <20261230194807.4107545-21-stephen.smalley.work@gmail.com>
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

An import that deletes records makes two commits, and puts back what
the first one has deleted when it fails or is interrupted after that.
An interrupt that arrives while libsemanage makes a commit is raised
by Python when the call returns, before the import could note that
the commit is made.  For the second commit that is the end of an
import that has succeeded: Ctrl-C at that moment had the import add
again the customizations that it was to delete, and that it had
replaced, next to those that it has added.

Hold the interrupt while the commits are made, and raise it when the
import knows that a commit is made.  After the second commit nothing
is put back.  The signal is not blocked, only kept by a handler of
Python for that time, so that the programs which libsemanage runs for
the commit get it as before.  That is done only where the handler is
the one of Python that raises the interrupt.  A signal that is
ignored, as for a command that a shell runs in the background, stays
ignored, and a handler that the caller has set is left alone.

The test sends the signal as each of the two commits returns, with
that handler set, and another one with the signal ignored.

Fixes: 3c64392f1850 ("semanage: import: put back what was deleted when the import fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/semanage                 | 42 +++++++++++++-
 python/semanage/test-import-deletions.py | 71 ++++++++++++++++++++++++
 2 files changed, 110 insertions(+), 3 deletions(-)

diff --git a/python/semanage/semanage b/python/semanage/semanage
index 3b5b8734ff3e..aeda1c71f776 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -29,7 +29,9 @@ import io
 import os
 import re
 import seobject
+import signal
 import sys
+import threading
 import traceback
 
 PROGNAME = "selinux-python"
@@ -859,6 +861,31 @@ def mkargv(line):
     return ret
 
 
+@contextlib.contextmanager
+def interruptHeld():
+    # An interrupt that arrives while libsemanage makes a commit is raised
+    # when the call returns, before the caller could note that the commit
+    # is made. Hold it until the block is left, where that is known. That
+    # is done for the handler of Python which raises the interrupt, and
+    # for no other. The programs that the commit runs get the signal as
+    # they always do.
+    seen = []
+    old = signal.getsignal(signal.SIGINT)
+    if old is not signal.default_int_handler or threading.current_thread() is not threading.main_thread():
+        # The signal is ignored, as for a command that a shell runs in
+        # the background, or the caller has a handler of its own: no
+        # interrupt is raised for it. Or no handler can be set here.
+        yield
+        return
+    signal.signal(signal.SIGINT, lambda signum, frame: seen.append(signum))
+    try:
+        yield
+    finally:
+        signal.signal(signal.SIGINT, old)
+    if seen:
+        raise KeyboardInterrupt
+
+
 def handleImport(args):
     trans = seobject.semanageRecords(args)
 
@@ -900,14 +927,20 @@ def handleImport(args):
     # commit is made is raised when it returns, before anything here
     # could note that it was made. Whether it was is found in the store,
     # where restoreDeleted() looks for the records.
+    #
+    # Once the second commit is made there is nothing to put back. An
+    # interrupt is held while it is made, so that this is known when the
+    # interrupt is raised, and while the first one is made as well.
     kinds = [i for i in manageditems if any(mkargv(l)[0] == i for l in deleteCommands)]
     before = customizations(args, kinds)
     removed = []
+    imported = False
     try:
         importHelper(deleteCommands)
         kept = set(customizations(args, kinds))
         removed = [l for l in before if l not in kept]
-        trans.finish()
+        with interruptHeld():
+            trans.finish()
         trans.start()
         # The policy has the default values of the booleans only now
         # that the removal of their customizations is committed. A
@@ -916,9 +949,12 @@ def handleImport(args):
             seobject.booleanRecords(args).reset_deleted()
 
         importHelper(commands)
-        trans.finish()
+        with interruptHeld():
+            trans.finish()
+            imported = True
     except (SystemExit, ValueError, OSError, KeyboardInterrupt):
-        restoreDeleted(trans, args, kinds, before, removed)
+        if not imported:
+            restoreDeleted(trans, args, kinds, before, removed)
         raise
 
 
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 22064047370f..71bc0b67cd8c 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -12,8 +12,10 @@ import importlib.util
 import io
 import os
 import shutil
+import signal
 import sys
 import tempfile
+import time
 import types
 import unittest
 from unittest import mock
@@ -556,6 +558,75 @@ class ImportDeletionsTests(unittest.TestCase):
         self.assertEqual(self.specs(), specs)
         self.assertEqual(self.logins(), {"www-data": "test_u"})
 
+    def test_interrupt_as_a_commit_is_made(self):
+        # The signal arrives while libsemanage makes a commit of the
+        # import. Python would raise the interrupt as the call returns.
+        # It is raised when the import knows that the commit is made:
+        # after the first commit the deletions are put back, and after
+        # the second one nothing is, as the import is through.
+        exported = self.customize()
+        args = types.SimpleNamespace(noreload=True)
+        finish = seobject.semanageRecords.finish
+        # The handler of Python that raises the interrupt is set here:
+        # the tests can have been started with the signal ignored. The
+        # one that was there is put back afterwards.
+        self.addCleanup(signal.signal, signal.SIGINT, signal.getsignal(signal.SIGINT))
+        signal.signal(signal.SIGINT, signal.default_int_handler)
+
+        def interrupted(at):
+            commits = []
+
+            def finish_and_signal(records):
+                finish(records)
+                commits.append(1)
+                if len(commits) == at:
+                    os.kill(os.getpid(), signal.SIGINT)
+                    # where a handler of Python runs
+                    time.sleep(0)
+
+            stderr = io.StringIO()
+            with mock.patch.object(sys, "stdin", io.StringIO("fcontext -D\nlogin -D\n" + SRV_DATA)), \
+                    mock.patch.object(sys, "stderr", stderr), \
+                    mock.patch.object(sys, "stdout", io.StringIO()), \
+                    mock.patch.object(seobject.semanageRecords, "finish", finish_and_signal), \
+                    self.assertRaises(KeyboardInterrupt):
+                command.handleImport(args)
+            self.assertIs(signal.getsignal(signal.SIGINT), signal.default_int_handler)
+            return len(commits), stderr.getvalue()
+
+        commits, stderr = interrupted(2)
+        self.assertEqual(commits, 2)
+        self.assertNotIn("restoring the local customizations", stderr)
+        self.assertEqual(self.specs(), ["/srv/pg-data(/.*)?"])
+        self.assertEqual(self.logins(), {})
+
+        deleteall = "".join("%s -D\n" % kind for kind in command.manageditems)
+        self.do_import(deleteall + "".join(line + "\n" for line in exported), self.specs)
+        self.assertEqual(command.customizations(args), exported)
+        commits, stderr = interrupted(1)
+        self.assertEqual(commits, 2)
+        self.assertIn("restoring the local customizations", stderr)
+        self.assertEqual(command.customizations(args), exported)
+
+    def test_ignored_interrupt_stays_ignored(self):
+        # A signal that is ignored stays ignored, as for a command that
+        # a shell has started in the background: the import is not
+        # interrupted by it, and the signal is ignored afterwards.
+        self.customize()
+        finish = seobject.semanageRecords.finish
+        self.addCleanup(signal.signal, signal.SIGINT, signal.getsignal(signal.SIGINT))
+        signal.signal(signal.SIGINT, signal.SIG_IGN)
+
+        def finish_and_signal(records):
+            finish(records)
+            os.kill(os.getpid(), signal.SIGINT)
+            time.sleep(0)
+
+        with mock.patch.object(seobject.semanageRecords, "finish", finish_and_signal):
+            seen = self.do_import("fcontext -D\nlogin -D\n" + SRV_DATA, self.specs)
+        self.assertEqual(seen, [[], ["/srv/pg-data(/.*)?"]])
+        self.assertEqual(signal.getsignal(signal.SIGINT), signal.SIG_IGN)
+
     def test_failed_load_restores(self):
         # The policy with what the import adds is refused when it is
         # loaded, and libsemanage cannot move its store out of the way:
-- 
2.56.1

