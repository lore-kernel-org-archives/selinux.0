Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492180;
	b=ZNWi52Zc3IcShTplP6kDJLkO/elLTCO8/F1703DgJ5x64E8BeiLn1jc/ZSrpNiA6A7i5
	 inUt1iCO7PkUvM9F379namwL1duyxW8JV0FYF2yrauAfdDdLgMLBCs9IfIThbVHpJSVQx
	 MbuJbf6Xpu6zPhJmaTxvrQ4oDH9ky0ZSxRFHTglj+eWJP6qfIB+ipr+B5imTFQYjMDPro
	 R5MQKtTcTEEScXOZni3ZSntjWJmGv/kN92d603aVOOJnx7fPIlXEatzuTtUbzKKQTHkSm
	 TJPtoi2ZEBqljn12OoW1mk/TVw3Y/td/D56qJpIen4n4d9nGBiXGRn/8mi54ZAOqv6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xTfx9SAXRbvsJ6eQHv2F6TntFvv0cxqBMeZFSQbfFns=;
	b=4gCtj3RbWkzm56R+rMMDMyyLydVSnI6VgtYW3ClhQBfNv3hnt/ohqKARgBwr067ImLcY
	 2cIdBW44r9Xkkc848+sUTTF+EbZkUnF4izXBk7BMRRKmY/qVYhC6ZRZ8AYRFhDfeNRvtX
	 /BPHJS8bM2CL80bAYVpJ27fzzmJafWJe420qPpXgSzOJdsrhKsdJ+cvaqfBaHY2zZ35nA
	 o2dS6iQpJCZF7rUHoLZinoq46HZWPwj7Vi38utaLINXBsSJKHr/cEUJ649jnPJgMAlols
	 EAZ4x+GMVJGU0bMT9ZLtgC4a7UMrABIayrkbcVYFOfmURPLXSdJ35JBRgPTKiKv9uQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaGTTQyd;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEA9606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BEA9606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaGTTQyd
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952a565e2b2so395845085a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492178; x=1799096978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTfx9SAXRbvsJ6eQHv2F6TntFvv0cxqBMeZFSQbfFns=;
        b=XaGTTQydQAYxDfWr9twDokd3N1L3vuL3t93f2PuWF4fZ8aiJl+1xlMKNBMsiomFKmS
         u5ZZB4K6O/l4gW1hjKtoLJmi/DmxmqcJTbG1C0XpiyibMn1oCN9PmXxrSc6GAVfopo2y
         9V1CW76DJEhzJIOgfFPa0T9zqyy1E5R25lvE7PmDVVQJhTydxOdHC3MgN0PtdQGbYW2H
         mLqsfE6OaVY0cAARZdPgWNrVSV4NCkMPcWAKIzTNieR5sPV0mlAmE3W9zZ2p5Kf3xywT
         dxCrCxlyGM1NM10dcvuOnI8ihLBeGRziDh13cxhMJW9VfTn0VuURhCRbAOUayv6aR4Vv
         OoJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492178; x=1799096978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xTfx9SAXRbvsJ6eQHv2F6TntFvv0cxqBMeZFSQbfFns=;
        b=mX58yEV2dbiD1sZHbzvK76P6DPTL5D/t+1E26aLIbPU/iY+mr3FjNYTXywWew5TUdc
         4F/WmZtwXeIjBh3yoCklitKjwArLLwYtFbw+OoIaawVZ67ivsRAW5Bc8+kjW8V8KdhfI
         AS68htgVcBsFZoijAJVonemk0yxj8jbDQ08wo8NmUvR4Gq3c8OKt2dVw0X5Tn7EP3Dzd
         o2neV07iL2kH3yy0efkV+fEJ11xJYHOXDG0Ig60rmvy4SWhuftl8TbNs4613vQgOvnPs
         7onkm4xRL5swICGEWLuoNYEJwnNKbu0hpiBoMDf36IBHlcGwzkj27FL5M2BlHO6OhTmx
         KWow==
X-Gm-Message-State: AB4q+uFCABMNzZS6pTFdTuclf0bwKWmsv9zkF6KacENPLP6Sn7QKM6jZ
	U+FpQMBaHM7ug8xvMp3Odr8ghF+RRZU5jj/b1NWyzswkL6Xho/j1wiLtwt5KQsff
