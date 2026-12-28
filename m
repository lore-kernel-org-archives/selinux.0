Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492177;
	b=vzwpp1Foqnf8vvOMhQBMDCRY9mV4s+WBp6iOyPXLWJP2S6rrF/4zPAxfXqaa52V6QxYf
	 XSyFmqtz8aVzA5cs6OiwT/D4hFdLF9bUvZQkYeENBtl99AfODUWMaVO3Ymdj/6or+kZU4
	 okaY9lDRo/8UFj90RlGe/ZpTS8WMQ3rdXzh5vP0OUwzedqSOxUgw+fyBdiw38ZM+uB6K0
	 KOaAPxYsG0MFWqy31wwJioaXyCwyh7U1ci3s9xabxlJP4GUePU73KDoV2eKACU833WY1j
	 20R8byN0/roeQkIdW5Cv8cb2JKtEiTrmt9p4x1P5yLGmeUvXsPgh4t1nxPTy/A25bFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+PSigmyyd88Hv3SXD+ryFxLSqBXZDkBD0/uOCgRTatk=;
	b=WYk+/PjheBJlvutDvXUa0qTXmISQ19n64ONCTf1holeIM6zDSVtPYM8GFjmcR+UA1fd/
	 RiRIJp7RQ43BzBuiFvFwuuXL1gspHEQMD3h8Dd9kyvLv4RCPntBz2hRXUplfvF1cY8BIB
	 uI0EjC28p2w5qCn7MEhHtZroejhHDzqIERQV9IHToiLgVtR02QFUPFJ0tnMcKl80G9pOh
	 K+RI/ZyvRcPUanS4Lq8gG+b47CWJ31NUquI71pM4eZmNUEHX4kBzOCR4Owf3TfHgNHHkL
	 3KQaSorjeIPyrIoTBq8sZWz4i25UtshjBzcBX9R36QWrgHDCYP8ZUpov92N0uJ1ev6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usRutQVm;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D39C606A696
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D39C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usRutQVm
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-954596b8e8cso609997285a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492176; x=1799096976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+PSigmyyd88Hv3SXD+ryFxLSqBXZDkBD0/uOCgRTatk=;
        b=usRutQVmodz5XPcjVLQV+1P0ofEKGkMBL7+KNdV093PI394l/zA4NyGu5sGKiN/zN9
         8p+pU2XoCZ53OYeUK/H+bC5fGi/5yRuRuEVoC+CuhnA0wnk4O9sUR2Zg/Xqns0/rhJH1
         WM0Y8kfweyIUCAiCaeuHcPA2uk1VP6yJLR26M/tB76AcEpu2TwVJHRKlOa3o1VnBfFA5
         LAGaIC4/LIRoYN+bn5hFa9wi5uN785HDJtXVdK796c+QQj7sRJIfym1DLMwgZXCOP523
         1wLGIaDV4E8BFWjdNKA0AX+meZ2JfUmaFOMV+rZjuIPBTvNBhh6WbSRoQ8k+RXA0zIuO
         k8jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492176; x=1799096976;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+PSigmyyd88Hv3SXD+ryFxLSqBXZDkBD0/uOCgRTatk=;
        b=tyAXDC7SpOtvZp/Yz0FvR9QdCTnmYHsstaVEILAKczs5X47mEYDuXYm++/ninLKRaF
         JAMNQ6fN2uSExN418DUht0rt3nJP2vraFTc03kwiEi4mOpDby9MocXW4/b858G5KnW85
         B6CQr8bwwv0eBUKxAgZgWYlhrSIRkBgPuGlMXYgTY1hdhj76XUlyiaB+jmUX6wjG6WPY
         /TbczZe9mspGPV+BpsqTXl0xmvyeB8dPregJox0t+iJJ/drHN6PN8AhtJEXnHLruYxz8
         8QTQNFxl1ibvCHdRdJ79fJhB6tfY9+UAwYbVh7fkjZtBdEndHiutKg7TOLUKxFzYnhGW
         qubQ==
