Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492042;
	b=vL/WHnBL7IB+r4N7iYOoYinoI6VyStN3vtoJaTP+uYYC0SUosFhSo1VjX/6SuSrYBh+4
	 lA6x5JPgCr484gBTn/f40G7xRu/I51pnZS2KD7K48D3LbXtj4GZfVAX6uhzpWTJT5ck7T
	 wGxbd3vOwoXNBScBSK3XjwEeyKnCY/DQXDBSC9h5Aq4QPjXIN9XgEG1/JpFSb7mkD8Cvh
	 UuvWV2okPDbkBxtZP9Sw/nIKCjhKJNkaD9bGS/BN07hY7zmQQ5ZHu/OeF0oDUW6S+T0m8
	 vfhB9mLGVX9CeMtzW3YHUrAJ7XnWPPIuG1pLhRCmMr0F/UM2CK8F5UZWeclip+50Nww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lbW+S3qtjfxUv9GxYw81EaD6P0LX9J0dx3CkLdcRKP8=;
	b=kkshG69Sx94YSIPSAMKhuaxInSasMpeb52hPlL/p0pJzXmqqYP+59KAFzJtwprAAVxpT
	 XM0FwBgadfQXLSf9pHQyvXQjQvkT6GOfLRGYiKZlz4dUHVpdrxiCBoXkIIgZ18KVnaCxo
	 qShF6gaT/kAd3NTlAsQYUYY42jbcEZwNxZQX7niT43bUCvI3FCuGvCpv1IHnJf3ZDeT0s
	 ksOiyW63sAb1M/dj7pQ/7dXTaGL4uzXhia+Ug5NYTHX91H+B3W01MuscFJxiYShAM2Er9
	 M3IGoOH3NfhFOGM1u3gPeWPNoibxiVqRh7E1JNcDSnc51fCyOWHg+P4/sVWJGJ396og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqHK5NDi;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBCF606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADBCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqHK5NDi
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-953d77ea9dcso658785285a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492041; x=1799096841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbW+S3qtjfxUv9GxYw81EaD6P0LX9J0dx3CkLdcRKP8=;
        b=oqHK5NDiYA6+9eWkHCjIXh1Un/os76s0gAmzkmpybX8sYShVOAjzm7jwlXBk7jZePj
         jiBjN4Bnm0Q0HYUNsLz4YGR51SNjNXMlln/CTSNY6jnm1fCYnwOreox0b8ZBRXaHVf0U
         g5PO/YJ0iXgv1RuQmBFu2diXmUlkYXZ2+7binLi3C3wI1s6YrAMAYrYNRFlATqI4Pkjd
         n/hqcatb5KvsJCPowOmptafzRQEIPz+QzNj4q460+v7wH8O2d25myqdHzBSENy/YRJHH
         Rls7/MphJ4ecGF45XBTbIipnpg4XQXXt6dkp1eb8PyvdPHY5rsh3R0G5NEWpuUhVzhYX
         WDEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492041; x=1799096841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbW+S3qtjfxUv9GxYw81EaD6P0LX9J0dx3CkLdcRKP8=;
        b=L4rSUlPlSrbbfNdVihKN4n5nI/pw5YkkUcBx80M9oK+Q+W42M+pcvdW/6sFq+YJ+Pl
         32nXjwQmIs2GbjHx0s70qkm+2P1Aa4QTtF752OuHJ+lPOrHeKWv/bsNa9KUam9Mr6lZE
         1gDuVlf9/VOGiTRyi+UT+H3qb383NSByBojYVYrnOlVIbdyCAXhSz7yl2bm5qnzuhofH
         36uXrVtfS8ZY0cJ0C0xGJeWnGRi2TxX7S2JpWZDw2vepAJ44eGV3akYu5toTbYDO5mcU
         zP2r4KNuwERNO2HFRI58x6goIEo+wwKvigPZNBzT0THUNLtb8CAlAK0d5PU2kzE25q3w
         FK1Q==
X-Gm-Message-State: AB4q+uEemFZZ1U2rCj3XZi8KOUCIj1dxKd+gTfDbO21PRcyK33RYIf5Q
	dzJjhYzEmUwj5PFEZG/RCqbb/1jo9Wqx9nAhIK93qpGuvz5095NQFOtrjqvVLB1S
