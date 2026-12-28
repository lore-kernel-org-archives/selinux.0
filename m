Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492180;
	b=2xsls3FbAXzlqfjKHUjFtnTNgQy4bftsg1yFwCqubjaXE4NpfUtDgATFJcKuDfxpO/Ud
	 E7qJcA5Ziin4iYpBKV+UfN0OpsTVvRMl31/2FOERu3IWD9HKksTxOfC/edCNTZ8yu4arc
	 aQDji96laGcmSCieF0pjTE66F4j374ljVuV1nbw2gGfvF16nXUDVR5Gj2ySaLVNKCtFSQ
	 NL6yRzdqFoHEpus28+GteOOiLfEHQVMfdquZOqxAcQhRookPgowX/9ZgDNZGhyNUHNgTW
	 N/GO5MjBTZrPWpp+LsV3VBJdpTkejgi/QMAz2s5fseTyNjQhSjSCErf+mL2B9dPC1nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AiNFH16Mbv0qeF3bVQgsohO8P77gpBRIVwQWaRbd5Lc=;
	b=IIFXwg04GzEwK3TR4qlt3nGFkEpFg1b7d2rz4WL8Ej+28wBIvH/oYjLUAb1FxA1tzK69
	 2XT7ItnG+5aaWVC4+xcHYXe5B/bmHEHkrkjWnTNGt4q2uCuDrMdiv1IxdCKvsBLQFtjlJ
	 Y/pi4e9eX1O0d2I6Zc6EDKSCp1jcr+CefLAJzNltf+pwKa+aP8z+gReR7pFeGuOfVgvmC
	 3xuCvJYAbYw2SuM1RpT9HKDRk/8Qp89LfCO0/p6jTjbxf33Wf9/2+ibBJ0Ba1ejiOAfWk
	 Y5bO3AShtBmUFUvMC6dhkXez0PczDvt/A9RqYBS+QC54+F3djye1cD6nI0X5KlfMCfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COaMHWo3;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0971606A69F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0971606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COaMHWo3
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9543c361cb3so691909285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492179; x=1799096979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AiNFH16Mbv0qeF3bVQgsohO8P77gpBRIVwQWaRbd5Lc=;
        b=COaMHWo3+glBvRzLXT+FERU1Mmq9j5/FknLmAj9zozFnYm4CcrFeAxlA149y46dnNa
         0JYWff3Q9tu3RmcqEkKkun5/AjMEBUsVDiBDNs/ofVJL1eky8W/y7rWU/lp9T79GaGlV
         40fy/e0APEe8oP8ySjU8Q8xHONoBZnZVKDlO8bwNZ7h9b/PqDNQSszbYm0udhTPPRHfr
         Mq0TCkgM5wA2Eb30IrjaJYSdmsfyu1054U2YHmwPZgWOuOCskVCKpCPEoBwluqn4Pj8i
         rlO8ziDcfSePW0NZgPCiDRaQpGBDY7i7aDBf9yswRExXakXx/Q+QlglqRN4d3OVVh1xw
         1hRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492179; x=1799096979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AiNFH16Mbv0qeF3bVQgsohO8P77gpBRIVwQWaRbd5Lc=;
        b=pvwYDVy8nqB9iNCl523PPSkFmFUTXxnooRBlC0WrzZc8XpU1PtoxRi2xWSCFhSc+ZN
         M7x+wqJ2GICXMersHLSh2tBArHRYpmZSysKuSEclqUw9cIYO7yQdOJ/4g21GZhUnCi7O
         z+JZuTIGp1b62aBON8pnPFA2AxOgI8nnoZk8RgmjtN1FSUwpPzml6OIYj+jWt6UqOK1n
         fy3mf1pmIGAAnGRBlMIQQC15HM2i2R8qTiOJfOHBo9HgKBvHwG2eSX0WMYf5LGl0R1f5
         QgcqXY6vbi3wz4aWfqjguWxw/g77W8aq2PCNkMzQsOt48lBRj5rsE2et/LryZdybEUFE
         IMew==
