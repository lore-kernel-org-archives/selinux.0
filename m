Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492123;
	b=fTDnwLJgJDsVof1pI1bOZ9zd/MUzMRHdQQfG0ONjuQCgvd2vxpdESV8wKXNno02Sinzb
	 UkL08M2QnN45yo7u+j9SIrS2JOQd597GQdJg4bGuAHSaiCNdVCU2RAKUa4f+QsTvBCAXS
	 0CGBDcDBJ8E3hP41vLU9RMsoe/A9DwUK7C3sEkxn7EwCx32b2fAvNdf4SkrBLxRGgaCXu
	 /1dpkxGK8t9Otabqsp13hFGzFE4hb9sX8zi5Xn5H5NLzu+Ev59fDIm6nNssDtw6TIfIgE
	 wI4d7rxfjFWirCqujF9ealRcu4My38NjwnCOSegfFZ6fEuEjHOE7qPzzSOyoxJG958A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5iy2nPRdlzGTGIc7W84zfkom7UTmsj5zqknBytAEa4U=;
	b=uj6E/qmBD3JLupGSe8q/buF1uwkab80xS6XfdQypl7en6+mqlY9yuzQPukreBzHtLOrn
	 xUx330ah8hd4FsmQkD1h882IMv9qaK/9cxXvNQhwoLPUpqtsgv7J65eriEXmcF2A3BkYy
	 5tuSdomfGZC5qlWQDKOmWASkL77h5tLDzz9hRGS+pVDJXBKiiW4Bxkx0D3huXeWSWoAR7
	 H1udc4eHta/BklXu9uIdg1Uhrh3P/F6Lcoz6eiFfQlqm8/CpwPEJ1B6i55YQhhEZplff8
	 4b0xXFJTsrkhFdfo9tnsFoGQw/xkp5Fu8g6GQnv+BJh+Xmkh2OJt/qboHrTDvzN/Xog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJ5JSY9L;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC10606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC10606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJ5JSY9L
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9524f0aecfdso711644185a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492122; x=1799096922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5iy2nPRdlzGTGIc7W84zfkom7UTmsj5zqknBytAEa4U=;
        b=EJ5JSY9LnzEHFQXjfLIe0Xe+aq1d/YOzkjKPdHnNvvP+D9m2Q7R5nwvX8W8y/fapGp
         bPLly8a//pMu6EdfdQO9QboBm7m2OrFnYBXboLNZgqsS2ANh5CAPdGdOs9FuhDzX+b+2
         ObtKp/iIKIUMjHt4XPqc5RQXdqd3rvRQZQ++pzAm1/nHadIbAVmiv0d7ZRPwdxTYZm9o
         ECQwVyLt3otxbfnd9vX25rxJJMkj+fP6I5dBjU7/6bECLrjjJI749lTxcsL7Bw+ORtNJ
         Bk8yBOvVx70del47tMsfBeiY59aqFQLxNDoi2nxdkHah/icHZHI1sDof+/nhlZobdWFd
         qzUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492122; x=1799096922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5iy2nPRdlzGTGIc7W84zfkom7UTmsj5zqknBytAEa4U=;
        b=krZpquK5TfrnqX6/FsgDobnJmjbXFD2YeE98W1jquhTuvmOQxf3Ik9MjdQmN75wXZ3
         aCvUdFdCj0penVkv2C4/t9gxrIFntO1Q7IEEcpETAYsdK9+XJ6UfZsYx3p0sKUq8hubJ
         8/UiA5zxOlnmCI1Owoc8eQNO4uOmTsRnzrPQrGtcCmJHQ4FBX6FdjjwIEqETtvZX2xSa
         ZEessVTIMJguwMUwyTksChttUlUDoD6rw3NDLHMbDFT4Nv51fK06CKemHZYBEqGqLcja
         byG7a9dEOesjKx/4W5X7XGw3X3OXm+BNQmbgrhTBPpVfig1fT6Z+vGfCnlpG/34tJ6mN
         IBGA==