X-Gm-Gg: AZFdTZdtbIV/DyQa10IKDVxplNLErUo+f9BGEhuuZJua8aPkkqegkMLKAjsLWSqKRt9
	SbKkVKQbOFbldE/YYMoUBW1jwiOxtqr2fIcj/IC8nUJp/pIbNDiaUYYEqXyXZ4Y3ID1nMtGyxhj
	VVJnig7D70L812f3aoMjIfl7mdq5JmPqEhfHgQyJhngvmWm+uQb+bsTDTW5iGcQY3zG9whCWIOK
	yneSPobvpQ0BMUtrCI6OLqUD977ros+oCHJEhuLFQ9MVB5MdDIP/50XlnyE3yZDXNUS9nByvUa5
	sXiBUHSYJTZPvexg2Z+4RaTiKmdjLUVGcNYIS05MHxfVeIQMH/ZRTGY1wtPdFqcOJ1a+EdVK63o
	UCFzzeBXTbiHSulbjRCMLWP3c5DaN7EJD0HBa9c49UkaEYmuJhXOE/ydsf/23HCiJ2OVGM06HLw
	cgO4tL/uzfqXez/Us1N+GGT6NhOLTSN0S1oLx2a6hqWodchOZYIzaTYu91NO+H8csVKLI2u+0Ss
	JQWheQWmikH8DNtXcT2aTif4GGLgNlhvABVsSW9K9LbgOnwPdGOmJAim2xk0+wjp4OgSWhcuVk9
	wgyHOOok7xuOJ/1c25gYsL/rugTW415M1S+wLPZNw0JP/eJxgHN6UYiYFMbZjGjc90AqWvhXmhC
	yJ5BOl75/llZeux26Nbo6/+lCwoP1LofqzgwQUJg/bT7HrJYKP1NWnR5dJ6BkzaRvUszk5gr7a7
	NVbAJkX2escvahJdlAxpXSO4IMXkuEz997PwfK/cuzAaATBbPly2aT1hL3l8Z8hj1SZWpan3KZD
	Tox/GUbZUuWJ/t11A==
X-Received: by 2002:a05:620a:28d3:b0:951:df61:9d27 with SMTP id af79cd13be357-9562c6c9f83mr3817473285a.40.1798492040657;
        Mon, 28 Dec 2026 13:07:20 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:20 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 018/423] sandbox/seunshare: end the sandbox on SIGTERM, SIGQUIT and SIGHUP
Date: Mon, 28 Dec 2026 15:59:29 -0500
Message-ID: <20261228210648.3758819-18-stephen.smalley.work@gmail.com>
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

seunshare passes SIGINT on to the process group of the sandbox, and
dies of SIGTERM, SIGQUIT and SIGHUP. The sandbox is in a session of its
own and sees none of the three: it keeps running with the terminal it
was given, and the runtime copy of the -t directory stays in /tmp.

Passing these signals on would not do. The command need not end on a
signal, and the policy need not let seunshare signal its domain: the
Fedora policy lets the seunshare domains of confined users signal the X
sandbox domains, but not sandbox_t.

So kill the init of the PID namespace with SIGKILL on these three
signals. It is a process of seunshare, in the domain of seunshare, and
the kernel kills the rest of the namespace when it goes. seunshare
keeps waiting for it and then cleans up as it does after any other end
of the sandbox. A signal that comes before the sandbox exists is acted
on once it does, and one that comes while seunshare cleans up has no
effect.

SIGINT is still only passed on, so that a shell under seunshare keeps
its Ctrl-C.

Reference: ANT-2026-7E4KB7OP
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/seunshare.8                     |  5 ++
 sandbox/seunshare.c                     | 41 +++++++++++++---
 sandbox/tests/test_seunshare_signals.py | 64 +++++++++++++++++++++++++
 3 files changed, 103 insertions(+), 7 deletions(-)

