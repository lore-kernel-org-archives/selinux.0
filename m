Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492039;
	b=CcQ2DKZ8sFgS1krTZ3MNm1VNxl9RK/gImDFkDjX5Vikwo/6XFB/+flWj1Aw1rPXWKCvd
	 xm5PfoKqzFZ8T4BrZs0uwZyYx9B0Ii2SAbUDswepPyVtrJdpjZgMALtxDooNO7fNO6f3q
	 64D0hF6m58/Tcbie1+FYzg8YamIww4o9WKAKzbCzteKT0Ep4g4AGLiArmLWO8sv60inQH
	 qc+cfLTPhhq5QS/LL3/zxEq9BUZM662TqoHkTVfjq/b3PXx7rVmd49D/977x2mmVsJ+gN
	 +5bDQTO7qEAy2ssVeIk0uGgqjB+G46gahIe/TEuZkvLn7U7qlJ7CD4S6Bcy/gQcbzyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1xDQcxuPCmFdkYS1+WJWraS9DJd74c76wcLi97mKQuY=;
	b=nUAb+qBKhu5pzNFD3X9mbEi2GBUhYfg6QkSP7xUvTaN6to8789G1LrGI/b2fzE+QsNtF
	 R+tdm283/Qhr0+dV1rnuk5du6AFUAmTAJxndqnIT9VYllBgHs1BYKnPwwRwjK1/eycgl8
	 WSERzWPfiRYQr8f6hc7UhbOZMUzHQH2IQlw+3iOfqpOldXbfFzonf4RD0SUMtS+x/y19W
	 tQ47Kj7ZC3XXDSMJO1j276CFtjozOjxbfFKTL9IH4/BsQqIS1lGG2IwXX0ieqQw9JD/nP
	 szLSkqMZqHsoqNHDSxJb4BWpgawAS7J4JAox6vJijhfdYRIz+HzgIjXWQKz852rLNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oni2rV7O;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99446606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99446606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oni2rV7O
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-953020da262so852461085a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492038; x=1799096838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1xDQcxuPCmFdkYS1+WJWraS9DJd74c76wcLi97mKQuY=;
        b=Oni2rV7OwOcjQMik9nA1AGMEWXowNC4zPp0tYAUPnhTsLkh9vISkx7LUDz7CuEJKrm
         RHmPEvHa787rJmdLehaQBxIV2Q3Fi5zT8ELOnOHm2bPmmV3HkGrStXHFW2z2G9IB77Ki
         MkdZ/UxdzcdjuFvC4pPPppY8Pw9lsSv2F3mX2V3Xvlg8DTY3CD8EBOULfJ3rwuu5FrZM
         gCShpcdCf4MVB36sMGRCHNta0IFLiEeDiXd24MP+eknQYF5dTp+XMojxUO9HQNFs80kF
         dY+UB1v1FM0mQ8FuMrAF6p+QbOQKXM/Du3QdA8BuUBKQCh/wYPhAlEDILQFw5EzWSIy7
         G1yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492038; x=1799096838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1xDQcxuPCmFdkYS1+WJWraS9DJd74c76wcLi97mKQuY=;
        b=aw4Bcn6o4OUIE83vcpNuLSJJA9Sz+j8DyVfKUGZZScplq9IKyMxx6u1JHoNKfQcoxz
         wUWdzoaZ8iSwdh0qHHpOjRacJKmZdSBOKA8wBybZhi61v5tEc5o7GS70pLSKPg40IfD3
         lqr2ompeMxbzFW+mU5q53FU4p3bhhq//C8QpiKPU/siBvLx6voWE2s7xCf1wJ/xC5UDL
         qvi/1jNR20JxKfC/YZoF9gGqAUBVprrULWO/eDEMWVXdahmwOyzLGKA7yVcSwR0fYlbN
         0tav+PNwREIpOb2JMlszCu2tvFAfQqiNAEl8RGvB/o7bKPeLnh9iOhTcPJNCPZLUwSTq
         1Q0w==