X-Gm-Message-State: AB4q+uF7w4sjjJkdurHBDNSYMVDVIJ3Up1O5JdaKoR0AQmYJciFhzbF3
	rEcWq7RtNYJ4mt086ak0UQfenDQQvw5bSSzM0qXTCPZKIbB/n0h3rITUonp5WKyx
X-Gm-Gg: AZFdTZfiUJPYfYNDF7SPiIRzw1eHHy8Vjw7zNiYpofgD20ued3Mjm5JGHX+AXEgtTIV
	X1E7VYbJumfCVyEmGzbJtdIbCq5pR4Z38HoCrxKSgHAuP9rZtHHH9TgYlvivZ8uanZ+hNxNa4qv
	AktrQ+yfd5gCmgfMETWQnZesT1bqDEmlk3UxohOaxITjgeJXtbGEUYxIPY5MgS6w7WNBGYHNiMW
	LrbXmNODXH1C+j+Kc6rkWi747DJES6sKQ2SOy0lk7LhdA68gV6xX0eWOGcNo61QvLxYMrGhmH1V
	FkAMTcPBa0aNGxMPEL1InBXJXV7Mw7KdNyfdHLDH0zF8V842cKokjNnB2WdADtk+xRk7rZnFRCx
	/mB489J6hb/N5kYvljOOZ5Fts4CNs3zBsQCvJ92H+692Uhhbqrcm8yor5il59JZ3RnJQcfR+QKB
	nh9jvV7Y3pCCAzy3UF7M01H1JKjkkUYKTkmYbdLim4YCP/uzM8qceihMTgym0ODeqQq+Yci30/v
	P4YfN0NAKCTZZvgWzx5jzG7w+nBXVPsOAV3cOE8gcDCKsgIrrCqbOG7+OZasCzp1j5+JBSnPRSO
	LAX3qERYtpa0kmL8qrDBkeeSD33Gi6YBxAxNovkrJXQqKbkg+FfsL3YGpgGMkvQDC1Dk28Vh0Cv
	5eLVMSOLl1qv7voWcXh+MnfD7ddoljsd4Cl5DfoFhUex5IFpPYNDpRE1Ea5fKUbRejA1vK01WsE
	dKSVd4tRj3Q4e1XYA8HkUzrv0FToomI8HPIfI+ke1WAYlcHjHkXPDSCxtdh9UWbBGuasoa
X-Received: by 2002:a05:620a:460b:b0:94c:913a:457a with SMTP id af79cd13be357-9562cab5254mr3957379885a.55.1798492176262;
        Mon, 28 Dec 2026 13:09:36 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 247/423] python/sepolicy: gui: tell Update from Revert by the button, not its label
Date: Mon, 28 Dec 2026 16:03:18 -0500
Message-ID: <20261228210648.3758819-247-stephen.smalley.work@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a session whose language has a translation of "Update" in the
selinux-python catalog, the Update button of sepolicy gui opens the
Revert Changes window, and Apply then applies nothing: the queued
changes are dropped, the service is not called and no error is shown.

update_or_revert_changes() is the handler of both buttons and compares
the label of the button with _("Update").  The label is the one of the
glade file, "Update"; the other side of the comparison is translated.

Compare the button with the Update button instead.

Reference: ANT-2026-HGO2DESE
Fixes: e6a1298e5421 ("These are massive changes involved in building new GUI.")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                 |  1 +
 python/sepolicy/sepolicy/gui.py          |  2 +-
 python/sepolicy/tests/test_gui_update.py | 77 ++++++++++++++++++++++++
 3 files changed, 79 insertions(+), 1 deletion(-)
 create mode 100644 python/sepolicy/tests/test_gui_update.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index 270bead9bb20..ee8e2990c788 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -27,6 +27,7 @@ test:
 	@$(PYTHON) tests/test_generate_initscript.py -v
 	@$(PYTHON) tests/test_generate_symbols.py -v
 	@$(PYTHON) tests/test_gui_customized.py -v