diff --git a/sandbox/seunshare.8 b/sandbox/seunshare.8
index 9123ca2269e8..e355b314c1e4 100644
--- a/sandbox/seunshare.8
+++ b/sandbox/seunshare.8
@@ -24,6 +24,11 @@ exits, every process that is left in the namespace is killed.
 .B seunshare
 passes SIGINT on to the process group of the
 .IR executable .
+On SIGTERM, SIGQUIT or SIGHUP,
+.B seunshare
+kills all processes of the namespace. In either case it exits once the
+namespace is empty and it has cleaned up; a signal that arrives while it
+cleans up has no effect.
 
 .TP
 \fB\-h homedir\fR
diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index 3d45d37259e8..520a04be16bb 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -77,6 +77,7 @@
 
 static int verbose = 0;
 static volatile sig_atomic_t child = 0;
+static volatile sig_atomic_t ending = 0;
 
 static capng_select_t cap_set = CAPNG_SELECT_CAPS;
 
@@ -108,12 +109,26 @@ static int drop_privs(uid_t uid)
 }
 
 /**
- * If the user sends a siginto to seunshare, kill the child's session
+ * Pass an interrupt on to the process group of the sandbox, and end the
+ * sandbox on the signals that are to end seunshare. The command need not end
+ * on a signal, and the policy need not let seunshare signal its domain. The
+ * init of the PID namespace is a process of seunshare, though, and SIGKILL
+ * for it has the kernel kill all of the namespace.
  */
 static void handler(int sig)
 {
-	if (child > 0)
-		kill(-(pid_t)child, sig);
+	int saved_errno = errno;
+	pid_t pid = child;
+
+	if (sig != SIGINT)
+		ending = 1;
+	if (pid > 0) {
+		if (sig == SIGINT)
+			kill(-pid, sig);
+		else
+			kill(pid, SIGKILL);
+	}
+	errno = saved_errno;
 }
 
 /**
@@ -131,9 +146,14 @@ static int set_signal_handles(void)
 
 	(void)sigprocmask(SIG_SETMASK, &empty, NULL);
 
-	/* Terminate on SIGHUP */
-	if (signal(SIGHUP, SIG_DFL) == SIG_ERR) {
-		perror(_("Unable to set SIGHUP handler"));
+	/*
+	 * End the sandbox on these, also when the caller ignores them, and
+	 * stay to clean up after it.
+	 */
+	if (signal(SIGHUP, handler) == SIG_ERR ||
+	    signal(SIGTERM, handler) == SIG_ERR ||
+	    signal(SIGQUIT, handler) == SIG_ERR) {
+		perror(_("Unable to set signal handlers"));
 		return -1;
 	}
 
@@ -985,11 +1005,14 @@ static int sandbox_init(void *arg)
 	pid_t cmd_pid = -1;
 
 	/*
-	 * PID 1 of the new namespace. The handler of seunshare is not for
+	 * PID 1 of the new namespace. The handlers of seunshare are not for
 	 * this process nor for the command. It handles no signal, so that
 	 * nothing in the namespace can end it.
 	 */
 	signal(SIGINT, SIG_DFL);
+	signal(SIGTERM, SIG_DFL);
+	signal(SIGQUIT, SIG_DFL);
+	signal(SIGHUP, SIG_DFL);
 
 	/*
 	 * Take a new session, so that the terminal signals seunshare alone
@@ -1506,6 +1529,10 @@ int main(int argc, char **argv)
 	/* The sandbox runs on a copy of it. */
 	munmap(stack, 2 * SANDBOX_STACK_SIZE);
 
+	/* A signal that came before child was set found nothing to end. */
+	if (ending)
+		kill(child, SIGKILL);
+
 	if (drop_caps() == -1) {
 		/*
 		 * The sandbox is running, and the caller is told that it
diff --git a/sandbox/tests/test_seunshare_signals.py b/sandbox/tests/test_seunshare_signals.py
index bbc40b88e5c1..048ed421cfa0 100644
--- a/sandbox/tests/test_seunshare_signals.py
+++ b/sandbox/tests/test_seunshare_signals.py
@@ -14,6 +14,7 @@ import pwd
 import signal
 import subprocess
 import sys
+import time
 import unittest
 
 UNSHARE = ["unshare", "--user", "--map-root-user", "--mount",
@@ -21,6 +22,7 @@ UNSHARE = ["unshare", "--user", "--map-root-user", "--mount",
 HOME = pwd.getpwuid(0).pw_dir
 TMPDIR = "/tmp/seunshare-test"
 KILLED = 128 + signal.SIGKILL
+ENDING = (signal.SIGTERM, signal.SIGQUIT, signal.SIGHUP)
 
 PROLOGUE = """
 import os, signal, sys, time
@@ -41,6 +43,7 @@ def interrupted(sig, frame):
     os._exit(5)
 """
 DEFAULT = "dispositions(signal.SIG_DFL)"
+IGNORE = "dispositions(signal.SIG_IGN)"
 # a descendant in a session of its own, which no signal for the process group
 # of the sandbox reaches; the command goes on once it is ready
 DAEMON = """
@@ -241,6 +244,67 @@ class SeunshareSignalTests(unittest.TestCase):
         finally:
             with open(limit, "w") as fd:
                 fd.write(saved)
+    def test_ending_signals(self):
+        "Verify that SIGTERM, SIGQUIT and SIGHUP end a command which does not handle them"
+        for sig in ENDING:
+            with self.subTest(sig=sig):
+                box = Seunshare(DEFAULT, "ready()")
+                box.send(sig)
+                self.assertEqual(box.result(), (KILLED, b""))
+
+    def test_ending_signals_ignored(self):
+        "Verify that SIGTERM, SIGQUIT and SIGHUP end a command which ignores them"
+        for sig in ENDING:
+            with self.subTest(sig=sig):
+                box = Seunshare(IGNORE, "ready()")
+                box.send(sig)
+                self.assertEqual(box.result(), (KILLED, b""))
+
+    def test_ending_signals_reach_other_sessions(self):
+        "Verify that nothing of the sandbox is left in a session of its own"
+        for sig in ENDING:
+            with self.subTest(sig=sig):
+                box = Seunshare(IGNORE, DAEMON, "ready()")
+                box.send(sig)
+                self.assertEqual(box.result(), (KILLED, b""))
+
+    def test_interrupt_does_not_end(self):
+        "Verify that seunshare waits for a command which ignores SIGINT"
+        box = Seunshare(IGNORE, "ready()")
+        box.send(signal.SIGINT)
+        self.assertTrue(box.running(1))
+        box.send(signal.SIGTERM)
+        self.assertEqual(box.result(), (KILLED, b""))
+
+    def test_repeated_signal(self):
+        "Verify that seunshare still cleans up when the signal comes twice"
+        box = Seunshare(IGNORE, "ready()", tmpdir=True)
+        box.send(signal.SIGQUIT)
+        box.send(signal.SIGQUIT)
+        self.assertEqual(box.result(), (KILLED, b""))
+        self.assertEqual(glob.glob("/tmp/.sandbox-*"), [])
+
+    def test_early_signal(self):
+        "Verify that a signal during the start of seunshare leaves nothing behind"
+        for delay in range(0, 60, 2):
+            with self.subTest(delay=delay):
+                box = Seunshare(IGNORE, "ready()", tmpdir=True, wait=False)
+                time.sleep(delay / 1000)
+                box.send(signal.SIGTERM)
+                status, output = box.result()
+                # seunshare dies of the signal until it has its handlers
+                self.assertIn(status, (-signal.SIGTERM, KILLED))
+                self.assertIn(output, (b"", b"ready\n"))
+                self.assertEqual(glob.glob("/tmp/.sandbox-*"), [])
+
+    def test_cleanup(self):
+        "Verify that the -t directory is copied back and the runtime copy removed"
+        box = Seunshare("open('/tmp/made', 'w').close()", IGNORE, "ready()",
+                        tmpdir=True)
+        self.assertNotEqual(glob.glob("/tmp/.sandbox-*"), [])
+        box.send(signal.SIGTERM)
+        self.assertEqual(box.result(), (KILLED, b""))
+        self.assertTrue(os.path.exists(os.path.join(TMPDIR, "made")))
         self.assertEqual(glob.glob("/tmp/.sandbox-*"), [])
 
 if __name__ == "__main__":
-- 
2.56.1

