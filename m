Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276036;
	b=iPQgz29CA8cs6aWjzw9KDESeimK5fMKEyldf80NPG5jOVj83Sy/3g1qm570AU8litxrs
	 5NFLYKPhquRe4WDCgglmrzGM3+ty9Zja5UQ17pI22HYeTvh+B1r99NRWRaZfIfK+WOdL4
	 MgrrakcsvnPPFcUDtxYvzWRoxxIxoDFBLmeBPMSkUeIHyBwaGc2DQWkOkSFZXKrMRB/fK
	 5tY8UksvoG35a8rXbmOa1A6jUofPyKf5stRu83vl5HyXWbJ72NNlSiK7CQ9isIGhQ+e9E
	 gKIcM09K3NUkR878ciHTnAOk1rak81OKS/46gHbkSgWdhGifebKxT26DvjGw2RnsqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T5GIrMmvyD8AG6Hhe7xeoFsnG+Hw0UHYKbRMJVTMiOc=;
	b=XFz18e/FaZB/YilHuPED6pNQN01l1JQjyJ7n61xBOFkAQbrwj5g0OV4VwfuBHLH9imo4
	 /VKB6pDUwpfoSYxyl8YtqGyiC2d8p+G2tzG4E7s6AOPBJRPHFfrTIIASaEGU4nXzcV77M
	 jNbAfFD2roeqBMsm+avD+u+zs50JhJkNataxYwomGGlXnmuc3AWtllpBux0CBsi7FVGjY
	 V7W1xgGbNvmLW4lrJeYfnuZmZEOSDGHCaa9uC7cRn/gtNCldnnf4x+lmcvvo3/19a3hgv
	 25ZnFPV+BdEWr3UaWeuBOk6Sd8PJ4ltIVKUIOd7P45Kv4rnQQE7Y2IDNSJPsgJj7ATw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJfZUW2Q;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73629606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73629606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJfZUW2Q
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c93485068so118341485a.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276035; x=1797880835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T5GIrMmvyD8AG6Hhe7xeoFsnG+Hw0UHYKbRMJVTMiOc=;
        b=hJfZUW2QFuPAIpomkYyWlx/JQpGla+1y/d+Bbbwvpxl+YaZ1AwyFwrWEQotoVlrE7Z
         XQXYU4nnmcF6IGu9m+b2GA6PPGdnlfYttyQ0hI3LgXUZJho2SPv4+zgjRZ2fhp41lPQE
         Vwh9OI43Mtwx7TdUi84KkbFyJZiM4KoxH8W6PbwYbKqla+eKw6ABUveYtxrfFY8dHvSI
         m97G9No2xorPqkBZgW7hhRUuV1b2BottcGkcK9d7W8hAVW/lKGZAbiMSTPmuFhVKjNul
         XTPXO7F2gG3FHdllZ1nlVs0Spjh/hZVgIKd7LtcSLnxwxQ3wseBh5GBG071Y2oOLwTew
         qN5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276035; x=1797880835;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5GIrMmvyD8AG6Hhe7xeoFsnG+Hw0UHYKbRMJVTMiOc=;
        b=CY2eMlM++6gD+FijwjGawj6Gz6lCH8pf4EIw81BJES5mRWjVU3At63voAViWkpCBqp
         3AAS9zxcOXGv4jEnvTmsRFDpR2I75Y3brQOhS5k1GOfYPb33bhSYDmBj3V41E4fKtlzV
         OJiTC7dFrWQIuU+VWRAw6ishjFqdWh95skmj3A4WFwFumlXM5HjeLYai/a7mHhf2k7wU
         j7Hk55iXmamJeSO7ulIoqpK4hPReU6gk3VfHAvE3RQMhsWq9bQhc2OtK7V5W5RUXmPCc
         /EfpollWTdrykEVoQ9T63Av+lr9HDU6DiLrOYzpo3cAoQjNBUQBv6jiDwilxNPSI87Rz
         4pHQ==
X-Gm-Message-State: APuU4Z+Ot5Ah63CYI7WZNIfEyDxyI0Jg3z4PjKOtPtBeDna9+faX7piB
	1WU6x4tDGNIRZyLfnoDCTRvLoa7SRPSo2y1Jk2DH6/697ekiKPHC7bAMFUEbW0Gd
