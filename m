Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492182;
	b=WMjqSGVtf42W4yV7Bp2+5pDaj+qcGa+BDz9fBLnbAulK6bs+/EYJDQJUb1ac2JEoe3My
	 yew6GheMukkMWkWJf7xBs3RxVfStQ3srdCBh7SF6x3CT6rJQlD4nRkXOl1zuN2mk4JCNc
	 DUySZvOxbWb7Emox/BfObfZZSWe9OPsRiyqI18PpSgHENHWoBN+XcbtMZlcK+fH1dd/Cj
	 QFvYV0wsEETKrJg+fkEvPgD9fvlOT08AnYeUypzd2WhLUSdoTwXL36f9q85W89DqcXWbw
	 I+hlQizzoT19c1Q/3L22109TcswO9i1ZFAj7QAFytmE92KQYSCK30yNegQFEVJs+/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TAhClvM1pF7V3l6Olzhyea27Tzgm+EpRg0SNwOzHNso=;
	b=VpVBuVFETPcaRhWZvaZLZYfgIJyLJvBj0uPcWX/cp9FkfJyIwbtd3lE9kwBJu/y/ONOl
	 Fga2q+ffDEXH6OPNDpXkRBfzi+Ce1T9rg4if/SG7cAPw76qEXjAJuBt8WTMMpwO48IQq2
	 qyAjkJPM6tN7i+jMYlsZcA4r8TZ79js4t8dRo9ZDBdZgsvPRNA4BCHfuDTOhCixiM+Ozo
	 Hhmi+QQ8KptbYRrFxLd2xWL6zC4O0MJOHhilCZsikQrxIpn6nvDkf6jpH/TaydI6wQuXT
	 Aip9sWXZeuRxbHvVWiMaT51lDL2QsQXzez7WOLGaI3ShpQ+tBoVvySgeGJShnEIHe3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGNOc8Rd;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D647606A69F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D647606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGNOc8Rd
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9524f0aecfdso711699785a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492181; x=1799096981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TAhClvM1pF7V3l6Olzhyea27Tzgm+EpRg0SNwOzHNso=;
        b=XGNOc8RdWVLVe3TmLekvfRsKCj3nSLJjHRM7ilRyxDUNCIfIG0e/Cr87aGMuE1QoMQ
         JgI70ZIW9YGkelg/ZDoad3fWrM2D2W7JMW8nlGmGz/r/NMl6mNtCdKCVuTXlrUXL/cNw
         bo2WeIFr5Zs/8NTGSiN7keGxQVayLyQnYfi4iC06+gUZ0tnouiI2Sk0FTYis827yK0Yf
         k6bgDCcL5HBUZ+p5Lr+MlDlEzf3qJDYKcCKUAs0ONA3unU3X5RsIaloy+lGjFnbCq1Gl
         YQA9Zaxhgk4zhqLuFwIaABCxHdpnK5WeC9Y94fpw04uaCf4gRmAshutnebKY7ekfiH9w
         QBnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492181; x=1799096981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TAhClvM1pF7V3l6Olzhyea27Tzgm+EpRg0SNwOzHNso=;
        b=wqAMXjZD+nNlU9tfIouDCRjFIviFtfWLGKxcsxJ4FbRgJ0NxHqL8WqrrhGFhXC1Ydw
         apOnfX2rE+xLvXN6GtwBRbKMbHM89Up9D8/I4CD48KzeWuulZHK/GJpZT7W2WiC+TvV/
         6AKEvd72FrEiAFj9RGpOnkdWaAgnOXDBlhZL4C1C44RFdcNeM27ZeLzSRyjPShniGfkj
         NpQiouSCrKuLpwXv9oGy9bWMsoFMzkt3njmhzPZnROIIKGavOkIO0eKkpQecYAhztQRG
         kTEDfJ5zXv1oHs1Oc4Ub6DnIZJY9Xkd2LrPlSBqMFSQFgE0wwVod1HXZvltsnba5eoM8
         LoAA==
X-Gm-Message-State: AB4q+uGHwcsO/fz7CdIpA4mE2KmJWEk/f9p8MBkvmsmB6tp7J3BnLCvb
	tDL1FWIO1znubF0VILMD3q/yrM16U2EN1QZPXMetV0nwzUxGw0s5sKLS8oW2LeAS
