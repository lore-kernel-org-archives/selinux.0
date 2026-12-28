Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492071;
	b=mdWB4t70kQ12qr5XnWpT4SGuN59CIL0F5wMZgmwXxjgxF9cFJnP/o0q14msQnzfy5LFu
	 Bp+YKdEzICRdjdigMueBrXZqnpOZIv5sJpG1g4tu4eX+L4W3QxCaK+msWDIPuGK38lrmg
	 C4elF8nV5QMs51R1sgWkX0Gw1GrsCqJ60uRneKX7wrULo4aNx3glzrEn/cizhr8U0tmqt
	 vhAWvDyWUcRsO4gD7u8s9yI63xkG+VcKPzeJITFrEUiRlvTYMsgEOJRvLE0jVVaj9XP9y
	 P7WS7qyunS6Y2KuAu2o14B9pN9ZPJpbV08Ue2K4c0+EqKqNb4KwpnJFZpy/CX35aowA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C6ZkB80Z9K5OqCc3D59g6ZUKs8+sd9b/6xYk+ZD1ppQ=;
	b=DU8YAGxDPttciGx8csholv+Tkm7o9thCeJ4U95wl5OFMCrRwgCjirH7g974eYtKmIRKh
	 f9sC2SUz9v799Ltu1EDPnGVfgQubbuHLVrew+3SPbnaWT9FfPoNZxc6G8lsQSkuIoYlME
	 etCxBwzJTY32wsLi2fR0IATCMSRub4KJ80sfZDAu9bRPYK2P5H/erGtbubbd/GtSWvJjy
	 OtavqkFPFEIgKWAVl+Mb1PPcrAIZpJt/KUA2VWaWZpKwWIFFV4+M2TKDY4fJayWOU2BEU
	 L3e+N5jN1XGycvUvVRiv4mb+j0CEk6DapDdb2YSNakqY7OzVzb6paVxZrF5V2eBC3DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjPIGFSj;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7958C606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7958C606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjPIGFSj
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c649bfeb0so631833685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492070; x=1799096870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6ZkB80Z9K5OqCc3D59g6ZUKs8+sd9b/6xYk+ZD1ppQ=;
        b=mjPIGFSjYR0qvWkST+kHzvxXC+4LXnBlYZ7JnC1frKph6cBBMpmPDgFPoVmJPWz+c3
         1jgDF7YE939s+PSEvZBiCDeiNvhKad+P4cZM4goWl1CTYfaQpymblxmAeroasoc3auEV
         Gtd7JhPqkXIob0BPYJGJKXUizVot8+A3op3OnuYT7AI8SThlQv38WUxuqrGIeQwu+WXP
         QrRLuj7F94Be0c/bfdWeiog0VXxr21UdiTz8xHrNtdPvor2EGbuP0ZcGZiydspUWNMd8
         nFOOgwSdgAQjNQb9QoP+Djx/mSnYi3YfPWJfvgy3HGoQr7nWnqdJNlYKi6i3nEv+lp0O
         MdyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492070; x=1799096870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C6ZkB80Z9K5OqCc3D59g6ZUKs8+sd9b/6xYk+ZD1ppQ=;
        b=m55ul/ZumbypvzIXrn19byZrqA9Eli4yF+fOpuAy7JD/1T2X6MyXxMoOJMTut+tEkN
         nGbVCaLTDnx9b4Ffeq8EujP4hkDEJaP6UWCSSPBpQiA9OdWhrx56kNUgNxzfzkzs3gP5
         XApoeaU6AGw9TCBl9OkRXzCyOdie+1ApGMZmbV+7K3p9ZVdd+jn5qzE+kJH5lZWmOUfM
         YnkYSeb1krnMowwuIXBiypvP8ijlxZGJyTJDxzqPRVG0gZYYVaO2qelKuK5FSOHx3nzS
         KQehKxakMiiMa5LUkkEBZLvcEdrGvF6tOOyWaZKKc7ttB9hXq6PBVsY+khSsYtbqcrCB
         Eqmg==
