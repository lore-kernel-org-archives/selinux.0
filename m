Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492042;
	b=KUYaO80lbXElSCatKtlmVlUu8bpenpNs+y4k4RhlkNJXv2GsCkUqOGDiZZgaeQmt2kxF
	 SWPuQ6xugEIVkMN1dXL6gdARZgeVKdSQUc3PELrcMOTkDp8l+bMMXSPkyAw/BLl0n8r2N
	 4DCD+Qe/sbEz953EGCsjYljHV+B2gT3cARqb0G8nVMn+qpn4tuC+deCWBGzYSH94Mydhm
	 3klz+jC5UtWZfs+SND831YFSwRuZLVCrT5PX6f/GJ9M6Y8mJZfD6QRGvuz1fQFnNYJcVs
	 yW5ZIjpgwxGMISJSN5oYo5Ehz9cFyAoFXMCwDKYqKgyHO9HSAi+mNweGUlALqCk2u4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z/RUyOcICRSyefSx9SuwGDoY0wGOJVVZ6rSJuBWdNl0=;
	b=X2oRmI9TLL7hgPC566O0i4Ebrw08PjPlIfCnI1f8x6rSk66PD2uNhO1/OZ3xRqb7ZEC9
	 eF+Woop7LQ4UYtrD3rMB+lYrMOsmnv08wVcR1CggFAAXB+qFX9ugMcpF+9PhWAQotup7v
	 ot/mLm7BYgbDCQmdLiZbY033T4nS/7Bx129ILSoZERXaFJ6vlM8tkauKxHu+8ZANvF+Ff
	 BQYA7z6ecY8PF/PhhUsUzteEyYg6jDGrBGdjfh4pRczZZxoR9/3mq6fFHI4tUv236sAb4
	 Pe2paS6RSCi9GnKHtYxLLsuIQbT6qwv9GeG5ZTYKG00q1YpIuakBku5m25uNAsivBag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sV4Jmx1m;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793E2606A683
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793E2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sV4Jmx1m
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94b0361b7cfso551572485a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492041; x=1799096841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/RUyOcICRSyefSx9SuwGDoY0wGOJVVZ6rSJuBWdNl0=;
        b=sV4Jmx1mSYvMGBCGGqT7i3gsFQq7yJ14bjF65Y2ut0fg8X2oosQlgD2oFaN+X6eXe5
         E3AVwVXn1E4MB6braaAhVTOAuTcgfNSKE6zSp4XZbwd3ck1X4Qxm35j07SBhIiMhUAV7
         Gi5F/55oU75B4ZRc3FP3/qzMFTAkwItV90gO4f/ytJ6jY6vZ6H0Lsdqwb2yKtVFCIbwT
         z6iorwHK390aNjJ291Lj6SLh796zzNczbhK7WFKaOAk+xMHC5ZWCTgfc1oNb0IywAioR
         ctvUzEwkpjVuAeBUhLUZJPSv1DNNyM/ZqJ20/1eBuHr6C18QPVG6fExueiANC+f0LJL/
         W7cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492041; x=1799096841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z/RUyOcICRSyefSx9SuwGDoY0wGOJVVZ6rSJuBWdNl0=;
        b=CMw3dCqt0/olFvRZuR5W40GMPbvnNfgolDtimjDWWhpVsA8nS7g0Z/I1YoQluutaEF
         5xH5CGjR5tBGGZS/rPX5rJaTI8s1Ui2WctrHur92DU9WsfJB8ONPS6FhuampeDCP6ND7
         5NbkJoj3rH7zEYtBHxubf7MmPzbqUxOEjBlnda462KSYCWGQ0wXWlwOJ7JMyfz+KXBFE
         JzdN3ySfThdGy8BK/msUOy8MJUdYCNmIUbO6eDb29RLQIij9qkNBfsZTaLAyCHKZO6A4
         Kyb7jumwp09x0SeXUBEVw7Kz+lT5T52HK7HLRpWyAXnBHOQe3w3H5GnJVwoIe/cjq6zq
         kPgg==