X-Gm-Message-State: AB4q+uHOGi0GN6FuVDaySTKpQyXAndyK/F4beeknrP9FMeiNXnA9QavU
	AFdDVcGnYfTnpi7B3tRzeWzsoKCu1baOsm1ngzDrmveq3/Us36bWJ/DjLK/IX/tB
X-Gm-Gg: AZFdTZeBPtz4UmBlrGy+rVR+54vjN9Svfw8sklApD03YhRFuVAGsc9DF5th2rfDNMeq
	6752pkCB6kiS2YDxue4RefHt7kqs5JSH8bzebpmSnbrVi5IgZTSYURbsHo+by1IUUCkQdosS+/4
	F4oq/vA+7lMKeZ98sZ52eZZF/ZY5FJIw7N33TFAOFpvlnIPzBwvfmmSd3tFQMYm1XoxklVrx0xp
	W77So2KeFggFMkIlUtdcKqdlkFvACbUCZc9PDKgvvzSMiwhapeShQNmCRvPnAU4IaxdNuuTofpO
	a2Ub1XwaBQVL308SSU4YFSsD9t0YhM21+egcpnYxGHLy31P1xA6OFqtk4YlBsoyu3fTejy0kEVt
	8QmG4HAYbXL9Hh7Au+FGOPSKdXa0NywIRzCw4IlbeYnvMFn3CdLJ/5fw9ZFTYRwbWR0rIH3bBdf
	xSAoUTfDpngfrMwleSLrhmgQ6MuhyairXnXlRUx+Aa7IspAKU79CIdvWSyKQ7xR5X5VWVk5ozUD
	c3sIlfPpitL4lPJ5E/ksVNBb+N2r9wM4eCOKO77vAqUgEPmx/IoLe7s1geNqr+u1ijipxary7iZ
	DqbZhQVusP7fioCsxSntDGt2k5V00oMHb9Ol+WP2aFZE4vk4mItdnQHffFonVKqZHnYtVxO4a5M
	4MhdBkC0nMByvDxt+kgd6IuZY7VpGTdEzkc9x3kCpqFL/DUps20GcsnQDTPgixu5yg9wtD9fuW/
	z29GeceXg1LsNlExAOzA9nnLHLkSnAQQv22Sxx4+cGQz3mbSfiQQ1LBb1SQ2IJrEPFCX1x
X-Received: by 2002:a05:620a:290c:b0:93f:43a4:a47e with SMTP id af79cd13be357-9562af804b2mr4087749185a.43.1798492037545;
        Mon, 28 Dec 2026 13:07:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:17 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 013/423] sandbox/seunshare: wait for the sandbox to exit, not for a ptrace stop
Date: Mon, 28 Dec 2026 15:59:24 -0500
Message-ID: <20261228210648.3758819-13-stephen.smalley.work@gmail.com>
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