X-Gm-Message-State: AB4q+uF2b87y9DjytZl7WWYLnzVFnSgWHeHtsKkSiiI9HXulOcsx2PhX
	BKopd4qlFrfqkkXT1aD5MzW78n6kPtr7RBMzkdu4vNbw6WzAGt8Plsuff5KFSwhf
X-Gm-Gg: AZFdTZfOgHWZFaEzkX0ghCnyJanjliyFp5MPIwl7cjp/cHMkonvDk9jMd+HNYF8rMIf
	HFD767ye88d8sirx0DkdmJGUf5tuWGZVAGT0xlQIjOvmPUpnuihf/mD6f4G9/Tvc4TfZH9PiVaX
	wOqAfJgnH4FRVPDQd76IS0AmBy/VD98SMwgtOpj5RRdFzvvZ6qDv3XXZvxnbVfRWcAI4TLP4Pj1
	MOsuyT6w0twX0Wp729sF2wjMro0Dj4kEmsbtf9qVdqsvdbMjC+I3UV+sDsO6WMyIIVFSN3GpQtd
	yE6onQRI9DS16MWnvuPw4F9O4r1QaRsAK5VcVstCn+eX9SP7LWP/OSHO1yYYXyIe+L/JqSPwzRu
	6uJDFSgsWPshx8Cjs0DJFZtRHC7/XEO6+M+8AtxeqeDUGMeLLymMSm1HZ0uRpVrlcIqNDuR8Cgl
	MPi1v3LqliIlilJC8UoYh9M58nBxGBnD8K7bN05OSmkE8Ab4gNPBncrVe8bSA3SZ8Wo7ixouVhe
	nzDyLtNkX5UAPfTvpriCct+nf1zOBMt1RIYP0551uOOCo/vs6BMKZicypso/XjiqZIeJkEG2BB9
	YiqVMPQHoFW3xK9JjECjJnNoJ2bvfN4VKM05iHpmGjcI9F+f8vRlvveYt8Nw5UPATw4RQQCv5pQ
	QmSFQr0SNGWB1cCH9uHn8Gf7Qackh0ZKfSAC9c/Z23M1lmLqfaTS39Az3FrRq3kYEcCmRHwn3Ac
	shX2f2phAqK5nrdQeEpOO2MkLamH9156t/6klhwtXYC2ZTtgZZphrKJQg0m7kzoH3ZDqfVBp5Tv
	JEzcDZdgJZvAgM63w==
X-Received: by 2002:a05:620a:29c9:b0:94c:9869:262a with SMTP id af79cd13be357-9562c002be1mr3742767985a.15.1798492178939;
        Mon, 28 Dec 2026 13:09:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.38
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
Subject: [PATCH 252/423] sepolicy: gui: report an update that the D-Bus service refuses
Date: Mon, 28 Dec 2026 16:03:23 -0500
Message-ID: <20261228210648.3758819-252-stephen.smalley.work@gmail.com>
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

When the org.selinux service refuses an update, sepolicy gui prints
the error on its standard output, which a user who started it from the
desktop does not see, and forgets the pending changes as if they had
been made.

update_the_system() catches the exception of the call, prints it and
calls init_cur() in every case.

Show the error in a dialog, as on_disable_ptrace() and
relabel_on_reboot() do, and keep the changes pending, so that they can
be corrected or reverted.

Reference: ANT-2026-LVNTUYYH
Fixes: e6a1298e5421 ("These are massive changes involved in building new GUI.")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                      |  1 +
 python/sepolicy/sepolicy/gui.py               |  6 +-
 .../sepolicy/tests/test_gui_refused_update.py | 77 +++++++++++++++++++
 3 files changed, 82 insertions(+), 2 deletions(-)
 create mode 100644 python/sepolicy/tests/test_gui_refused_update.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index a00ee46149d3..b7cf79157957 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -31,6 +31,7 @@ test:
 	@$(PYTHON) tests/test_generate_spec.py -v
 	@$(PYTHON) tests/test_gui_file_equiv.py -v
 	@$(PYTHON) tests/test_gui_review.py -v