X-Gm-Gg: AZFdTZdx42OjJx7Kc7e/Y6gNjfVxnX1mdx+ROnTLthWX/U4ESv7zes+8fnYKv2hf9Jd
	F2+4h/0t+JO6LxMPT+ZRhy7hki3zOXPfOCeS7FE3LSYL+tDITcBHzVuO44Y+gKMhoSynPPnEbEL
	GBuBATOAxn++uweBdD543dMKebhuRd8Z5KMKoIx0/q0+d58bIYRhHasQzvpN3OihSWNPULRDyz1
	AdEE/7HFdnuQOtPhzenEmgl9atVlA7fVcto+IOyLWfHOhowTb5NfKnesp7fCmGWlRJMGEGMrPS9
	CjYtZC0A9zoaO05SXSRO12Mg6MUhJjSITqj7cCnTqXZ2ODGlk0eGCQ2sdNAICpnrp6S+YXD4l2A
	UQ1Z/1vsX0MPJnAyyVxElpIDm7ClOwEhNfZQ/HSCAKBPVWkvL2D+H+eyroqJnO7rSbJruXL9STg
	60wIdJBPD3hRk14pYY6vNRcxHuB+O+J1qZoHs9GY0m0g/EFg6cCRxzF84tI+IkQCITxZVHnEac0
	dJsbmzngiCYhSZ0DCq9QzFYw6NMueP022gzmnsdQavEkt1aB/vtGn+h506iFj38dM0Vlu8O5BAF
	w7nNcqQprCQRklYRSMciyCug+9oH8ZOMRhOhmGRIeAHlK3nGwlSOXiaRe7hzjx2Pd/x9RKfIYxE
	hRI55B+ymL/tykmTLpTibCAt8bwIo+t0EReowtAEU941XFTbhWpzKdErDTwHN4NYqCEmTfKryRe
	3b1Gx199ycswIflOeUCITg8NdCLsoEnz9rPXDHxrOen12mQIi9fli1MTJU6LeqSjRYz4La
X-Received: by 2002:a05:620a:44c8:b0:94c:993a:82dd with SMTP id af79cd13be357-9562d1841d1mr3772107485a.16.1798492178378;
        Mon, 28 Dec 2026 13:09:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 251/423] sepolicy: gui: drop the changes that were unchecked in the review window
Date: Mon, 28 Dec 2026 16:03:22 -0500
Message-ID: <20261228210648.3758819-251-stephen.smalley.work@gmail.com>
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

The window that "Update" opens lists the pending changes, each with a
check box, to take a change back.  With changes of more than one kind
pending, unchecking a row can take back another change than the one
it shows: with a port and a file equivalence to delete, unchecking the
port drops the deletion of the equivalence, and the port is deleted.
"Revert" goes the same way.

revert_data() hands the numbers of the unchecked rows to remove_cur(),
which counts the pending changes in the order of cur_dict: boolean,
fcontext, fcontext-equiv, port, login, user.  update_gui() fills the
window in another order: boolean, fcontext, port, user, login,
fcontext-equiv.

Count in remove_cur() in the order in which update_gui() lists the
changes.

Reference: ANT-2026-UU1OGVUB
Fixes: e6a1298e5421 ("These are massive changes involved in building new GUI.")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                 |   1 +
 python/sepolicy/sepolicy/gui.py          |   4 +-
 python/sepolicy/tests/test_gui_review.py | 152 +++++++++++++++++++++++
 3 files changed, 156 insertions(+), 1 deletion(-)
 create mode 100644 python/sepolicy/tests/test_gui_review.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index 595de9e88c1c..a00ee46149d3 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -30,6 +30,7 @@ test:
 	@$(PYTHON) tests/test_gui_update.py -v
 	@$(PYTHON) tests/test_generate_spec.py -v
 	@$(PYTHON) tests/test_gui_file_equiv.py -v
+	@$(PYTHON) tests/test_gui_review.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index 68645a6c8d29..d45b2ed13f49 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -631,7 +631,9 @@ class SELinuxGui():
 
     def remove_cur(self, ctr):
         i = 0
-        for k in self.cur_dict:
+        # ctr is a top level row of update_treestore, so count the changes
+        # in the order update_gui() lists them, not in the order of cur_dict
+        for k in ("boolean", "fcontext", "port", "user", "login", "fcontext-equiv"):
             for j in self.cur_dict[k]:
                 if i == ctr:
                     del self.cur_dict[k][j]