X-Gm-Message-State: AB4q+uFDXNd1fx0CzHlEbDZocpzfZWvxg0ChEfPiZY9ZOH7PwvZmlGKB
	q92CU8OK8ft+mlg75TDgm3Z/ATVAArBaZqt05zXfZ9BBNOTEwAHIFVDH5a5Flu7C
X-Gm-Gg: AZFdTZd5h7E273HoXvftWHVhK8lHwNmhqXOXucQKgZRAGQ7p+4Df+v9VIp9bi+MRxEl
	3Y+SVOq26SRWPF+AkEglNj69RHwzEE02QMmS4EwZUuXaOa35MwrFXCQdo/33mNgKfc0VFlJ04ou
	RC84OrBHpL9ne7psNYs5UoIguHgZFc3of3PaEVhEka3J2HTsMQSmPWufEXZSh016lcqULtZRpbC
	fItAuLX+J82L1v5H+E7+6yU66KwxnQWZPV1gXTSVgPknf/Tz/gD5cDhgcq+5Vs2rzvH4EEG5/9F
	Ye8Xfis0I+hqHhNkK4VsYGwBp5eFb6rttXiICBsZAF5H22CyB/TBp1MEU0q86Q/0Xt/6VKME4qj
	TonL5y/aqAmwsnsYv3YiOx68g9k7de3X9hEDP2cze9WFWKfwgpdqO8s0Qj4OG5EAMPKBe7gBlsl
	QCcgqLiwHOx4yh4Za6zgMhHHcReRy+XA/i/+A8vOOJkpuYxf77bUB75jU6Y2KBsV0QFE7+XBDBW
	eyCyMJHvpulFE1YQuV6+SV+2qCx49ieL28FYyEpQ4CDwVQO84Qr+JnZq3uaQ2ubNkg2+6iglpiU
	3pgW2UBvL9sUs/RGjAN/t8SHxU/O7qO2p1doJD3TnZEP90pacIOE3VhrTn3gkDDZ4w3rBfZ+itV
	VEvpnrJjFsP6Wscq6c+g/xCpbV/Q6vNfz5X79WU9YAURrVGBjuCPavGtGp0r6L72T1WDPaEijWU
	tFby2jZUtcqzKmXrjZo+Y0VPAkcCg1wmSaAMT39GwJ0flgS+tkeHaXPTtG7S8HXOKPmmpJ
X-Received: by 2002:a05:620a:4628:b0:94c:b7c7:dba7 with SMTP id af79cd13be357-9562b365ddbmr3583760385a.55.1798492041243;
        Mon, 28 Dec 2026 13:07:21 -0800 (PST)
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
Subject: [PATCH 019/423] sandbox: end the sandbox and wait for seunshare after an interrupt
Date: Mon, 28 Dec 2026 15:59:30 -0500
Message-ID: <20261228210648.3758819-19-stephen.smalley.work@gmail.com>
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

On Ctrl-C, sandbox -M or -X stopped waiting for seunshare, removed the
directories of the sandbox and exited with status 0. seunshare only
passes the interrupt on, and the program in the sandbox need not end on
it. The program then ran on behind the next prompt of the shell, with
the terminal of the user, where it could take what the user typed.
SIGTERM, SIGQUIT and SIGHUP had the same result.

After an interrupt, send SIGTERM to seunshare, which now kills the
sandbox on it, and wait until seunshare has exited before cleaning up.
Further signals do not cut the wait short.

A signal that comes while seunshare is being started, after it exists
but before sandbox has it to end and to wait for, would leave it
running in the same way. Block the signals around the start; seunshare
empties the signal mask that it inherits.

If the SIGTERM cannot be sent, say so and wait for seunshare all the
same. Should sandbox ever not know that seunshare is gone, it leaves
the files and the directories of the sandbox alone and fails.