+	@$(PYTHON) tests/test_gui_update.py -v
 	@$(PYTHON) tests/test_generate_spec.py -v
 
 install: python-build
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index 79efabcc899b..d5d20d820dd0 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -2434,7 +2434,7 @@ class SELinuxGui():
 
     def update_or_revert_changes(self, button, *args):
         self.update_gui()
-        self.update = (button.get_label() == _("Update"))
+        self.update = (button == self.update_button)
         if self.update:
             self.update_window.set_title(_("Update Changes"))
         else:
diff --git a/python/sepolicy/tests/test_gui_update.py b/python/sepolicy/tests/test_gui_update.py
new file mode 100644
index 000000000000..83bde7a256f9
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_update.py
@@ -0,0 +1,77 @@
+#!/usr/bin/python3
+#
+# Regression test for the Update and Revert buttons of "sepolicy gui": each
+# must do its own job in every session language. Neither GTK, D-Bus nor an
+# SELinux enabled system is required, because gui.py is read straight from
+# the source tree while stand-ins replace the modules it imports.
+
+import importlib.util
+import os
+import sys
+import unittest
+from unittest import mock
+
+GUI_PY = os.path.join(os.path.dirname(os.path.abspath(__file__)),
+                      "..", "sepolicy", "gui.py")
+PLACEHOLDERS = ["gi", "gi.repository", "dbus", "selinux", "sepolicy",
+                "sepolicy.manpage", "sepolicy.network", "sepolicy.sedbus"]
+GERMAN = {"Update": "Aktualisierung", "Revert": "Zurücksetzen"}
+
+
+def load_gui():
+    sys.dont_write_bytecode = True
+    spec = importlib.util.spec_from_file_location("sepolicy_gui", GUI_PY)
+    module = importlib.util.module_from_spec(spec)
+    modules = {name: mock.MagicMock() for name in PLACEHOLDERS}
+    with mock.patch.dict(sys.modules, modules):
+        spec.loader.exec_module(module)
+    return module
+
+
+gui = load_gui()
+
+
+class UpdateOrRevertTests(unittest.TestCase):
+
+    def click_and_apply(self, clicked, catalog, labels):
+        """Add a pending login mapping, press the named button, press Apply.
+
+        catalog translates what gui.py passes to _(), labels what the glade
+        file shows on the buttons. Gives back the service's semanage()."""
+        window = gui.SELinuxGui.__new__(gui.SELinuxGui)
+        for name in ["dbus", "update_window", "update_treestore",
+                     "update_button", "revert_button", "close_popup",
+                     "wait_mouse", "ready_mouse", "clear_filters",
+                     "application_selected", "previously_modified_initialize"]:
+            setattr(window, name, mock.MagicMock())
+        window.update_button.get_label.return_value = labels.get("Update", "Update")
+        window.revert_button.get_label.return_value = labels.get("Revert", "Revert")
+        window.init_cur()
+        window.cur_dict["login"]["bob"] = {"action": "-a", "range": "s0", "seuser": "staff_u"}
+
+        with mock.patch.object(gui, "_", lambda msg: catalog.get(msg, msg)):
+            window.update_or_revert_changes(getattr(window, clicked))
+            window.apply_changes_button_press()
+        return window.dbus.semanage
+
+    def check_session(self, catalog, labels):
+        semanage = self.click_and_apply("update_button", catalog, labels)
+        semanage.assert_called_once_with("login -a -s staff_u -r s0 bob\n")
+        semanage = self.click_and_apply("revert_button", catalog, labels)
+        semanage.assert_not_called()
+
+    def test_untranslated(self):
+        "Verify Update applies and Revert does not when nothing is translated"
+        self.check_session({}, {})
+
+    def test_translated_messages(self):
+        "Verify Update applies and Revert does not with translated messages only"
+        self.check_session(GERMAN, {})
+
+    def test_translated_messages_and_labels(self):
+        "Verify Update applies and Revert does not with translated messages and labels"
+        self.check_session(GERMAN, GERMAN)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

