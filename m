Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492035;
	b=1ec3Flf2qhKVIZ/kKaxM5ZKRIfkWzXOCpW0mbKDA3nXquqaYwEf+bhdCfnEBySO7JeFJ
	 Sa7/GpsKKidWuag4HpmoTu1srvaNxP5UVJaLoYBd7rew+d6x4JLQSDBPgGTG1LxmBYmZf
	 hyN68nMuFuHlN0vBU2sUwbDTXsvxw+DKQLarJOMu8X4oO1MwSLtWBxR1RphJ7GRAyxEAo
	 Lnh2EZO1rC6PjiMwNPb0MCnctnEIBs7HX3mJTEGC7WMkqUb7N2moBiWjuRI6k6I67zHIe
	 Sy+9Flsyo5m0RVemJc1o2c9DbmdLZ+e/7AmMqV+vSHDNZvXTY6NV16LoJNixN8zBRHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eG3A9NQbZ9+6VD052adrTVGH+SLO2bQYVd6Dewiys70=;
	b=mWskdYSlcpTUfpz7+anbzDyUxN9yin9pQ1HKRtJtokosOJ1XfbuOhbglWtmMWRrEzN49
	 S6l3aQMRj81CwdG1MwmzgpHtpVDmbVft5UI0JUasFikKD7B5ReZgMyNkE2UYi9FlWSOHh
	 rPjQ5l4kkMK+nH0vdtb3DE9yBn5UEMuzp0N0ob1UiPCKpFthfoWXcVixyAq+ziSKOjS5c
	 uKmmdmWCPk5ITpCwF04Oc3FmTZXFXqqYAye69pHMqA3MjujbzN5ot/E4Bx7b93fc3v7WI
	 11yeAwZyWqrBV1kIJMOy0BzSN4jbi/9NdCoED3USS9Le5DtZYBueBLXUbi2Cpu4HWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFpB8iVO;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775F4606A683
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775F4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFpB8iVO
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c91e29ebaso753010085a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492034; x=1799096834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eG3A9NQbZ9+6VD052adrTVGH+SLO2bQYVd6Dewiys70=;
        b=kFpB8iVOpL9gB60F+Y/BMOO7C5wWekNQfuWlgv/wRS3qmNm6HKL657nl7u1oZ/BK30
         W9vTh5o1Y0msTbPkISsKIrNhpli2rtzFrN/CkbIFOs50CQXpXjHEbQEWg4gZpyDoY72O
         lEX3MBKH8rFEDM49lfXTKScEDfcDj7C7RPUCNGnjfx0Pcweb05outEbqw0InqRc2OYNH
         FN3OsPrisR+cqHAUowX2SLSMhQnNzeMai3JkiaIZdcj+OlGShoJQt+0yEqQAhHhqOnDy
         6qVpr1Zwv3c+ggDQIOg/2fUi3bqhjgh42Z+Nv1Rt+vIJHVJ3Qz2BSR9SoBalhkWFEwMS
         6ITA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492034; x=1799096834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eG3A9NQbZ9+6VD052adrTVGH+SLO2bQYVd6Dewiys70=;
        b=fhsNSyBymNSvyr1UwiKLXRNjNeku5M/zfJvKgCEgi7N7CHoY2rddHlWBVcZeMHYqfH
         MHp2lI3g5833Abbwp3/B4AJPLldd8ZGsfw/M8xfeRW8Yqo6+yQ2pA2cIZuCyFhKzI7JH
         ETYBoRabYNnoezwQVyp5kviEn1Q8qvAgPiJW0eGePTZ0qTQWy1CNHDMfXi8Dmv6QLWjS
         NYVzXQFW6rtn0KsyDVR2NnvWWLaZ2yo11VY4P0IblNPpSn9AyIN+wTfv84fyv3DwXcSx
         6mcIhmYClg0PdapOFqvDQ3e4apP9kuyw/koSaanfqkoV7tcKd31ZvGdHPMYPFtcVvur0
         zVhw==
X-Gm-Message-State: AB4q+uG4vvg/R8akbL62MAK0XmU8rjlcnPmz/13NT4Gy55mxW6niLoyz
	8MxUzkAVWl62rnwlzZdQ/4ODovLUMBGdwepY2RM66vez4c3ZUAqArq5pZVc9OX/t
X-Gm-Gg: AZFdTZdM4JoVVR1unPuWZcXboZIiWnn4rsjXKkkurFLKrg+UYawDbFRE2ynIJuvKt4e
	d8ns5QIUG3puRcBUFgR4tLq7LY/5Z2meSQzsUPG9K9/inr6vvMUSc5cTe4HgXq0x1AweiURnU8v
	FD3c4EGbdAnFaZu8sv7coyCiJ6EBlX33CdJ6mQpnFXrtUzVeuWHtxdvw5q5N/Wmng3ugvGe0LRq
	EhNibs2k5tP6QdD5j8KOb2gPZibEhAm+KL692F/fPb41440KT0AfBYwdRVGSdZzxToPF3GfTaGs
	P3blvs6hlutyK9Ho8Hcz+rcC4lgy2vdmQjgU3HMbwVjUR5Umcob1k7PMaOoXEVzI2TkVzOieXmo
	pLHZzsad+HEyCDZRkE9nnMrg8RImRb0kYrJ5l6NvAKCcSbqBZ9SKnol6DVLot/5AZyfi8fVnXaX
	t/DfTzH/Pr75OumxdKgccr2CAYPeWuKwFAywYXrSwSH9vDCtv0HLRfoi+E1fYqr88MlzI3E6aCI
	OeHWCLStDrpDy2Q6q4j95xM2ygWditYNRCIEo7XeC6O2a3z2BewJ8U0/pHkHgidOk9K7+4bJ86L
	xe5cB7vRen6cIS+8rIj9e83kBBtyNa0y5XocBPgUakZXy3HuuumJUx2l8tDhdzPVvxVdDQIzUpx
	t13vbkPl9aKsdTdMIVzOuOGVpPGxTx9EyMwLKnld3iM7sm45Wn3zZxR7rAjBT2j5S1OLn0QJMFp
	ILPTfijvXUMgXTZEzkBXqDL6KOYzVV//sH7/lW9zKvVRrg0sU4HSB4Mnr5ddRY/dqMlbYc
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3880435985a.1.1798492034381;
        Mon, 28 Dec 2026 13:07:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:14 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 008/423] sandbox: do not need os.O_PATH to save a file