X-Gm-Message-State: AB4q+uHLifwHKuD/fzess5npXrdXr6fmHzkNm5r0V3UacTgpxzpF95h6
	ECgIuy6Uj2/xwSM0anwJVfKc3139ZumoYGvCIOHi7Qvoe/o/wG1z0wMc+63Is8QO
X-Gm-Gg: AZFdTZcujaFL0VuVYNX4rNILIl7oWn225BKHEk+o81StrYzjKtQNdqOwU3O79zacGKg
	VhQJ/hR4QxhR0TXHgVqayJDZZMXb5ufRnnyMdBnmrNwKg0MOPlmryx/ckqBdctDiq81OQFiNSk4
	U5M5bfcH6YSzv6zqDPOxL+zy4VHL4PJTLaqVo6elSgxe4pzwyxim771z114aZDzLFI9dbpErHBJ
	LgkouZrDVS9GFOA9+98hG0XTrA2HuX4FBITnJicxcp6MdaJ/daKQ7aUe57YEBFD0KojeTDhbyWa
	KoZVfajXDDc21ocUXcuhsNrxtb2pnJeFumskJme1KRXeZKQ0M609Seum3lIzTlOfXIC8NJZ3hbo
	lYwxJORUh5THTHqKz/j6RkzpHnpE3gcnR1zkhtx2iAAGow6YWm6+83nSfC/E4R0UrPHGDrikZpW
	SEYhQU2t+KdWtdUWc5tJ/wZOcJ4cah59iW6XnYAZpw6bJUfTRUdYnHQeFXykpIZviV3kx3e0VXb
	9jVIwQjHw12onWTSYTP7pYtd4EEW/fl+53KhEBAgyps/lqfF4NsXnufpQpkjjAP3GO4m9BTnnc8
	e6Bzp7CZKq8mLA+MM1kAZyS9VJvUB2DPFCLRtMkV/9iH2YWo9Pao7d01t2wD26+yy2R5DDXwQx+
	5qGdPGyw4S0MVxzByK/7tlxLMWBBXTVbQIwrKspxPhfwJtn4X5dVouvbvBcXTymAzkseIeg9vhh
	wBFplzkLFbkpr+3FBetBLQy7ax5+AxIX8hiFaN34DOxD88mA3q90KUhghAthRzQsRai85DKCpYw
	QxiXvAsRVOloPCb7g==
X-Received: by 2002:a05:620a:4448:b0:953:1304:ad1f with SMTP id af79cd13be357-95628aaaf3fmr3768470685a.1.1798492122076;
        Mon, 28 Dec 2026 13:08:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 154/423] gui: run semanage fcontext without a shell
Date: Mon, 28 Dec 2026 16:01:45 -0500
Message-ID: <20261228210648.3758819-154-stephen.smalley.work@gmail.com>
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