Since commit 717463e8d514 ("sandbox/seunshare: run the sandbox in its
own PID namespace"), an intermediate process waits for the sandboxed
command, which is PID 1 of the new PID namespace, and relays its exit
status.  It called waitpid() once and took whatever was reported for
the exit of the command.

A command that calls ptrace(PTRACE_TRACEME) makes that process, its
parent, its tracer, and waitpid() reports the stops of a tracee as
well.  On the first signal or execve() of such a command the
intermediate process exited with status 255, which detached the command
and let it run on.  seunshare then returned, and with -t it removed the
runtime temporary directory, while the command was still running with
the caller's terminal as its stdin.

Wait until the sandbox has really exited.  Nobody would ever resume a
stopped tracee, so kill the sandbox when a stop is reported.  Wait for
any child, with __WALL: when a thread other than the leader called
PTRACE_TRACEME, its tracer has to reap that thread before the exit of
the leader is reported.

The policy has to allow the domain of seunshare to ptrace the sandbox
domain for PTRACE_TRACEME to succeed.  The Fedora policy allows this to
unconfined_t, which runs seunshare without a domain transition, and not
to the seunshare domains of the confined users.

The new test runs seunshare in a user namespace and is skipped where
unprivileged user namespaces are not available.

The test is skipped where a process cannot drop its capabilities the
way seunshare does, as in the user namespace of some containers: the
mounts that the test needs work there, and seunshare still cannot run.

Fixes: 717463e8d514 ("sandbox/seunshare: run the sandbox in its own PID namespace")
Reference: ANT-2026-SG3ZD2ZV
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                       |   3 +-
 sandbox/seunshare.c                    |  21 ++++-
 sandbox/tests/test_seunshare_ptrace.py | 123 +++++++++++++++++++++++++
 3 files changed, 144 insertions(+), 3 deletions(-)
 create mode 100644 sandbox/tests/test_seunshare_ptrace.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index ccf83eb08a5e..ed5147edb0dd 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -43,9 +43,10 @@ install: all
 	install -m 644 sandbox.conf $(DESTDIR)$(SYSCONFDIR)/sandbox
 	(cd po && $(MAKE) $@)
 
-test:
+test: seunshare
 	@$(PYTHON) test_sandbox.py -v
 	@$(PYTHON) tests/test_o_path.py -v
+	@$(PYTHON) tests/test_seunshare_ptrace.py -v
 	@$(PYTHON) test_sandboxX.py -v
 	@$(PYTHON) tests/test_save_prompt.py -v
 
diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index a1ffa6706b0a..3fd06436d551 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -1123,6 +1123,7 @@ int main(int argc, char **argv)
 			exit(-1);
 		}
 		if (sandbox > 0) {
+			pid_t pid;
 			int st;
 
 			/*
@@ -1136,8 +1137,24 @@ int main(int argc, char **argv)
 			signal(SIGTERM, SIG_IGN);
 			signal(SIGQUIT, SIG_IGN);
 
-			if (waitpid(sandbox, &st, 0) < 0)
-				exit(-1);
+			/*
+			 * Only the exit of the sandbox ends the wait. Any
+			 * thread of the sandbox can make this process its
+			 * tracer with PTRACE_TRACEME: waitpid() then also
+			 * returns for the stops of that thread, and the exit
+			 * of the sandbox is not reported until the thread has
+			 * been reaped, so wait for any child. Nobody would
+			 * resume a stopped tracee, so kill the sandbox.
+			 */
+			do {
+				pid = waitpid(-1, &st, __WALL);
+				if (pid < 0 && errno == EINTR)
+					continue;
+				if (pid < 0)
+					exit(-1);
+				if (WIFSTOPPED(st))
+					kill(sandbox, SIGKILL);
+			} while (pid != sandbox || WIFSTOPPED(st));
 			status_to_retval(st, st);
 			exit(st);
 		}
