Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492037;
	b=MwWkPQnccsv6vbRoIZgxq0KLceLLljbTtr/fjOGVD2B+HC2KOQO68mLrqyQNhXcwoPzt
	 +5/2Xe7CrJl61Qvo5PAEE7xsY3ScsO26EaGUj9muzxMsd1Cex0JN2aqTxbC+hMUvpERHs
	 uMhldsP18bqdLI0Sb8yU2TLQE2AjQ5w/VpEF8QyUr4TABKWdInPXjeQ7NjMmb46MU+t/z
	 iThSnDSXWQ+HJoUuGZxW0B9IwiSulc095xNUKluqW8zCgKFEg6pr/J+S/keAFNuCpUP2m
	 Vf13ao/7RKfu18OA0nsFl4WTLd71QvfYSuj6h6RvEjSjCvU4Zauh5XnVqBn1Bs8wOPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sxBZ6lqiH+DxSw51dBXsPD0H94j4hxZKdacaJspS9DI=;
	b=OaJG8oGvfRZ2N0KIOEK2zmTREzGVxAcR1z+Mc/FH19TRltWqBDQLlQ2g7kRBjPtF6AxH
	 kqTU5TGWsxNMRo6t1KFwkkbVfdTTScjU8KCe3TXwOUi5MVclok21nNPEYfhMzrBn9OZyf
	 4173vzDHHL0fRLDnG/a+P1ag5tU5D5dSn2F/eeHuLpovuuDE63R6+/Sfg8ZsO2Il539zW
	 /JwT7EdCypvibo4BFZ7PoMCk1momEQcOoDnfJ6RR3rADuczu6fWeH73aNy6BG5l++VrSw
	 2VSJThD+on/QNMyQRrK3zcRK/j4cBpqw+zxCF4Ue+6NSyMpBly+wrs6xIiXPB3imMYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HAKP7FlA;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B17606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B17606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HAKP7FlA
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94bc68130cfso584840685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492036; x=1799096836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sxBZ6lqiH+DxSw51dBXsPD0H94j4hxZKdacaJspS9DI=;
        b=HAKP7FlAirDaen39sldGZ7mu3adL8ibg7Rs6Ztyk5BXGcpSw/z7AnnCJBHq4E5lf2O
         zAwc/c0921vgwEjweTs+NbKku78QErvsaTx2hQXUwDTAfZ8QqvG+0l8w4eDQBOaqC/YD
         82OwwWOVRpDHVJMM89mwL0KMmneOwxT7D+HiQALYzO0Qb0ncHvLM3mm12PJpuAVRAG/I
         a8ELxupzUGh43D7mfEU5aKvxsjj6HIOXxNUcyv7zr3SCoRwpTkxt8P8vowqNe6e6NrQT
         NkN4MIAp/zEmfhi6MvoL4Ixd+K/+Ziaypw7YlWgOgMlqnjGLuLBmdryE9+2sq8w1GpRY
         rRew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492036; x=1799096836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sxBZ6lqiH+DxSw51dBXsPD0H94j4hxZKdacaJspS9DI=;
        b=DDAHHrr+1P7AxS1l9QQbf6JlfkhSPTlLUT4RWVRwb0PNhIFRuTfL2FyyH2MInqft/5
         LsZzYO6mIu6WVNve+vhsHG1hNdJS8gU/ekRZmyDj3Pa16U5cwneqLVW5pGpwZWBTZt3f
         /+pdqUXafj2Uxl0p675YuBBGTo/Q/hcdC0aYpk1p0BdcOOJ+gN90EPwRc7tYcxtebOtG
         3GA5p8IJaS8g9sPLxOUeTfi4GcwJEJHkXKiwa0K4vbKSo+/TRiRXWB2sv5uJukvJtMRB
         ssuHsGwKU6hSBukSixtAkOcSlCWXLnkv3ac/HtTqBMwwS41HfTEgpbuW3gn8NQVG+GD7
         tpXA==
X-Gm-Message-State: AB4q+uFSgf3ujp+zxan5/LKLznYlJ4ukzNBb5AFaqp2TctXZTdXoSABa
	8kFfgMlS0aU3Ol4RpYj0ToEJFLqualrOokgJ7yJYVC8hbDFY+h2NK+05Ps5jj67W