X-Gm-Message-State: AB4q+uEvg4mfwOOfqKykWb3giOvK+9PsuzYKXkjR3jMuohOt1BwUaCxm
	Q9htTcWOpn1SHqB9y9ktRvJlugAExGBZhh2TGGvneA7jht78Fx0jXqqdq9pnzUj4
X-Gm-Gg: AZFdTZfIPc8Rtt2EWHQWecjNzwie5yCQ1F5Sw5JzUOf5lfL4I+P1PNkC7SFtQTQVLpU
	E2ULhtgVOIzXIJe51nskAMZoKwkHr3WE5G4p/hJFDPQqqevJ8HxuT7icMdH3zlsA2AVmHGmn4be
	XvQroI26pWQuanXaKVjqsYc7pUKxXuKsEDKejay2wzSaWGq/Y2hCNFPHuq2CL5QCUDKSflQsdJB
	r4G0DzM75kw6pnSgipi+QJm4K7S7qzugVdzht6G22jeOZ/nRwR9c7XpRhexjGDJ+Dxa9rbea+Xa
	o6N4ITTcHzFJ2PI3SoKruwP/7+GnzyF9fMaBKNA3FEwZYBffZqyRz05fUH8pl0hFh6D+1jIUUyD
	/80F4wJMPuGc+eqqvOViQKQ9WtNABkAXYfFZSEJQR51q7ysm6qiBeJY3jKWYrGGYcvITkzFp5+h
	49PEL/FlKWdLZCqFpKwT02W6tt9r8jb2j+KWXYTsIwlaJ8BBZ1MVC6tYHHA53ngsHjy3EOJZGRM
	P+/VTxqfDdXdTuBnkDsPwPis0ASOWeI3BNy6qKa2ER5c44jRrbp5vyG+Ere8un9YjOE0RsbwD4m
	yFjPwejelNIfz6d1DiCPvyicgiorVvJy3YNckY0U5+esylQq/YIVFTNQ4OqohRmYT9p94BDVuVP
	DDmwGfgUNzeHy1MmZacKTvXY7fbtX1rtTq2Iah4Yw+vGLit4y+wwfZZi479pg/bS457jrUSEir9
	Gz9mOVHD3qWCZvpWhiKJrKTl9YMiLy2qXWPVlkMFGAKMV/vqfDJD0VoxSEDR+7K0xf/0Lj
X-Received: by 2002:a05:620a:40c7:b0:94c:9cc1:df3f with SMTP id af79cd13be357-9562c0042d5mr3925910785a.25.1798492070638;
        Mon, 28 Dec 2026 13:07:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 069/423] sandbox: do not end with a traceback when the save question gets no answer
Date: Mon, 28 Dec 2026 16:00:20 -0500
Message-ID: <20261228210648.3758819-69-stephen.smalley.work@gmail.com>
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

After a -M or -X session sandbox asks whether the changes to a file
are to be saved.  At the end of the input, as with standard input
closed or read to its end by the program, it ends with

    Traceback (most recent call last):
      ...
    EOFError: EOF when reading a line

The directories of the sandbox, with the edited copy, are left behind
without a word about them, and with -s they are not shredded.

Report the missing answer as a failure to save the file, as other
failures are reported:

    Could not save changes to 'report.txt': the question was not
    answered; the edited copy is kept at '...'

The directories are kept, as they are for these, because nobody has
said that the changes are not wanted, and the exit status is 1.