X-Gm-Gg: AZFdTZc5YdhRbr7FsjryIBfpfUVeUBlgwNDWtkRExcEvRZn2l0jZnBU/i/tbT/K1nf6
	kbvKS/G0fBbDlGEmun5qDp6z8kgMLDaUUv7xXXcJW4iTRFmD3c5XBHM1ZagxAmKFvhzs5ti/Gql
	mNx4qv8I/zj3SDcQJxVojCp4vdKZBbYK/1Jm72p4vRL2Y1+F4OqfXaBXKIs2pBpHugAqNv6EWSY
	cimHPbJpbIjNG5JMmSeOfg4B2y56oV1MRwoy4R676dW3Tm+yQ+k6L3lcyXa8dVnF6TYz7taL1DR
	iA4+KSYxPXKC/ZYBis4q+Qbc0PMONaSaiPNtYhtiOkwU6ulPiLvn9tkyHaArVfIzjMXh3pXlzvf
	wbyhk67UWhOv1DRIXKJLqh5PfWvWYkGyb6h+4QcTYjFVQYPf0Xu7ke54c3Aq53X1tE1cUpOe/3k
	G7wAj20CXkDaBUVPy7aDwNPMENMhdK6cl9Pw+d848Zx0Rh+xMTfL6bBDE6RbWfCbV5KPeDcMf+p
	B0MiU9j6yJT/Eac+vqNOjDWBfkSxw38dHxQjqiX0k1YDDG1v2QxT6h81Pslbep8tTXKkUzuUFjy
	+J+tmGOk2/Xe9mqd2uMeRxR7v5vH/O36bfFN4rYvBRVimSwmix7xzLKgeaBr5oXODsj2DEguJGU
	sOPuIReI4M6qjRy0MavyagAAEutGNz15C9EslTU+H2qLQSwhDV9qVIPPPEhO2ua2GV8QmoallfD
	lcF3xpHRSqxMa0GUzmU1UT6s4Uz7yYss0fijZ0D00TGVp6MXD2aDKeinh9IXGV3U3wbEO4
X-Received: by 2002:a05:620a:44c8:b0:949:6e15:e1d7 with SMTP id af79cd13be357-9562c2e8c39mr3850082385a.25.1798492181240;
        Mon, 28 Dec 2026 13:09:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 256/423] sepolicy: gui: send the queued file context rules and ports to semanage
Date: Mon, 28 Dec 2026 16:03:27 -0500
Message-ID: <20261228210648.3758819-256-stephen.smalley.work@gmail.com>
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

The changes that are made in the dialogs of sepolicy gui are queued
and turned into semanage commands when "Update" is used.  For a file
context rule or a port that fails with an exception, so the queued
changes are not applied:

- The kind of a queued change is compared with 'in', which is a
  substring test on a string, so a file context rule is also taken for
  a file equivalence and fails with KeyError: 'src'.
- File context rules are kept by path and file class, but the command
  is made of the pair as if it were the path, and of a "class" value
  that is not stored.
- The command for a port that is added or modified takes its action
  and type from the entry of the last file context rule, or fails with
  UnboundLocalError when there was none.

Compare the kinds for equality, take the path and the file class from
the key of a file context rule, give semanage the letter of the file
class whether the name (as queued when adding) or the letter (as
queued when deleting) is kept, name the file class when deleting a
rule, and take the action and type of a port from its own entry.

Not changed: the other handlers of the file and port dialogs.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                      |   1 +
 python/sepolicy/sepolicy/gui.py               |  28 ++---
 .../sepolicy/tests/test_gui_format_update.py  | 100 ++++++++++++++++++
 3 files changed, 117 insertions(+), 12 deletions(-)
 create mode 100644 python/sepolicy/tests/test_gui_format_update.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index b7cf79157957..d594fb690bcf 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -30,6 +30,7 @@ test:
 	@$(PYTHON) tests/test_gui_update.py -v
 	@$(PYTHON) tests/test_generate_spec.py -v
 	@$(PYTHON) tests/test_gui_file_equiv.py -v
+	@$(PYTHON) tests/test_gui_format_update.py -v
 	@$(PYTHON) tests/test_gui_review.py -v
 	@$(PYTHON) tests/test_gui_refused_update.py -v
 
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index e56c5b1cf6d0..92a6d1ed4256 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -2491,10 +2491,10 @@ class SELinuxGui():
         self.revert_data()
         update_buffer = ""
         for k in self.cur_dict:
-            if k in "boolean":
+            if k == "boolean":
                 for b in self.cur_dict[k]:
                     update_buffer += "boolean -m -%d %s\n" % (self.cur_dict[k][b]["active"], b)
-            if k in "login":
+            if k == "login":
                 for l in self.cur_dict[k]:
                     if self.cur_dict[k][l]["action"] == "-d":
                         update_buffer += "login -d %s\n" % l
@@ -2502,7 +2502,7 @@ class SELinuxGui():
                         update_buffer += "login %s -s %s -r %s %s\n" % (self.cur_dict[k][l]["action"], self.cur_dict[k][l]["seuser"], self.cur_dict[k][l]["range"], l)
                     else:
                         update_buffer += "login %s -s %s %s\n" % (self.cur_dict[k][l]["action"], self.cur_dict[k][l]["seuser"], l)
-            if k in "user":
+            if k == "user":
                 for u in self.cur_dict[k]:
                     if self.cur_dict[k][u]["action"] == "-d":
                         update_buffer += "user -d %s\n" % u
@@ -2511,26 +2511,30 @@ class SELinuxGui():
                     else:
                         update_buffer += "user %s -R %s %s\n" % (self.cur_dict[k][u]["action"], self.cur_dict[k][u]["role"], u)
 
-            if k in "fcontext-equiv":
+            if k == "fcontext-equiv":
                 for f in self.cur_dict[k]:
                     if self.cur_dict[k][f]["action"] == "-d":
                         update_buffer += "fcontext -d %s\n" % f
                     else:
                         update_buffer += "fcontext %s -e %s %s\n" % (self.cur_dict[k][f]["action"], self.cur_dict[k][f]["src"], f)
 
-            if k in "fcontext":
-                for f in self.cur_dict[k]:
-                    if self.cur_dict[k][f]["action"] == "-d":
-                        update_buffer += "fcontext -d %s\n" % f
+            if k == "fcontext":
+                for path, tclass in self.cur_dict[k]:
+                    entry = self.cur_dict[k][(path, tclass)]
+                    # the dialog gives the name of the file class, semanage takes its letter
+                    ftype = reverse_file_type_str.get(tclass, tclass)
+                    if entry["action"] == "-d":
+                        update_buffer += "fcontext -d -f %s %s\n" % (ftype, path)
                     else:
-                        update_buffer += "fcontext %s -t %s -f %s %s\n" % (self.cur_dict[k][f]["action"], self.cur_dict[k][f]["type"], self.cur_dict[k][f]["class"], f)
+                        update_buffer += "fcontext %s -t %s -f %s %s\n" % (entry["action"], entry["type"], ftype, path)
 
-            if k in "port":
+            if k == "port":
                 for port, protocol in self.cur_dict[k]:
-                    if self.cur_dict[k][(port, protocol)]["action"] == "-d":
+                    entry = self.cur_dict[k][(port, protocol)]
+                    if entry["action"] == "-d":
                         update_buffer += "port -d -p %s %s\n" % (protocol, port)
                     else:
-                        update_buffer += "port %s -t %s -p %s %s\n" % (self.cur_dict[k][f]["action"], self.cur_dict[k][f]["type"], protocol, port)
+                        update_buffer += "port %s -t %s -p %s %s\n" % (entry["action"], entry["type"], protocol, port)
 
         return update_buffer
 