diff --git a/sandbox/tests/test_seunshare_ptrace.py b/sandbox/tests/test_seunshare_ptrace.py
new file mode 100644
index 000000000000..d83892b52a69
--- /dev/null
+++ b/sandbox/tests/test_seunshare_ptrace.py
@@ -0,0 +1,123 @@
+"""Check that seunshare does not return before a PTRACE_TRACEME command is gone.
+
+seunshare has to be run by root, so everything here runs as uid 0 of a user
+namespace. It is also a PID namespace, so that a process which a failing test
+lets escape is killed when the test run ends.
+"""
+import os
+import pwd
+import signal
+import subprocess
+import sys
+import unittest
+
+UNSHARE = ["unshare", "--user", "--map-root-user", "--mount",
+           "--pid", "--fork", "--kill-child"]
+HOME = pwd.getpwuid(0).pw_dir
+NO_PTRACE = 77
+
+PROLOGUE = """
+import ctypes, os, signal, sys, threading
+
+def traceme():
+    if ctypes.CDLL(None).ptrace(0, 0, 0, 0) != 0:
+        os._exit(%d)
+
+def traceme_in_thread():
+    thread = threading.Thread(target=traceme)
+    thread.start()
+    thread.join()
+""" % NO_PTRACE
+# SIGURG does nothing to an untraced process, yet it stops a traced one
+STOP = "signal.raise_signal(signal.SIGURG)"
+ECHO = "print(input())"
+
+
+def seunshare(*code):
+    """Return the exit status and what the command echoed once seunshare was gone."""
+    p = subprocess.Popen(["./seunshare", "-h", HOME, "--", sys.executable,
+                          "-c", "\n".join((PROLOGUE,) + code)],
+                         stdin=subprocess.PIPE, stdout=subprocess.PIPE)
+    status = p.wait(timeout=30)
+    if status == NO_PTRACE:
+        raise unittest.SkipTest("PTRACE_TRACEME is not permitted")
+    return status, p.communicate(b"typed later\n", timeout=30)[0]
+
+
+# The exit status of the probe below when the capabilities cannot be dropped:
+# not one that Python ends with for an error of the probe itself.
+NO_CAPABILITY_DROP = 77
+
+# What seunshare does first, see drop_caps() there.
+CAPABILITY_DROP = """
+import ctypes, sys
+NO_CAPABILITY_DROP = %d
+capng = ctypes.CDLL("libcap-ng.so.0")
+CAPS = 16    # CAPNG_SELECT_CAPS
+if capng.capng_have_capabilities(CAPS) != 0:    # CAPNG_NONE
+    capng.capng_clear(CAPS)
+    if capng.capng_lock() == -1 or capng.capng_apply(CAPS) == -1:
+        sys.exit(NO_CAPABILITY_DROP)
+""" % NO_CAPABILITY_DROP
+
+
+def require_capability_drop():
+    """Skip where a process cannot drop its capabilities the way seunshare
+    does, as in the user namespace of some containers: the mounts work
+    there, and seunshare still cannot run."""
+    status = subprocess.call([sys.executable, "-c", CAPABILITY_DROP])
+    if status == NO_CAPABILITY_DROP:
+        raise unittest.SkipTest("capabilities cannot be dropped here")
+    if status != 0:
+        raise RuntimeError("the probe of the capability drop failed")
+
+
+class SeunsharePtraceTests(unittest.TestCase):
+    @classmethod
+    def setUpClass(cls):
+        require_capability_drop()
+        # seunshare refuses a home directory that its caller does not own
+        if os.stat(HOME).st_uid != 0:
+            if subprocess.call(["mount", "-t", "tmpfs", "tmpfs", HOME]):
+                raise unittest.SkipTest("mount does not work here")
+
+    def assertKilled(self, result):
+        self.assertEqual(result, (128 + signal.SIGKILL, b""))
+
+    def test_untraced(self):
+        "Verify that a command which is not traced keeps its exit status"
+        self.assertEqual(seunshare("sys.exit(3)"), (3, b""))
+
+    def test_exit(self):
+        "Verify that a traced command which never stops keeps its exit status"
+        self.assertEqual(seunshare("traceme()", "sys.exit(3)"), (3, b""))
+
+    def test_signal_stop(self):
+        "Verify that a signal stop does not pass for the exit of the command"
+        self.assertKilled(seunshare("traceme()", STOP, ECHO))
+
+    def test_exec_stop(self):
+        "Verify that the stop on execve() does not pass for the exit of the command"
+        self.assertKilled(seunshare(
+            "traceme()",
+            "os.execl(sys.executable, sys.executable, '-c', %r)" % ECHO))
+
+    def test_thread_exit(self):
+        "Verify that the exit is still seen when a traced thread has ended"
+        self.assertEqual(seunshare("traceme_in_thread()", "sys.exit(3)"),
+                         (3, b""))
+
+    def test_thread_and_signal_stop(self):
+        "Verify that the kill is still seen when a traced thread has ended"
+        self.assertKilled(seunshare("traceme_in_thread()", "traceme()",
+                                    STOP, ECHO))
+
+
+if __name__ == "__main__":
+    if os.getpid() == 1:
+        os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
+        unittest.main()
+    elif subprocess.call(UNSHARE + ["true"]) == 0:
+        os.execvp(UNSHARE[0], UNSHARE + [sys.executable] + sys.argv)
+    else:
+        print("User namespaces are required for this test")
-- 
2.56.1