X-Gm-Gg: AZFdTZfJ3RrwUX6k3wL/mviqwZBHM4dybl4QTH3MNysbB2s4O49g7mSYZGm7Prtm7tE
	O6pEdfrw48dWTXhmJyVQ2o+TFweueY6fNikyc/IyNM0R3IpTAwfmKf/wb9wvJeAQoS8rMYiYPSp
	Jru19rqKVcXxHUBelw8kEzyONMalss7Th5wOaaZ0Hyl1BujMVPR0JPi+x631JaNHPfp1/DKyXfa
	oKuk8U5ahHyZWG19j35zigliZtZIyJlyY8BumPyGjnBC7JWxeJTeTJnmTbfCXffz581NwQYBXNk
	ZLTN6PxQgwHO6WwoyjTGykHdOAPCTnOMMevhKYjzHGFqHf/GTxilxS3pg65UgKRnQNCPWbozw1b
	pNr9yEY+cSkcCfSvYP9JnuyGtfGQELIN84noshARrEvCGDR2lXEh7CRzKYYNswEacMm0C0BGvqg
	vsstaRhDgTvbm5EppXFGtvUg/2gSBRpYXhWoKN0Oaww2SfKrpoMqsScFlTT3/akbsjuKuKYCXyv
	Wurvsdbvx48Wx7I99+2Q0JdVfi66lZurjsVX1sTZ2xkNMa4CF3rUgHiqyqt6KObEWWytgXAwVOn
	mxrFWdyuUidjvz8IasHQX1rb2FM4TJ6olS5JZMcbL2nm1x4hY9Tf/DuxlF0Q6jGSN4OhHT/P9aV
	qKwFKsxTBc9UxL5AEXjEbIGE+g8n6eYq/am5JDp5Q0+7sRXakXuZJxFe9JobLVDdrs5b8Byx64q
	k2XQF3nm7D3wRKDzln5le9nkPCbNr5ZP/UM2heFil3P5q2+7aQtW/LaWLzXOnoYxmNgriY
X-Received: by 2002:a05:620a:7013:b0:94c:738e:a0d8 with SMTP id af79cd13be357-94c738ea5ddmr1002712385a.28.1797276035269;
        Mon, 14 Dec 2026 11:20:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c00b6sm467972185a.28.2026.12.14.11.20.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:20:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH] sandbox: kill what the command leaves behind in the default path
Date: Mon, 14 Dec 2026 14:20:19 -0500
Message-ID: <20261214192019.217903-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Without -M or -X, sandbox forks, puts the command in a session of its
own and runs it with the caller's terminal as stdin, stdout and stderr,
then returns as soon as that one process has exited. A process the
command forked can stay behind with the terminal still open. As it is
in another session, the terminal is not its controlling terminal and
job control does not stop it from reading, so it can read what the user
types after sandbox has returned, e.g. a password at a later su prompt,
which its blocked read() gets before su does.

The -M and -X paths do not have this problem since commit 717463e8d514
("sandbox/seunshare: run the sandbox in its own PID namespace"), but a
PID namespace takes privilege that sandbox does not have in the default
path. Instead, make sandbox a child subreaper before it forks, so that
orphaned descendants of the command, including ones that called
setsid(), become its children. Once the command has exited, or sandbox
is interrupted, SIGKILL every remaining child, found in
/proc/self/task/*/children, and reap them until none is left; the
children of a killed process are re-parented to sandbox and found on
the next pass. On a kernel built without CONFIG_PROC_CHILDREN, where
those files do not exist, find the children by their parent pid in
/proc/*/stat instead; a child whose stat the caller may not read is
then missed by the kill, but sandbox still waits for it.

The policy may not allow the caller to kill sandbox_t: Fedora's policy
grants unconfined_t sigkill on it, but not user_t or staff_t. Then warn
once and wait for the leftover to exit, so that sandbox still does not
return while it may hold the terminal; an interrupt while waiting gives
up and names the processes still running.