The File Labeling page of system-config-selinux put its semanage
commands together as text for a shell, with the file specification
between single quotes. Since commit 393bafd3 ("python/semanage: Enable
listing file_contexts.homedirs") the page also lists the rules that
genhomedircon writes for home directories, whose file specifications
come from the home directories of accounts, and genhomedircon lets
quotes, semicolons and the like through. For an account with the home
directory

    /home/m';id>/tmp/x;'/mallory

Delete, or Properties and OK, on one of its rows ran "id" as root, as
the program is started through pkexec. Whoever maintains the account in
a directory service chooses its home directory.

Give semanage its arguments as a list.

The other pages still put commands together for a shell, from names
that root has typed or that are in the policy store.

Reference: ANT-2026-V1B50XAL
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 gui/Makefile                    |   2 +
 gui/fcontextPage.py             |  26 +++++--
 gui/tests/test_fcontext_page.py | 128 ++++++++++++++++++++++++++++++++
 3 files changed, 149 insertions(+), 7 deletions(-)
 create mode 100644 gui/tests/test_fcontext_page.py

diff --git a/gui/Makefile b/gui/Makefile
index 03d813de3f17..2b113428c406 100644
--- a/gui/Makefile
+++ b/gui/Makefile
@@ -1,3 +1,4 @@
+PYTHON ?= python3
 # Installation directories.
 LINGUAS ?=
 PREFIX ?= /usr
@@ -63,4 +64,5 @@ clean:
 relabel:
 
 test:
+	$(PYTHON) tests/test_fcontext_page.py -v
 	$(PYTHON) tests/test_config_fallback.py -v
diff --git a/gui/fcontextPage.py b/gui/fcontextPage.py
index c88df580400f..82c621ccd4e1 100644
--- a/gui/fcontextPage.py
+++ b/gui/fcontextPage.py
@@ -18,13 +18,25 @@
 ## Author: Dan Walsh
 from gi.repository import GObject, Gtk
 import seobject
-try:
-    from subprocess import getstatusoutput
-except ImportError:
-    from commands import getstatusoutput
+import subprocess
 
 from semanagePage import *
 
+
+def semanage_fcontext(*args):
+    """Run semanage fcontext and return its exit status and its output.
+
+    The rules for home directories are listed here as well, and their file
+    specifications come from the names and home directories of accounts:
+    give the arguments to semanage as they are, never through a shell."""
+    try:
+        p = subprocess.run(("semanage", "fcontext") + args,
+                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
+                           universal_newlines=True)
+    except OSError as e:
+        return (1, "semanage: %s" % e)
+    return (p.returncode, p.stdout.rstrip("\n"))
+
 SPEC_COL = 0
 TYPE_COL = 1
 FTYPE_COL = 2
@@ -186,7 +198,7 @@ class fcontextPage(semanagePage):
             fspec = store.get_value(iter, SPEC_COL)
             ftype = store.get_value(iter, FTYPE_COL)
             self.wait()
-            (rc, out) = getstatusoutput("semanage fcontext -d -f '%s' '%s'" % (seobject.file_type_str_to_option[ftype], fspec))
+            (rc, out) = semanage_fcontext("-d", "-f", seobject.file_type_str_to_option[ftype], "--", fspec)
             self.ready()
 
             if rc != 0:
@@ -204,7 +216,7 @@ class fcontextPage(semanagePage):
         it = self.fcontextFileTypeCombo.get_active_iter()
         ftype = list_model.get_value(it, 0)
         self.wait()
-        (rc, out) = getstatusoutput("semanage fcontext -a -t %s -r %s -f '%s' '%s'" % (type, mls, seobject.file_type_str_to_option[ftype], fspec))
+        (rc, out) = semanage_fcontext("-a", "-t", type, "-r", mls, "-f", seobject.file_type_str_to_option[ftype], "--", fspec)
         self.ready()
         if rc != 0:
             self.error(out)
@@ -223,7 +235,7 @@ class fcontextPage(semanagePage):
         iter = self.fcontextFileTypeCombo.get_active_iter()
         ftype = list_model.get_value(iter, 0)
         self.wait()
-        (rc, out) = getstatusoutput("semanage fcontext -m -t %s -r %s -f '%s' '%s'" % (type, mls, seobject.file_type_str_to_option[ftype], fspec))
+        (rc, out) = semanage_fcontext("-m", "-t", type, "-r", mls, "-f", seobject.file_type_str_to_option[ftype], "--", fspec)
         self.ready()
         if rc != 0:
             self.error(out)
diff --git a/gui/tests/test_fcontext_page.py b/gui/tests/test_fcontext_page.py
new file mode 100644
index 000000000000..14fc335d0e4c
--- /dev/null
+++ b/gui/tests/test_fcontext_page.py
@@ -0,0 +1,128 @@
+"""Check that the File Labeling page gives file specifications to semanage
+as they are.
+
+The page also lists the rules that genhomedircon writes for home directories,
+so a file specification can hold what the home directory of an account holds.
+The commands were put together as text for a shell, between single quotes.
+
+Gtk, seobject and semanage itself are replaced, so the test needs none of
+them: semanage is a script that records its arguments.
+"""
+import json
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+from unittest import mock
+
+HERE = os.path.dirname(os.path.abspath(__file__))
+
+SEMANAGE = """#!%s
+import json, sys
+with open(%r, "w") as f:
+    json.dump(sys.argv[1:], f)
+"""
+
+
+def load_page():
+    "Import fcontextPage.py of this tree with stand-ins for what it imports"
+    sys.dont_write_bytecode = True
+    gi = types.ModuleType("gi")
+    gi.repository = types.ModuleType("gi.repository")
+    gi.repository.GObject = gi.repository.Gtk = mock.MagicMock()
+    seobject = types.ModuleType("seobject")
+    seobject.file_type_str_to_option = {"all files": "a", "regular file": "f"}
+    base = types.ModuleType("semanagePage")
+    base.semanagePage = object
+    base.__all__ = ["semanagePage"]
+    sys.modules.update({"gi": gi, "gi.repository": gi.repository,
+                        "seobject": seobject, "semanagePage": base})
+    sys.path.insert(0, os.path.join(HERE, ".."))
+    import fcontextPage
+    return fcontextPage
+
+
+class FcontextPageTests(unittest.TestCase):
+    @classmethod
+    def setUpClass(cls):
+        cls.module = load_page()
+
+    def setUp(self):
+        self.dir = tempfile.mkdtemp()
+        self.log = os.path.join(self.dir, "log")
+        self.marker = os.path.join(self.dir, "marker")
+        # as genhomedircon writes it for a home directory with quotes in it
+        self.fspec = "/home/m';touch '%s';'/mallory/.+" % self.marker
+        semanage = os.path.join(self.dir, "semanage")
+        with open(semanage, "w") as f:
+            f.write(SEMANAGE % (sys.executable, self.log))
+        os.chmod(semanage, 0o755)
+        self.path = os.environ["PATH"]
+        os.environ["PATH"] = self.dir + os.pathsep + self.path
+
+    def tearDown(self):
+        os.environ["PATH"] = self.path
+        shutil.rmtree(self.dir)
+
+    def page(self):
+        "A page whose selected row and whose dialog hold the specification"
+        page = mock.MagicMock()
+        store = mock.MagicMock()
+        store.get_value.side_effect = lambda it, column: {
+            self.module.SPEC_COL: self.fspec,
+            self.module.FTYPE_COL: "all files"}[column]
+        page.view.get_selection().get_selected.return_value = (store, 0)
+        page.fcontextEntry.get_text.return_value = self.fspec
+        page.fcontextTypeEntry.get_text.return_value = "user_home_t"
+        page.fcontextMLSEntry.get_text.return_value = "s0"
+        page.fcontextFileTypeCombo.get_model().get_value.return_value = \
+            "regular file"
+        return page
+
+    def arguments(self):
+        "Return the arguments that semanage was run with, once"
+        with open(self.log) as f:
+            arguments = json.load(f)
+        os.unlink(self.log)
+        self.assertFalse(os.path.exists(self.marker))
+        return arguments
+
+    def test_delete(self):
+        "Verify that Delete runs semanage with the specification of the row"
+        page = self.page()
+        self.module.fcontextPage.delete(page)
+        self.assertEqual(self.arguments(),
+                         ["fcontext", "-d", "-f", "a", "--", self.fspec])
+        page.error.assert_not_called()
+
+    def test_modify(self):
+        "Verify that Properties runs semanage with the specification of the dialog"
+        page = self.page()
+        self.module.fcontextPage.modify(page)
+        self.assertEqual(self.arguments(),
+                         ["fcontext", "-m", "-t", "user_home_t", "-r", "s0",
+                          "-f", "f", "--", self.fspec])
+        page.error.assert_not_called()
+
+    def test_add(self):
+        "Verify that Add runs semanage with the specification of the dialog"
+        page = self.page()
+        self.module.fcontextPage.add(page)
+        self.assertEqual(self.arguments(),
+                         ["fcontext", "-a", "-t", "user_home_t", "-r", "s0",
+                          "-f", "f", "--", self.fspec])
+        page.error.assert_not_called()
+
+    def test_failure(self):
+        "Verify that the messages of a failed semanage are shown"
+        with open(os.path.join(self.dir, "semanage"), "w") as f:
+            f.write("#!/bin/sh\necho 'ValueError: no such rule' >&2\nexit 1\n")
+        page = self.page()
+        self.module.fcontextPage.delete(page)
+        page.error.assert_called_once_with("ValueError: no such rule")
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