Date: Mon, 28 Dec 2026 15:59:19 -0500
Message-ID: <20261228210648.3758819-8-stephen.smalley.work@gmail.com>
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

PyPy has no os.O_PATH.  Since commit b8dfa9899323 ("sandbox: do not
follow symbolic links when saving changed files"), sandbox opens the
copies of the files that were named on the command line, and the files
that it saves them to, through O_PATH descriptors of their directories.
With PyPy, sandbox -M or -X with such a file therefore ends, once the
program has ended, with

    AttributeError: module 'os' has no attribute 'O_PATH'

Nothing is saved, and the directories of the sandbox are left behind.

Take the flag from the selinux module where os does not have it.  The
module has it as selinux._O_PATH for its own chcon().

The new test loads sandbox without os.O_PATH and opens a file as
savefile() does.

Fixes: b8dfa9899323 ("sandbox: do not follow symbolic links when saving changed files")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile             |  1 +
 sandbox/sandbox              |  8 +++--
 sandbox/tests/test_o_path.py | 67 ++++++++++++++++++++++++++++++++++++
 3 files changed, 74 insertions(+), 2 deletions(-)
 create mode 100644 sandbox/tests/test_o_path.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index eaaad75c7048..348443f7984e 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -45,6 +45,7 @@ install: all
 
 test:
 	@$(PYTHON) test_sandbox.py -v
+	@$(PYTHON) tests/test_o_path.py -v
 
 clean:
 	-rm -f seunshare *.o *~
diff --git a/sandbox/sandbox b/sandbox/sandbox
index 680c3dc8fe73..2b618a117612 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -40,6 +40,10 @@ import sepolicy
 SEUNSHARE = "/usr/sbin/seunshare"
 SANDBOXSH = "/usr/share/sandbox/sandboxX.sh"
 PROGNAME = "selinux-sandbox"
+# PyPy has no os.O_PATH.
+O_PATH = getattr(os, "O_PATH", None)
+if O_PATH is None:
+    O_PATH = selinux._O_PATH
 try:
     import gettext
     kwargs = {}
@@ -194,10 +198,10 @@ def create_file(path):
 
 def open_nofollow(path, flags):
     names = [name for name in path.split("/") if name]
-    dirfd = os.open("/", os.O_PATH | os.O_DIRECTORY)
+    dirfd = os.open("/", O_PATH | os.O_DIRECTORY)
     try:
         for name in names[:-1]:
-            fd = os.open(name, os.O_PATH | os.O_DIRECTORY | os.O_NOFOLLOW,
+            fd = os.open(name, O_PATH | os.O_DIRECTORY | os.O_NOFOLLOW,
                          dir_fd=dirfd)
             os.close(dirfd)
             dirfd = fd
diff --git a/sandbox/tests/test_o_path.py b/sandbox/tests/test_o_path.py
new file mode 100644
index 000000000000..7d251a1ab3f0
--- /dev/null
+++ b/sandbox/tests/test_o_path.py
@@ -0,0 +1,67 @@
+"""Check that sandbox works with a Python that has no os.O_PATH.
+
+PyPy has none. sandbox opens the files that it saves through O_PATH
+descriptors of their directories, and takes the value of the flag from the
+selinux module where os does not have it.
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
+import selinux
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
+class OPathTests(unittest.TestCase):
+    def setUp(self):
+        self.dir = tempfile.mkdtemp()
+        self.file = os.path.join(self.dir, "file")
+        with open(self.file, "w") as f:
+            f.write("text\n")
+
+    def tearDown(self):
+        shutil.rmtree(self.dir)
+
+    def read(self, sandbox):
+        with open(sandbox.open_nofollow(self.file, os.O_RDONLY)) as f:
+            return f.read()
+
+    def test_with_o_path(self):
+        "Verify that a file is opened through its directories"
+        self.assertEqual(self.read(load_sandbox()), "text\n")
+
+    def test_without_o_path(self):
+        "Verify that the same works when os has no O_PATH"
+        if not hasattr(selinux, "_O_PATH"):
+            self.skipTest("the selinux module here does not have the flag")
+        if hasattr(os, "O_PATH"):
+            self.assertEqual(selinux._O_PATH, os.O_PATH)
+            self.addCleanup(setattr, os, "O_PATH", os.O_PATH)
+            del os.O_PATH
+        self.assertEqual(self.read(load_sandbox()), "text\n")
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