Document this in sandbox.8. Add test_no_leftover, which runs sandbox on
a command whose child calls setsid() and ignores SIGTERM and SIGHUP,
test_leftover_kill_denied, which checks the waiting and the interrupt
with os.kill() failing with EPERM, and
test_list_children_without_proc_children, which checks the /proc/*/stat
fallback.

Reference: ANT-2026-JEIOPY62
Fixes: d6848ea77d9e ("Updated sandbox patch")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox         | 87 +++++++++++++++++++++++++++++++++++++-
 sandbox/sandbox.8       |  2 +-
 sandbox/test_sandbox.py | 93 ++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 179 insertions(+), 3 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index 680c3dc8fe73..2d8d5d7bd7a1 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -78,6 +78,83 @@ def setup_sighandlers():
     signal.signal(signal.SIGTERM, sighandler)
 
 
+PR_SET_CHILD_SUBREAPER = 36
+
+
+def set_child_subreaper():
+    # Make descendants of the sandboxed command that are orphaned become
+    # children of this process instead of init, so that they can be found
+    # and reaped by reap_descendants().
+    import ctypes
+    libc = ctypes.CDLL(None, use_errno=True)
+    if libc.prctl(PR_SET_CHILD_SUBREAPER, 1, 0, 0, 0) != 0:
+        e = ctypes.get_errno()
+        raise OSError(e, os.strerror(e))
+
+
+def list_children():
+    children = set()
+    found = False
+    for tid in os.listdir("/proc/self/task"):
+        try:
+            with open("/proc/self/task/%s/children" % tid) as f:
+                children.update(int(pid) for pid in f.read().split())
+            found = True
+        except FileNotFoundError:
+            continue
+    if found:
+        return children
+    # The kernel lacks CONFIG_PROC_CHILDREN: look for processes whose
+    # parent is this one.  One whose stat the policy does not let the
+    # caller read is missed, but it is still waited for in
+    # reap_descendants().
+    me = os.getpid()
+    for pid in os.listdir("/proc"):
+        if not pid.isdigit():
+            continue
+        try:
+            with open("/proc/%s/stat" % pid) as f:
+                stat = f.read()
+        except OSError:
+            continue
+        # the command name in parentheses may contain spaces
+        fields = stat[stat.rfind(")") + 2:].split()
+        if len(fields) > 1 and int(fields[1]) == me:
+            children.add(int(pid))
+    return children
+
+
+def reap_descendants():
+    # Kill and reap every remaining child.  A killed child's own children
+    # are re-parented to this process (a subreaper), and so are found on
+    # the next pass, as is a child forked while the previous pass ran.
+    # If the policy does not let the caller kill one, wait for it to exit,
+    # so that sandbox does not return while it may hold the terminal.
+    denied = set()
+    while True:
+        for pid in list_children() - denied:
+            try:
+                os.kill(pid, signal.SIGKILL)
+            except ProcessLookupError:
+                pass
+            except PermissionError:
+                if not denied:
+                    sys.stderr.write(_("%s: not permitted to kill a process left behind by the sandboxed command; waiting for it to exit\n") % sys.argv[0])
+                    sys.stderr.flush()
+                denied.add(pid)
+        try:
+            pid, status = os.waitpid(-1, 0)
+            denied.discard(pid)
+        except ChildProcessError:
+            return
+        except InterruptedError:
+            continue
+        except KeyboardInterrupt:
+            if denied:
+                sys.stderr.write(_("%s: interrupted; processes left behind by the sandboxed command are still running: %s\n") % (sys.argv[0], " ".join(str(p) for p in sorted(denied))))
+            raise
+
+
 def error_exit(msg):
     sys.stderr.write("%s: " % sys.argv[0])
     sys.stderr.write("%s\n" % msg)
@@ -611,6 +688,11 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                     cmds += ["--"] + self.__paths
                 return subprocess.Popen(cmds).wait()
 
+            # The command runs in a session of its own, so a descendant
+            # that it leaves behind could go on reading the caller's
+            # terminal after sandbox has returned.  Collect such leftovers
+            # and kill them once the command has exited.
+            set_child_subreaper()
             pid = os.fork()
             if pid == 0:
                 rc = os.setsid()
@@ -618,7 +700,10 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                     return rc
                 selinux.setexeccon(self.__execcon)
                 os.execv(self.__cmds[0], self.__cmds)
-            rc = os.waitpid(pid, 0)
+            try:
+                rc = os.waitpid(pid, 0)
+            finally:
+                reap_descendants()
             return os.WEXITSTATUS(rc[1])
 
         finally:
diff --git a/sandbox/sandbox.8 b/sandbox/sandbox.8
index 70e4c02e8bcd..7a4ad6bda263 100644
--- a/sandbox/sandbox.8
+++ b/sandbox/sandbox.8
@@ -13,7 +13,7 @@ sandbox \- Run cmd under an SELinux sandbox
 .PP
 Run the
 .I cmd
-application within a tightly confined SELinux domain.  The default sandbox domain only allows applications the ability to read and write stdin, stdout and any other file descriptors handed to it. It is not allowed to open any other files.  The \-M option will mount an alternate homedir and tmpdir to be used by the sandbox.
+application within a tightly confined SELinux domain.  The default sandbox domain only allows applications the ability to read and write stdin, stdout and any other file descriptors handed to it. It is not allowed to open any other files.  When the application exits, sandbox kills any process that it left behind, or, if the policy does not allow the caller to kill it, waits for it to exit, so that no such process keeps the file descriptors handed to the sandbox after sandbox returns.  The \-M option will mount an alternate homedir and tmpdir to be used by the sandbox.
 
 If you have the
 .I policycoreutils-sandbox
diff --git a/sandbox/test_sandbox.py b/sandbox/test_sandbox.py
index ba849a08141d..a2b115909ba4 100644
--- a/sandbox/test_sandbox.py
+++ b/sandbox/test_sandbox.py
@@ -2,7 +2,7 @@ import unittest
 import os
 import shutil
 import sys
-from tempfile import mkdtemp
+from tempfile import mkdtemp, TemporaryFile
 from subprocess import Popen, PIPE
 
 
@@ -32,6 +32,97 @@ class SandboxTests(unittest.TestCase):
         out, err = p2.communicate()
         self.assertTrue(b'root' in out)
 
+    def test_no_leftover(self):
+        "Verify that no descendant of the command outlives sandbox"
+        # The leftover sleeps for an unusual number of seconds to be found
+        # by, and output goes to a file it cannot keep this test waiting on.
+        tag = str(60 + os.getpid() % 1000 / 1000.0)
+        cmd = "trap '' TERM HUP; setsid /bin/sleep %s & /bin/sleep 1" % tag
+        with TemporaryFile() as out:
+            p = Popen([sys.executable, 'sandbox', '/bin/sh', '-c', cmd],
+                      stdout=out, stderr=out)
+            p.wait()
+            out.seek(0)
+            self.assertSuccess(p.returncode, out.read())
+        left = Popen(['pgrep', '-f', '^/bin/sleep %s$' % tag], stdout=PIPE)
+        pids = left.communicate()[0].split()
+        for pid in pids:
+            os.kill(int(pid), 9)
+        self.assertEqual(pids, [], 'a descendant outlived sandbox')
+
+    def load_sandbox(self):
+        import importlib.util
+        from importlib.machinery import SourceFileLoader
+        loader = SourceFileLoader('sandbox_script', 'sandbox')
+        spec = importlib.util.spec_from_loader(loader.name, loader)
+        module = importlib.util.module_from_spec(spec)
+        loader.exec_module(module)
+        return module
+
+    def test_list_children_without_proc_children(self):
+        "Verify that children are found without /proc/PID/task/TID/children"
+        import builtins
+        import time
+        from unittest import mock
+        sandbox = self.load_sandbox()
+        real_open = builtins.open
+
+        def no_children_file(path, *args, **kwargs):
+            if str(path).endswith("/children"):
+                raise FileNotFoundError(2, 'No such file or directory', path)
+            return real_open(path, *args, **kwargs)
+        pid = os.fork()
+        if pid == 0:
+            time.sleep(30)
+            os._exit(0)
+        try:
+            self.assertIn(pid, sandbox.list_children())
+            with mock.patch.object(builtins, 'open', no_children_file):
+                self.assertIn(pid, sandbox.list_children())
+        finally:
+            os.kill(pid, 9)
+            os.waitpid(pid, 0)
+
+    def test_leftover_kill_denied(self):
+        "Verify that sandbox waits for a leftover that it may not kill"
+        import signal
+        import time
+        from unittest import mock
+        sandbox = self.load_sandbox()
+        denied = PermissionError(1, 'Operation not permitted')
+        pid = os.fork()
+        if pid == 0:
+            time.sleep(2)
+            os._exit(0)
+        start = time.monotonic()
+        with mock.patch.object(sandbox.os, 'kill', side_effect=denied), \
+                mock.patch.object(sandbox.sys, 'stderr') as err:
+            sandbox.reap_descendants()
+        self.assertGreaterEqual(time.monotonic() - start, 1.5)
+        self.assertIn('waiting for it to exit', err.write.call_args_list[0][0][0])
+        self.assertRaises(ChildProcessError, os.waitpid, pid, os.WNOHANG)
+
+        # an interrupt while waiting gives up, naming the leftover
+        pid = os.fork()
+        if pid == 0:
+            time.sleep(30)
+            os._exit(0)
+
+        def interrupt(signum, frame):
+            raise KeyboardInterrupt
+        old = signal.signal(signal.SIGALRM, interrupt)
+        signal.alarm(1)
+        try:
+            with mock.patch.object(sandbox.os, 'kill', side_effect=denied), \
+                    mock.patch.object(sandbox.sys, 'stderr') as err:
+                self.assertRaises(KeyboardInterrupt, sandbox.reap_descendants)
+            self.assertIn(str(pid), err.write.call_args_list[-1][0][0])
+        finally:
+            signal.alarm(0)
+            signal.signal(signal.SIGALRM, old)
+            os.kill(pid, signal.SIGKILL)
+            os.waitpid(pid, 0)
+
     def test_cant_kill(self):
         "Verify that we cannot send kill signal in the sandbox"
         pid = os.getpid()
-- 
2.56.1