Reference: ANT-2026-IO0G1877
Fixes: 55ac74427884 ("sandbox/sandbox: fix saving file changes")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile               |  1 +
 sandbox/sandbox                |  6 ++-
 sandbox/tests/test_savefile.py | 89 ++++++++++++++++++++++++++++++++++
 3 files changed, 95 insertions(+), 1 deletion(-)
 create mode 100644 sandbox/tests/test_savefile.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index 2ca9c0456a57..aff462d0d8b9 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -52,6 +52,7 @@ test: seunshare tests/fail_caps.so
 	@$(PYTHON) tests/test_seunshare_user_name.py -v
 	@$(PYTHON) tests/test_empty_name.py -v
 	@$(PYTHON) tests/test_seunshare_ptrace.py -v
+	@$(PYTHON) tests/test_savefile.py -v
 	@$(PYTHON) test_sandboxX.py -v
 	sh ./tests/test_seunshare_var_tmp.sh
 	@$(PYTHON) tests/test_save_prompt.py -v
diff --git a/sandbox/sandbox b/sandbox/sandbox
index 5c256b2d234b..fd33fde5e6ab 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -395,7 +395,11 @@ def savefile(new, orig, X_ind, settings=None):
     else:
         if settings:
             reset_terminal(settings)
-        ans = input(_("Do you want to save changes to '%s' (y/N): ") % orig)
+        try:
+            ans = input(_("Do you want to save changes to '%s' (y/N): ") % orig)
+        except EOFError:
+            # Nobody has said no: the caller keeps the edited copy.
+            raise OSError(_("the question was not answered"))
         if re.match(_("[yY]"), ans):
             copy = True
     if copy:
diff --git a/sandbox/tests/test_savefile.py b/sandbox/tests/test_savefile.py
new file mode 100644
index 000000000000..d557b068d624
--- /dev/null
+++ b/sandbox/tests/test_savefile.py
@@ -0,0 +1,89 @@
+"""Check what saving a changed file does to the file of the user.
+
+With -M or -X, a file named on the command line is copied into the sandbox,
+and sandbox offers to save the changes when the program has ended.
+"""
+import importlib.machinery
+import importlib.util
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+
+HERE = os.path.dirname(os.path.abspath(__file__))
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
+class SavefileTests(unittest.TestCase):
+    def setUp(self):
+        self.sandbox = load_sandbox()
+        self.dir = tempfile.mkdtemp()
+        self.orig = os.path.join(self.dir, "report.txt")
+        self.copy = os.path.join(self.dir, "copy")
+        self.umask = os.umask(0o022)
+        self.questions = []
+
+    def tearDown(self):
+        os.umask(self.umask)
+        shutil.rmtree(self.dir)
+
+    def save(self, orig_mode, copy_mode, answer="y"):
+        """Save a changed copy with the permissions copy_mode to a file with
+        orig_mode, or to no file if that is None, with the answer of the
+        user to the question, or with the end of the input if that is None."""
+        if os.path.lexists(self.orig):
+            os.unlink(self.orig)
+        if orig_mode is not None:
+            with open(self.orig, "w") as f:
+                f.write("report\n")
+            os.chmod(self.orig, orig_mode)
+        with open(self.copy, "w") as f:
+            f.write("report\nedited\n")
+        os.utime(self.copy, ns=(10**18, 10**18))
+        # as sandbox does: the copy is open before it is saved
+        fd = os.open(self.copy, os.O_RDONLY)
+        try:
+            os.chmod(self.copy, copy_mode)
+
+            def ask(question):
+                self.questions.append(question)
+                if answer is None:
+                    raise EOFError
+                return answer
+            self.sandbox.input = ask
+            self.sandbox.savefile(fd, self.orig, False)
+        finally:
+            os.close(fd)
+            os.chmod(self.copy, 0o600)
+
+    def content(self):
+        with open(self.orig) as f:
+            return f.read()
+
+    def test_no_answer(self):
+        "Verify that the end of the input is reported as a failure to save"
+        with self.assertRaises(OSError):
+            self.save(0o600, 0o644, answer=None)
+        self.assertEqual(self.content(), "report\n")
+        self.assertEqual(len(self.questions), 1)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