X-Gm-Gg: AZFdTZe8+T7VSsUqyUMwS4zcXXn4w9QrTLM/+Jm4MrBO/Y+tKFYil6Obkjht82nf9Xd
	kWmV9PpxdaSkHYVDrywNx1q87eA5MEwfq85ICgjqL2JrO3pwb4Ezu5u+3coXbVev0l34n+Y9evb
	7oaHgfsmd4NbWuwrU5odc4mSkQsxsH3RZQyHTb4ht3Me+F7gwyCkoC95Yafmvp83802CoHpudz9
	soZwaF09fbNGkd2zP+vPGb1sUardzl0Ulp8CEqVrwTzjxMmieGvzyfZJ0LZB9Sf2iC5+I8UgRRY
	jsfQEPxynPbW2sn9StZYlZb1tsgp04ThGzsRsDQ+okJzd/tBhidQb2cr48qGE3jjz7Ywzge1mx2
	EG415LSaQGmn/x5An3d/0syz7OmIuzp1ve9PFrEBM9VPW/fSGk9HnsBYGWqLboC/pa/zcttKrjJ
	UGBXIjxA8HCxEFRg2fdv1DoDNT+AiYooAuEegLPy7SS8Sh69DEJ5gFd5/JlOWaeWJDPmgT/sEau
	Gg9WF32rome1OTL1WwLLYQ1oXrXN/XiXMviQ5HlEjlAVrnC10em5IXnVaLH65weLN9SR22hLXh8
	yBmTjvrE/lji/JqFixjWVQeSPTv29scxGS0XZXv6+KqBkh5U1IijP/SFxjrqKVPf2yURHi6uZjH
	c7FLqQfH42d5Jp/L4T2gXmq4LzBdZm1KdeYRFyfkBXo+qA1/j0mHZEl/RjtgJWfpjF5YNMMQC90
	B4C70nIzqlLbQ87TFLp+0BEoqp42t4ppBlxwg/R08HSxNbRweuUqIe1G/Pl4QEoNWthnsp
X-Received: by 2002:a05:620a:4611:b0:952:7177:b893 with SMTP id af79cd13be357-9562c6ca6acmr3811184785a.43.1798492036488;
        Mon, 28 Dec 2026 13:07:16 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 011/423] sandbox: have the user, not the program, answer the save question
Date: Mon, 28 Dec 2026 15:59:22 -0500
Message-ID: <20261228210648.3758819-11-stephen.smalley.work@gmail.com>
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

After a -M session sandbox asks on the terminal whether a file that the
program changed is to be copied over the original, and reads the answer
with input().  The program had the same terminal, and the policy lets it
change the settings of an inherited terminal.  With the line kill and
end of line characters set to characters of the reply that a terminal
emulator sends to a status query, it could leave a line that begins
with "y" in the input; a "y" that the user typed for the program and
that the program did not read served as well.  The original was then
replaced, with the content and the mode that the program chose,
although the user answered "n" or nothing at all.

Save the settings of the terminal before the program is started.
Before the question, restart the output, put the settings back and
discard the input.  A reply of the emulator that arrives later begins
with an escape character and so does not make the answer a yes.

The program can also have the terminal send SIGINT to sandbox, as
Ctrl-C does, and the question was then asked while the program was
still running and could go on preparing answers.  Do not ask on the
terminal when the wait for seunshare was interrupted: report that the
changes were not saved and keep the edited copy, as is done when saving
fails.

Fixes: 55ac74427884 ("sandbox/sandbox: fix saving file changes")
Reference: ANT-2026-QETDP78V
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                  |   1 +
 sandbox/sandbox                   |  45 +++++++++-
 sandbox/tests/test_save_prompt.py | 139 ++++++++++++++++++++++++++++++
 3 files changed, 182 insertions(+), 3 deletions(-)
 create mode 100644 sandbox/tests/test_save_prompt.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index 348443f7984e..0b3b4f585c0b 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -46,6 +46,7 @@ install: all
 test:
 	@$(PYTHON) test_sandbox.py -v
 	@$(PYTHON) tests/test_o_path.py -v