diff --git a/python/sepolicy/tests/test_gui_review.py b/python/sepolicy/tests/test_gui_review.py
new file mode 100644
index 000000000000..07a17f49e3cc
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_review.py
@@ -0,0 +1,152 @@
+"""Tests for the window of sepolicy gui that reviews the pending changes.
+
+The window lists the changes queued in SELinuxGui.cur_dict, one top level row
+each, and "To reset an item, uncheck the checkbox": revert_data() has to drop
+exactly the changes whose row was unchecked.
+
+No display, system bus or policy is needed: PyGObject, dbus-python and setools
+are replaced by mocks and the tree store by the model below.
+"""
+import os
+import sys
+import unittest
+from unittest import mock
+
+# test the sepolicy package of the source tree, and leave no __pycache__ in it
+sys.dont_write_bytecode = True
+sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
+
+STAND_INS = ["gi", "gi.repository", "dbus", "dbus.service", "dbus.mainloop", "dbus.mainloop.glib", "setools"]
+STAND_INS += ["setools." + name for name in (
+    "boolquery", "objclassquery", "policyrep", "portconquery", "rbacrulequery",
+    "rolequery", "terulequery", "typeattrquery", "typequery", "userquery")]
+
+try:
+    with mock.patch.dict(sys.modules, dict((name, mock.MagicMock()) for name in STAND_INS)):
+        import sepolicy.gui as gui
+    unavailable = None
+except ImportError as e:
+    unavailable = "sepolicy.gui cannot be imported: %s" % e
+
+# One pending change of each kind that update_gui() lists and two ports, with
+# the keys and values that on_save_delete_clicked() stores in cur_dict.
+PENDING = [
+    ("fcontext", ("/srv/www(/.*)?", "a"), {"action": "-d", "type": "httpd_sys_content_t"}),
+    ("fcontext-equiv", "/srv/mirror", {"action": "-d", "src": "/var/www"}),
+    ("port", ("8443", "tcp"), {"action": "-d", "type": "http_port_t"}),
+    ("port", ("8444", "tcp"), {"action": "-d", "type": "http_port_t"}),
+    ("login", "alice", {"action": "-d", "login": "alice", "seuser": "user_u", "range": "s0"}),
+    ("user", "webadm_u", {"action": "-d", "role": "webadm_r", "range": "s0"}),
+]
+CHANGES = [(kind, key) for kind, key, values in PENDING]
+
+
+class Row(object):
+    """A row of a tree store: the values of its columns and its child rows"""
+
+    def __init__(self):
+        self.values = {}
+        self.children = []
+
+    def __getitem__(self, column):
+        return self.values.get(column)
+
+    def __setitem__(self, column, value):
+        self.values[column] = value
+
+
+class TreeStore(object):
+    """What gui.py uses of Gtk.TreeStore. As there, iterating over the store
+    and indexing it give the top level rows in the order they were appended."""
+
+    def __init__(self):
+        self.rows = []
+
+    def clear(self):
+        del self.rows[:]
+
+    def append(self, parent=None):
+        row = Row()
+        (self.rows if parent is None else parent.children).append(row)
+        return row
+
+    def set_value(self, row, column, value):
+        row[column] = value
+
+    def __iter__(self):
+        return iter(self.rows)
+
+    def __getitem__(self, path):
+        return self.rows[int(path)]
+
+    def __len__(self):
+        return len(self.rows)
+
+
+@unittest.skipIf(unavailable, unavailable)
+class ReviewWindowTests(unittest.TestCase):
+
+    def review(self):
+        """Queue PENDING and open the review window, as the Update button does"""
+        window = gui.SELinuxGui.__new__(gui.SELinuxGui)
+        window.application = "httpd_t"
+        window.update_window = mock.Mock()
+        window.update_treestore = TreeStore()
+        window.init_cur()
+        for kind, key, values in PENDING:
+            window.cur_dict[kind][key] = dict(values)
+        window.update_gui()
+        return window
+
+    def uncheck(self, window, change):
+        """Uncheck the row that shows change: its first child row names the
+        path, port, login or user the change is about"""
+        kind, key = change
+        name = key if isinstance(key, str) else key[0]
+        rows = [number for number, row in enumerate(window.update_treestore)
+                if row.children[0][1].endswith(": " + name)]
+        self.assertEqual(len(rows), 1, "rows of the review window that show %s %s" % change)
+        self.assertTrue(window.update_treestore[rows[0]][0], "every row starts checked")
+        window.on_toggle_update(None, str(rows[0]), window.update_treestore)
+
+    def pending(self, window):
+        return sorted(((kind, key) for kind in window.cur_dict for key in window.cur_dict[kind]), key=repr)
+
+    def expected(self, *dropped):
+        return sorted((change for change in CHANGES if change not in dropped), key=repr)
+
+    def test_one_row_per_change(self):
+        window = self.review()
+        self.assertEqual(len(window.update_treestore), len(PENDING))
+
+    def test_all_checked(self):
+        window = self.review()
+        window.revert_data()
+        self.assertEqual(self.pending(window), self.expected())
+
+    def test_one_unchecked(self):
+        for change in CHANGES:
+            with self.subTest(unchecked=change):
+                window = self.review()
+                self.uncheck(window, change)
+                window.revert_data()
+                self.assertEqual(self.pending(window), self.expected(change))
+
+    def test_several_unchecked(self):
+        window = self.review()
+        unchecked = [("port", ("8443", "tcp")), ("login", "alice"), ("fcontext-equiv", "/srv/mirror")]
+        for change in unchecked:
+            self.uncheck(window, change)
+        window.revert_data()
+        self.assertEqual(self.pending(window), self.expected(*unchecked))
+
+    def test_all_unchecked(self):
+        window = self.review()
+        for change in CHANGES:
+            self.uncheck(window, change)
+        window.revert_data()
+        self.assertEqual(self.pending(window), [])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