+	@$(PYTHON) tests/test_gui_refused_update.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index d45b2ed13f49..e56c5b1cf6d0 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -2466,9 +2466,11 @@ class SELinuxGui():
         try:
             self.dbus.semanage(update_buffer)
         except dbus.exceptions.DBusException as e:
-            print(e)
+            # The update was refused: say so and keep the changes pending
+            self.error(str(e))
+        else:
+            self.init_cur()
         self.ready_mouse()
-        self.init_cur()
 
     def ipage_value_lookup(self, lookup):
         ipage_values = {"Executable Files": 0, "Writable Files": 1, "Application File Type": 2, "Inbound": 1, "Outbound": 0}
diff --git a/python/sepolicy/tests/test_gui_refused_update.py b/python/sepolicy/tests/test_gui_refused_update.py
new file mode 100644
index 000000000000..30ff1de16d88
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_refused_update.py
@@ -0,0 +1,77 @@
+#
+# Check what "sepolicy gui" does with the pending changes once the org.selinux
+# D-Bus service has accepted or refused an update. gui.py is loaded from the
+# source tree with placeholders for everything it imports (PyGObject,
+# dbus-python, the selinux bindings and sepolicy, which requires setools), so
+# this needs neither a display, a system bus nor an SELinux enabled system.
+
+import importlib.util
+import os
+import sys
+import unittest
+from unittest import mock
+
+# Do not leave a __pycache__ behind in the source tree.
+sys.dont_write_bytecode = True
+
+GUI_PY = os.path.join(os.path.dirname(os.path.abspath(__file__)), os.pardir, "sepolicy", "gui.py")
+
+UPDATE = "login -m -s user_u -r s0-s0:c0.c3 bob\n"
+REFUSAL = "MLS range s0-s0:c0.c3 for Unix user bob exceeds allowed range s0 for SELinux user user_u"
+
+
+class DBusException(Exception):
+    pass
+
+
+def load_gui():
+    placeholders = {}
+    for name in ("gi", "gi.repository", "dbus", "selinux", "sepolicy",
+                 "sepolicy.sedbus", "sepolicy.network", "sepolicy.manpage"):
+        placeholders[name] = mock.MagicMock()
+    placeholders["dbus"].exceptions.DBusException = DBusException
+    spec = importlib.util.spec_from_file_location("sepolicy_gui", GUI_PY)
+    module = importlib.util.module_from_spec(spec)
+    with mock.patch.dict(sys.modules, placeholders):
+        spec.loader.exec_module(module)
+    return module
+
+
+gui = load_gui()
+
+
+class UpdateTheSystemTests(unittest.TestCase):
+
+    def setUp(self):
+        # Only the state update_the_system() works on, no window
+        self.gui = gui.SELinuxGui.__new__(gui.SELinuxGui)
+        self.gui.dbus = mock.Mock()
+        self.gui.close_popup = mock.Mock()
+        self.gui.wait_mouse = mock.Mock()
+        self.gui.ready_mouse = mock.Mock()
+        self.gui.error = mock.Mock()
+        self.gui.update_treestore = []
+        self.gui.init_cur()
+        self.gui.cur_dict["login"]["bob"] = {"action": "-m", "seuser": "user_u", "range": "s0-s0:c0.c3"}
+
+    def test_accepted_update_is_no_longer_pending(self):
+        "Verify an update the service accepted is dropped from the pending changes"
+        self.gui.update_the_system()
+        self.gui.dbus.semanage.assert_called_once_with(UPDATE)
+        self.gui.error.assert_not_called()
+        self.assertFalse(self.gui.modified())
+        self.gui.ready_mouse.assert_called_once_with()
+
+    def test_refused_update_is_reported_and_stays_pending(self):
+        "Verify an update the service refused is reported and left pending"
+        self.gui.dbus.semanage.side_effect = DBusException(REFUSAL)
+        self.gui.update_the_system()
+        self.gui.dbus.semanage.assert_called_once_with(UPDATE)
+        self.gui.error.assert_called_once_with(REFUSAL)
+        self.assertTrue(self.gui.modified())
+        self.assertEqual(self.gui.format_update(), UPDATE)
+        self.gui.ready_mouse.assert_called_once_with()
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