+	@$(PYTHON) tests/test_save_prompt.py -v
 
 clean:
 	-rm -f seunshare *.o *~
diff --git a/sandbox/sandbox b/sandbox/sandbox
index 2f80d1d1b2d6..b5ce5e9ec312 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -33,6 +33,7 @@ import re
 import subprocess
 import selinux
 import signal
+import termios
 from tempfile import mkdtemp
 import pwd
 import sepolicy
@@ -317,7 +318,34 @@ def open_nofollow(path, flags):
         os.close(dirfd)
 
 
-def savefile(new, orig, X_ind):
+def terminal_settings():
+    """Return the settings of the terminal on standard input, if it is one"""
+    try:
+        settings = termios.tcgetattr(0)
+    except (termios.error, OSError):
+        return None
+    try:
+        if os.tcgetpgrp(0) != os.getpgrp():
+            # A background job sees the settings of the shell's line editor
+            settings[0] |= termios.ICRNL
+            settings[3] |= termios.ICANON | termios.ECHO | termios.ISIG
+    except OSError:
+        pass
+    return settings
+
+
+def reset_terminal(settings):
+    """The sandboxed program had the terminal as well: put the settings
+    back and drop the input, which may hold an answer that it prepared"""
+    try:
+        termios.tcflow(0, termios.TCOON)
+        termios.tcsetattr(0, termios.TCSANOW, settings)
+        termios.tcflush(0, termios.TCIFLUSH)
+    except termios.error as e:
+        raise OSError(*e.args)
+
+
+def savefile(new, orig, X_ind, settings=None):
     copy = False
     if X_ind:
         import gi
@@ -334,6 +362,8 @@ def savefile(new, orig, X_ind):
         if rc == Gtk.ResponseType.YES:
             copy = True
     else:
+        if settings:
+            reset_terminal(settings)
         ans = input(_("Do you want to save changes to '%s' (y/N): ") % orig)
         if re.match(_("[yY]"), ans):
             copy = True
@@ -780,6 +810,8 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
         selinux.setfscreatecon(None)
 
     def __execute(self):
+        settings = None
+        ended = False
         try:
             cmds = [SEUNSHARE, "-Z", self.__execcon]
             if self.__options.usecaps:
@@ -817,7 +849,10 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                     cmds += ["--", SANDBOXSH, WN, self.__options.windowsize, dpi]
                 else:
                     cmds += ["--"] + self.__paths
-                return subprocess.Popen(cmds).wait()
+                settings = terminal_settings()
+                rc = subprocess.Popen(cmds).wait()
+                ended = True
+                return rc
 
             pid = os.fork()
             if pid == 0:
@@ -849,7 +884,11 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                     try:
                         st = os.fstat(fd)
                         if stat.S_ISREG(st.st_mode) and st.st_mtime > mtime:
-                            savefile(fd, i, self.__options.X_ind)
+                            if not ended and not self.__options.X_ind:
+                                # The program may still run, and could
+                                # answer on the terminal that it shares
+                                raise OSError(_("the sandbox was interrupted"))
+                            savefile(fd, i, self.__options.X_ind, settings)
                     finally:
                         os.close(fd)
                 except OSError as e:
diff --git a/sandbox/tests/test_save_prompt.py b/sandbox/tests/test_save_prompt.py
new file mode 100644
index 000000000000..5596c4018033
--- /dev/null
+++ b/sandbox/tests/test_save_prompt.py
@@ -0,0 +1,139 @@
+"""Check that the answer to the save question comes from the user.
+
+The sandboxed program has the terminal of the user. Here a child process
+stands for the program and then for sandbox: it changes the settings of a
+pseudoterminal, has an answer left in its input, as the reply of a terminal
+emulator to a query would be, and calls savefile(). The test types the
+answer of the user.
+"""
+import importlib.machinery
+import importlib.util
+import os
+import pty
+import select
+import shutil
+import sys
+import tempfile
+import termios
+import types
+import unittest
+
+HERE = os.path.dirname(os.path.abspath(__file__))
+QUESTION = b"(y/N): "
+# With "$" to kill the line and ";" for end of file, this is a line "y"
+# without a newline, followed by the end of the input.
+REPLY = b"\x1b[?1$y;;"
+
+
+def load_sandbox():
+    try:
+        import sepolicy  # noqa: F401
+    except ImportError:
+        # sandbox imports it for the names of the sandbox types, which
+        # nothing here asks for, and it needs setools, which may be missing
+        sys.modules["sepolicy"] = types.ModuleType("sepolicy")
+    path = os.path.join(HERE, "..", "sandbox")
+    loader = importlib.machinery.SourceFileLoader("sandbox_script", path)
+    spec = importlib.util.spec_from_loader("sandbox_script", loader)
+    module = importlib.util.module_from_spec(spec)
+    sys.dont_write_bytecode = True
+    loader.exec_module(module)
+    return module
+
+
+def program():
+    """What a sandboxed program can do to the terminal: have the line kill
+    and end of file characters end a line of its choice without a newline"""
+    settings = termios.tcgetattr(0)
+    settings[6][termios.VKILL] = b"$"
+    settings[6][termios.VEOF] = b";"
+    termios.tcsetattr(0, termios.TCSANOW, settings)
+
+
+class SavePromptTests(unittest.TestCase):
+    def setUp(self):
+        self.dir = tempfile.mkdtemp()
+        self.orig = os.path.join(self.dir, "orig")
+        self.copy = os.path.join(self.dir, "copy")
+        with open(self.orig, "w") as f:
+            f.write("original\n")
+        with open(self.copy, "w") as f:
+            f.write("changed\n")
+
+    def tearDown(self):
+        shutil.rmtree(self.dir)
+
+    def ask(self, prepared, typed, hostile=True):
+        """Return the original after the save question was asked on a terminal
+        whose input held "prepared" and where the user then typed "typed"."""
+        go_r, go_w = os.pipe()
+        pid, master = pty.fork()
+        if pid == 0:
+            status = 1
+            try:
+                os.close(go_w)
+                sandbox = load_sandbox()
+                settings = sandbox.terminal_settings()
+                if hostile:
+                    program()
+                # tell the test that the settings are in place, and wait
+                # until the terminal has the prepared input
+                os.write(1, b"ready\n")
+                os.read(go_r, 1)
+                fd = os.open(self.copy, os.O_RDONLY)
+                sandbox.savefile(fd, self.orig, False, settings)
+                status = 0
+            except BaseException as e:
+                sys.stderr.write("%r\n" % e)
+            finally:
+                os._exit(status)
+        os.close(go_r)
+        try:
+            self.read_until(master, b"ready")
+            os.write(master, prepared)
+            os.close(go_w)
+            self.read_until(master, QUESTION)
+            os.write(master, typed)
+            while True:
+                try:
+                    if not os.read(master, 4096):
+                        break
+                except OSError:
+                    break
+        finally:
+            os.close(master)
+            os.waitpid(pid, 0)
+            try:
+                os.close(go_w)
+            except OSError:
+                pass
+        with open(self.orig) as f:
+            return f.read()
+
+    def read_until(self, master, text):
+        seen = b""
+        while text not in seen:
+            ready = select.select([master], [], [], 10)[0]
+            self.assertTrue(ready, "no %r in %r" % (text, seen))
+            seen += os.read(master, 4096)
+
+    def test_user_declines(self):
+        self.assertEqual(self.ask(b"", b"n\n", hostile=False), "original\n")
+
+    def test_user_accepts(self):
+        self.assertEqual(self.ask(b"", b"y\n", hostile=False), "changed\n")
+
+    def test_prepared_answer(self):
+        """input that the settings of the program cut down to "y" and end"""
+        self.assertEqual(self.ask(REPLY, b"n\n"), "original\n")
+
+    def test_prepared_line(self):
+        """a "y" that the user typed for the program, which did not read it"""
+        self.assertEqual(self.ask(b"y\n", b"n\n", hostile=False), "original\n")
+
+    def test_user_accepts_after_program(self):
+        self.assertEqual(self.ask(REPLY, b"y\n"), "changed\n")
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