Reference: ANT-2026-JEIOPY62
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                |   1 +
 sandbox/sandbox                 |  59 +++++++++-
 sandbox/sandbox.8               |   8 ++
 sandbox/tests/test_interrupt.py | 183 ++++++++++++++++++++++++++++++++
 4 files changed, 248 insertions(+), 3 deletions(-)
 create mode 100644 sandbox/tests/test_interrupt.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index 51b1731d03c6..6f0eb5d738e3 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -55,6 +55,7 @@ test: seunshare tests/fail_caps.so
 	@$(PYTHON) test_sandboxX.py -v
 	@$(PYTHON) tests/test_save_prompt.py -v
 	@$(PYTHON) tests/test_seunshare_signals.py -v
+	@$(PYTHON) tests/test_interrupt.py -v
 
 clean:
 	-rm -f seunshare *.o *~ tests/*.so
diff --git a/sandbox/sandbox b/sandbox/sandbox
index 4fe7a0086f0d..7ba25a0d3a2a 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -77,6 +77,37 @@ def sighandler(signum, frame):
     raise KeyboardInterrupt
 
 
+# The signals that end sandbox, see sighandler()
+INTERRUPTS = (signal.SIGINT, signal.SIGHUP, signal.SIGQUIT, signal.SIGTERM)
+
+
+def end_sandbox(seunshare):
+    """End the sandbox after an interrupt and wait until seunshare, which
+    cleans up after it, is gone. Return whether it is."""
+    # seunshare only passes an interrupt on, and the program need not end on
+    # it. On SIGTERM it kills what is left of the sandbox.
+    signal.signal(signal.SIGINT, signal.SIG_IGN)
+    reported = False
+    while True:
+        try:
+            try:
+                seunshare.send_signal(signal.SIGTERM)
+            except OSError as e:
+                # The sandbox goes on, and so does the wait for it.
+                if not reported:
+                    sys.stderr.write(_("Could not end the sandbox: %s; waiting for it to end\n") % e)
+                    reported = True
+            seunshare.wait()
+            return True
+        except KeyboardInterrupt:
+            # one of the signals of setup_sighandlers(), each of which
+            # comes through once
+            pass
+        except OSError as e:
+            sys.stderr.write(_("Could not wait for the sandbox: %s\n") % e)
+            return False
+
+
 def setup_sighandlers():
     signal.signal(signal.SIGHUP, sighandler)
     signal.signal(signal.SIGQUIT, sighandler)
@@ -824,6 +855,7 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
     def __execute(self):
         settings = None
         ended = False
+        running = False
         try:
             cmds = [SEUNSHARE, "-Z", self.__execcon]
             if self.__options.usecaps:
@@ -862,7 +894,22 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                 else:
                     cmds += ["--"] + self.__paths
                 settings = terminal_settings()
-                rc = subprocess.Popen(cmds).wait()
+                # A signal that came while seunshare is started would be
+                # raised with a seunshare that nothing ends or waits for.
+                # Hold the signals back until that is taken care of.
+                # seunshare empties the signal mask that it inherits.
+                mask = signal.pthread_sigmask(signal.SIG_BLOCK, INTERRUPTS)
+                try:
+                    seunshare = subprocess.Popen(cmds)
+                except BaseException:
+                    signal.pthread_sigmask(signal.SIG_SETMASK, mask)
+                    raise
+                try:
+                    signal.pthread_sigmask(signal.SIG_SETMASK, mask)
+                    rc = seunshare.wait()
+                except KeyboardInterrupt:
+                    running = not end_sandbox(seunshare)
+                    raise
                 ended = True
                 return rc
 
@@ -877,6 +924,11 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
             return os.WEXITSTATUS(rc[1])
 
         finally:
+            if running:
+                # Its program may still use the files and the terminal.
+                sys.stderr.write(_("The sandbox may still be running: its directories are kept\n"))
+                return 1
+
             save_failed = False
             for i in self.__paths:
                 if i not in SAVE_FILES:
@@ -897,8 +949,9 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                         st = os.fstat(fd)
                         if stat.S_ISREG(st.st_mode) and st.st_mtime > mtime:
                             if not ended and not self.__options.X_ind:
-                                # The program may still run, and could
-                                # answer on the terminal that it shares
+                                # Behind a seunshare which does not end the
+                                # sandbox, the program may still run, and
+                                # could answer on the terminal that it shares
                                 raise OSError(_("the sandbox was interrupted"))
                             savefile(fd, i, self.__options.X_ind, settings)
                     finally:
diff --git a/sandbox/sandbox.8 b/sandbox/sandbox.8
index fb1666bdedee..dae50ef26b31 100644
--- a/sandbox/sandbox.8
+++ b/sandbox/sandbox.8
@@ -16,6 +16,14 @@ Run the
 application within a tightly confined SELinux domain.  The default sandbox domain only allows applications the ability to read and write stdin, stdout and any other file descriptors handed to it. It is not allowed to open any other files.  The \-M option will mount an alternate homedir and tmpdir to be used by the sandbox.
 .PP
 Without \-M or \-X, processes started by the application may keep running, and keep using the terminal, after sandbox exits. Use \-M when running untrusted applications from a terminal.
+.PP
+When
+.BR seunshare (8)
+starts the application, an interrupt from the terminal, SIGTERM, SIGQUIT or SIGHUP ends the sandbox:
+.B sandbox
+has
+.BR seunshare (8)
+kill all its processes and waits for that before it cleans up and exits. Without \-X, files that the application changed are then not copied back, and the edited copies are kept.
 
 If you have the
 .I policycoreutils-sandbox
diff --git a/sandbox/tests/test_interrupt.py b/sandbox/tests/test_interrupt.py
new file mode 100644
index 000000000000..a873c0625c0b
--- /dev/null
+++ b/sandbox/tests/test_interrupt.py
@@ -0,0 +1,183 @@
+"""Check that an interrupted sandbox ends the sandbox and waits for seunshare.
+
+A stand-in takes the place of seunshare. Like seunshare, it does not end on
+SIGINT, and on SIGTERM it takes a moment to end the sandbox before it exits.
+"""
+import importlib.machinery
+import importlib.util
+import os
+import shutil
+import signal
+import sys
+import tempfile
+import time
+import unittest
+
+import selinux
+
+HERE = os.path.dirname(os.path.abspath(__file__))
+
+STAND_IN = """#!%s
+import os, signal, sys, time
+
+log = %r
+homedir = sys.argv[sys.argv.index("-h") + 1]
+
+def end(sig, frame):
+    time.sleep(1)
+    with open(log, "a") as f:
+        f.write("ended %%s\\n" %% os.path.isdir(homedir))
+    os._exit(137)
+
+signal.signal(signal.SIGINT, lambda sig, frame: None)
+for sig in (signal.SIGTERM, signal.SIGQUIT, signal.SIGHUP):
+    signal.signal(sig, end)
+# sandbox starts seunshare with its signals blocked
+signal.pthread_sigmask(signal.SIG_SETMASK, [])
+with open(log, "a") as f:
+    f.write("started %%s\\n" %% homedir)
+while True:
+    time.sleep(60)
+"""
+
+
+def load_sandbox():
+    path = os.path.join(HERE, "..", "sandbox")
+    loader = importlib.machinery.SourceFileLoader("sandbox_script", path)
+    spec = importlib.util.spec_from_loader("sandbox_script", loader)
+    module = importlib.util.module_from_spec(spec)
+    sys.dont_write_bytecode = True
+    loader.exec_module(module)
+    return module
+
+
+@unittest.skipUnless(selinux.is_selinux_enabled() == 1, "SELinux is required")
+class InterruptTests(unittest.TestCase):
+    def setUp(self):
+        self.dir = tempfile.mkdtemp()
+        self.log = os.path.join(self.dir, "log")
+        self.stand_in = os.path.join(self.dir, "seunshare")
+        with open(self.stand_in, "w") as f:
+            f.write(STAND_IN % (sys.executable, self.log))
+        os.chmod(self.stand_in, 0o755)
+
+    def tearDown(self):
+        shutil.rmtree(self.dir)
+
+    def read_log(self):
+        try:
+            with open(self.log) as f:
+                return f.read().splitlines()
+        except FileNotFoundError:
+            return []
+
+    def interrupt(self, then=None, at_start=False, deaf=False):
+        """Run sandbox -M in a process group of its own, send SIGINT to the
+        group as a terminal does, and then the signal "then" to sandbox.
+        With at_start, the SIGINT comes to sandbox while it starts seunshare
+        instead. With deaf, sandbox cannot send a signal to seunshare.
+        Return its exit status, what the stand-in logged up to its exit, and
+        whether the directories of the sandbox are left."""
+        pid = os.fork()
+        if pid == 0:
+            status = 1
+            try:
+                os.setpgid(0, 0)
+                sandbox = load_sandbox()
+                sandbox.SEUNSHARE = self.stand_in
+                popen = sandbox.subprocess.Popen
+
+                def interrupted_popen(args, **kwargs):
+                    p = popen(args, **kwargs)
+                    if args[0] == self.stand_in:
+                        while not self.read_log():
+                            time.sleep(0.05)
+                        os.kill(os.getpid(), signal.SIGINT)
+                        # its handler runs before this returns, if at all
+                        time.sleep(0.2)
+                    return p
+
+                def no_signal(self, sig):
+                    raise PermissionError(1, "Operation not permitted")
+
+                if at_start:
+                    sandbox.subprocess.Popen = interrupted_popen
+                if deaf:
+                    popen.send_signal = no_signal
+                sys.argv = ["sandbox", "-M", "/bin/true"]
+                sandbox.setup_sighandlers()
+                try:
+                    status = sandbox.Sandbox().main()
+                except SystemExit as e:
+                    status = e.code
+                except KeyboardInterrupt:
+                    status = 0
+            except BaseException as e:
+                sys.stderr.write("%r\n" % e)
+            finally:
+                os._exit(status)
+        group = pid
+        try:
+            deadline = time.time() + 30
+            while not self.read_log():
+                if os.waitpid(pid, os.WNOHANG)[0]:
+                    pid = 0
+                    self.skipTest("sandbox -M does not work here")
+                self.assertLess(time.time(), deadline)
+                time.sleep(0.05)
+            if not at_start:
+                os.killpg(pid, signal.SIGINT)
+            if then:
+                time.sleep(0.5)
+                os.kill(pid, then)
+            status = os.waitpid(pid, 0)[1]
+            pid = 0
+        finally:
+            if pid:
+                os.killpg(pid, signal.SIGKILL)
+                os.waitpid(pid, 0)
+        log = self.read_log()
+        try:
+            # a stand-in that sandbox has not waited for
+            os.killpg(group, signal.SIGKILL)
+        except OSError:
+            pass
+        os.unlink(self.log)
+        homedir = log[0].split(" ", 1)[1]
+        left = os.path.exists(homedir)
+        if left:
+            # the directories of a run may be in one made for the run
+            top = os.path.dirname(homedir)
+            if os.path.basename(top).startswith(".sandbox_"):
+                shutil.rmtree(top)
+            else:
+                shutil.rmtree(homedir)
+        return status, log[1:], left
+
+    def test_interrupt(self):
+        "Verify that sandbox has seunshare end the sandbox, waits, and then cleans up"
+        self.assertEqual(self.interrupt(), (0, ["ended True"], False))
+
+    def test_second_signal(self):
+        "Verify that another signal does not cut the wait short"
+        for sig in (signal.SIGTERM, signal.SIGHUP, signal.SIGQUIT):
+            with self.subTest(sig=sig):
+                self.assertEqual(self.interrupt(sig),
+                                 (0, ["ended True"], False))
+
+
+    def test_interrupt_at_start(self):
+        "Verify that an interrupt while seunshare is started still ends the sandbox"
+        self.assertEqual(self.interrupt(at_start=True),
+                         (0, ["ended True"], False))
+
+    def test_signal_not_sent(self):
+        "Verify that sandbox waits for a seunshare which it cannot signal"
+        # The SIGTERM, which sandbox passes on to its process group, ends
+        # the stand-in. The directories are there until then.
+        self.assertEqual(self.interrupt(signal.SIGTERM, deaf=True),
+                         (0, ["ended True"], False))
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