diff --git a/python/sepolicy/tests/test_gui_format_update.py b/python/sepolicy/tests/test_gui_format_update.py
new file mode 100644
index 000000000000..5a8bf79a7f6d
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_format_update.py
@@ -0,0 +1,100 @@
+# Check the semanage commands that sepolicy gui makes of the changes that
+# were queued in its dialogs, for the kinds of records whose commands are
+# not covered by the tests of a single dialog: file context rules, which
+# are kept by path and file class, and ports, which are kept by port and
+# protocol.
+#
+# Only format_update() is run, on a SELinuxGui object whose __init__() was
+# bypassed, so this needs neither a display, D-Bus, setools nor an SELinux
+# enabled system.
+
+import importlib.util
+import os
+import sys
+import unittest
+from unittest import mock
+
+# Leave no __pycache__ directory behind in the sepolicy package
+sys.dont_write_bytecode = True
+
+GUI_PY = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "sepolicy", "gui.py")
+
+
+def load_gui():
+    # gui.py imports GTK, D-Bus, the selinux bindings and sepolicy (which
+    # requires setools) at module level. format_update() uses none of them,
+    # so provide placeholders while the module is loaded.
+    names = ["gi", "gi.repository", "dbus", "selinux",
+             "sepolicy", "sepolicy.sedbus", "sepolicy.network", "sepolicy.manpage"]
+    with mock.patch.dict(sys.modules, {name: mock.MagicMock() for name in names}):
+        spec = importlib.util.spec_from_file_location("sepolicy_gui_under_test", GUI_PY)
+        module = importlib.util.module_from_spec(spec)
+        spec.loader.exec_module(module)
+    return module
+
+
+gui = load_gui()
+# The names that the dialogs show for the file classes, as sepolicy has them
+gui.reverse_file_type_str = {"all files": "a", "regular file": "f", "directory": "d"}
+
+
+class FormatUpdateTests(unittest.TestCase):
+
+    def setUp(self):
+        self.gui = object.__new__(gui.SELinuxGui)
+        self.gui.update_treestore = []
+        self.gui.cur_dict = {"boolean": {}, "login": {}, "user": {},
+                             "fcontext-equiv": {}, "fcontext": {}, "port": {}}
+
+    def test_fcontext_add(self):
+        "The dialog queues the name of the file class, semanage gets its letter"
+        self.gui.cur_dict["fcontext"][("/srv/www(/.*)?", "regular file")] = {
+            "action": "-a", "type": "httpd_sys_content_t"}
+        self.assertEqual(self.gui.format_update(),
+                         "fcontext -a -t httpd_sys_content_t -f f /srv/www(/.*)?\n")
+
+    def test_fcontext_modify(self):
+        self.gui.cur_dict["fcontext"][("/srv/www(/.*)?", "all files")] = {
+            "action": "-m", "type": "httpd_sys_content_t", "oldtype": "var_t",
+            "oldpath": "/srv/www(/.*)?", "oldclass": "all files"}
+        self.assertEqual(self.gui.format_update(),
+                         "fcontext -m -t httpd_sys_content_t -f a /srv/www(/.*)?\n")
+
+    def test_fcontext_delete(self):
+        "A deletion is queued with the letter of the file class and names it"
+        self.gui.cur_dict["fcontext"][("/srv/www(/.*)?", "d")] = {
+            "action": "-d", "type": "httpd_sys_content_t"}
+        self.assertEqual(self.gui.format_update(),
+                         "fcontext -d -f d /srv/www(/.*)?\n")
+
+    def test_fcontext_is_no_equivalence(self):
+        "A file context rule is not taken for an equivalence, nor the reverse"
+        self.gui.cur_dict["fcontext"][("/srv/www", "all files")] = {
+            "action": "-a", "type": "httpd_sys_content_t"}
+        self.gui.cur_dict["fcontext-equiv"]["/srv/web"] = {"action": "-a", "src": "/var/www"}
+        self.assertEqual(sorted(self.gui.format_update().splitlines()),
+                         ["fcontext -a -e /var/www /srv/web",
+                          "fcontext -a -t httpd_sys_content_t -f a /srv/www"])
+
+    def test_port_add(self):
+        self.gui.cur_dict["port"][("8081", "tcp")] = {
+            "action": "-a", "type": "http_port_t", "mls": "s0"}
+        self.assertEqual(self.gui.format_update(),
+                         "port -a -t http_port_t -p tcp 8081\n")
+
+    def test_port_modify_after_fcontext(self):
+        "A port takes its own type, not the one of the last file context rule"
+        self.gui.cur_dict["fcontext"][("/srv/www", "all files")] = {
+            "action": "-a", "type": "httpd_sys_content_t"}
+        self.gui.cur_dict["port"][("8081", "tcp")] = {
+            "action": "-m", "type": "http_port_t", "mls": "s0"}
+        self.assertEqual(self.gui.format_update().splitlines()[-1],
+                         "port -m -t http_port_t -p tcp 8081")
+
+    def test_port_delete(self):
+        self.gui.cur_dict["port"][("8081", "tcp")] = {"action": "-d", "type": "http_port_t"}
+        self.assertEqual(self.gui.format_update(), "port -d -p tcp 8081\n")
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

