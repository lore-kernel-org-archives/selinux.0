Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492179;
	b=0ZniEvTFy5CDhynPWBGV8yXph+Uh1mYf+gpd2FIQSTOHzNcZJd430YdJwkHqtOqG5Mzb
	 tfIbT3ZFHXtwt02oF4pYpcEnLzZYM4htiOkGRfk/rA1zO876/bHo/ILtdoGZoleKsIQhZ
	 XJm+iuVoX1EpZzaWNgZrkSp+Jzo0z4s/urT4JWtGCDZTCxG/8pbl/eqMTFRnAouw3CJoI
	 qOjiNBtBNVa6h2BH1MoketAyd1+ZRYMdDJUUrxj8EQighicT9kqEpmIxAvFk/denNYvhk
	 RxhEMDIC/aRyoU4eRBzsZoAUeH+h6W5KqSQCREypMZpCgBpcFEutKxAs561kcwbBUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0HcPKyaIqUasEWqUsNBP9K+/Pi97JXF6pCxQZFkSkaI=;
	b=mZKulA56BHjCISqHy2GuNC5XTPxWzBhsFvCZxHniIVBkXppqOAVaS/0fiReca9T3GEK3
	 ye33mNww2kb3tvXNLJpDcLIp4nEzc0ruZ3JrlXVYuIiQ5qUfyl5gaiQQEfCkmFai7+p24
	 d5Tuwv9ggWIxkAKRYJ6vFkdYjHYexh6P+O9KJeX2rhWZQxBl1dOZ1pjQcUjov/lXDqIft
	 6wsoQwFfwXBWVyMrFi4y9A6gBIzys3FI9l2Lg6B006XRQ8Z2Kxge+NyozuoXhqNUiRR9/
	 QSM23uLsd6bcHAnTshF70xdfh/UeOcUriHnaXJf9CJHivyO5dlUBtiBh/VjB6bMjdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHqmZ9Mm;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACB1606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACB1606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHqmZ9Mm
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56075a8ef5cso58134421cf.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492178; x=1799096978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HcPKyaIqUasEWqUsNBP9K+/Pi97JXF6pCxQZFkSkaI=;
        b=AHqmZ9MmwQErzDLWwWjGxZjj+NV+f0NeGec66dZC2XBkVUzPf1WVaJWWcp1JqEyEVK
         h0+A8LZ/AKeW6dprhZ5isYrkEXsw0ct31NuISS+ZetxyyTaZIyKftU5RECWO6CsIMeRL
         sYOOzxtbmqonO5hnSOWrrZcWVP0q6sM03DK0NcGVUHuXuHVWRqEgevsXT/DHX3rmbYGF
         JBkJaeTHn0ZaF+JAwJ1EM/d/AVPVxkPWCqKl4vHrJNHt9dTsLTJ2JEE0PJVo2m+TQO8B
         IyV13j3Tr94wYckOKoEaGmvpNN5pOBh6QOCVR1ajcg2i9t4t8h5vG/IDYVa+fSj7V5T8
         9C7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492178; x=1799096978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HcPKyaIqUasEWqUsNBP9K+/Pi97JXF6pCxQZFkSkaI=;
        b=2hWD13xk9rJj6e7wutyZ9JSy26OJ5jya+/KNZ5Pq1YKO0jNRIYS4BoZhRb9EYXw0/5
         80Oany7WUILDsMe0++dWlcU2HwFqvh79BWMCsGR5qI/lKnwf9CPXEemzJhvcHsfVdbDN
         tYmHcFsBc16x7BL2rrOn+FNQ6rge//f/xttaH3PPfmBSWZRed8403BKliEoRLq8i87hp
         FEkSbY/APmwfnIgLvNQsDIQoZwJhADzYuwhf3pFhMUq0QICrCRj63lZgLE+31O0MFuLq
         EtTkk8Hu7cSb6X2Jf+m1RpBKm+7NHHz2kHfOhAEUzkN/HmeaLo0En1AMkNSkWzjUnSUa
         3lLA==
X-Gm-Message-State: AB4q+uFbYkTrnO/g+rPwOCIdFqYi1Advq2Xq8m+8GbUDXCMALCVjfQUH
	YTlEwFubKFoFgWXB8e8w/2o+0KvNRd3XRkOU+nqk3kny7Dm5EJZj39ikcoYIR1aw
X-Gm-Gg: AZFdTZckUmtDOJyi51AhWlMPV2b8AdlEOLD83E67lohE8yGRiMdda9X/SovQVlTUIxo
	ENqANn36+V0AvDTepbn+U1DiRZO0YGm5NlW5Dj9K1yBZz0e2rSoHogBc89Y054BniuoQWKWVU5M
	YT1oNxhLW38LhaxDeh8IPb2/QSQQw2Gq6zMnz8g9XRj7fXEKL/fg68P6W2Gcgu2Kf09EyaIGHrO
	rpR1+tGOeNExwQmTLTyGff+Po62N1fxRemYJ9V0DcClBVaAKgGGa08+k67NXJ0f3XcKyA+Sw3bv
	OFx17D4IJ0D9lOFSrsmfqtWHhWIZkmq0tHefX4dfvW7QWpsE8z4vv6WDpU2jk1FbxnYJhCO27G3
	XaIr4FrMk60+e034lpnEO9scSPtq2rt+3FrqrI6ki/KYmEQlvYjKqetRrE5GXQbqP04qkfi77T5
	OvYHKIKr28DNUNfjAweuDA+ulAibZakfLyxI6WsszdIZ7D+i9OXUvUy8rQzk7bD+IF0SzfWostY
	Rkau7RtROza4ySbh9KxclINCo/a2lCY8TeR2ZEMivM95vBE/bDBP6ybf/+zzIkymjxzCPFSF7t9
	T6i0UzpKscPoJS1GQjrnFv+Wfhn5GZ0CxSK9s/Bf274O3GPFCrNYUH5OsYgGRMcnJd2kgatmZfC
	WGPwJLmaiq0byLDA2UIi8nwjwSgwu4WXm4j3mEnqT0Fj8MDhHv2geBuuid+7O2OKUCY+aiI2rby
	fdWaCuqpcRTW/J7vMGV8eTSGedsFtncn8gVN9GZtu3jr1eJNfSKGS0eAv0j6qCx23oWog=
X-Received: by 2002:a05:620a:4694:b0:95d:462a:5d1c with SMTP id af79cd13be357-95d462a609emr2141886185a.83.1798492177320;
        Mon, 28 Dec 2026 13:09:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 249/423] python/sepolicy: gui: add a file equivalence in the direction of the dialog
Date: Mon, 28 Dec 2026 16:03:20 -0500
Message-ID: <20261228210648.3758819-249-stephen.smalley.work@gmail.com>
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

The Add File Equivalency dialog of sepolicy gui installs the rule the
wrong way round.  With /srv/www as Path and /var/www as Equivalence
Path, the command that is sent to the service is

    fcontext -a -e /srv/www /var/www

so that /srv/www keeps its labels and a relabel gives the files below
/var/www those of /srv/www.

Path is the new path and Equivalence Path the one whose labels it gets:
the list of the page has the two columns in that order, the dialog is
filled from them in that order for Modify, and the help page gives
the command as "semanage fcontext -a -e /var/www /srv/www".
update_to_file_equiv() reads the two entries the other way round.

Reference: ANT-2026-W7W561AU
Fixes: e6a1298e5421 ("These are massive changes involved in building new GUI.")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                     |  1 +
 python/sepolicy/sepolicy/gui.py              |  7 +-
 python/sepolicy/tests/test_gui_file_equiv.py | 90 ++++++++++++++++++++
 3 files changed, 96 insertions(+), 2 deletions(-)
 create mode 100644 python/sepolicy/tests/test_gui_file_equiv.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index ee8e2990c788..595de9e88c1c 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -29,6 +29,7 @@ test:
 	@$(PYTHON) tests/test_gui_customized.py -v
 	@$(PYTHON) tests/test_gui_update.py -v
 	@$(PYTHON) tests/test_generate_spec.py -v
+	@$(PYTHON) tests/test_gui_file_equiv.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/gui.py b/python/sepolicy/sepolicy/gui.py
index d5d20d820dd0..68645a6c8d29 100644
--- a/python/sepolicy/sepolicy/gui.py
+++ b/python/sepolicy/sepolicy/gui.py
@@ -1988,8 +1988,11 @@ class SELinuxGui():
 
     def update_to_file_equiv(self, *args):
         self.close_popup()
-        dest = self.file_equiv_dest_entry.get_text()
-        src = self.file_equiv_source_entry.get_text()
+        # "Path" (file_equiv_source_entry) is the new path, the target of
+        # semanage fcontext -e; "Equivalence Path" (file_equiv_dest_entry)
+        # is the existing path whose labeling it is given.
+        dest = self.file_equiv_source_entry.get_text()
+        src = self.file_equiv_dest_entry.get_text()
         if self.modify:
             iter = self.get_selected_iter()
             olddest = self.unmarkup(self.liststore.set_value(iter, 0))
diff --git a/python/sepolicy/tests/test_gui_file_equiv.py b/python/sepolicy/tests/test_gui_file_equiv.py
new file mode 100644
index 000000000000..e228c0e6224b
--- /dev/null
+++ b/python/sepolicy/tests/test_gui_file_equiv.py
@@ -0,0 +1,90 @@
+# Check that the "Add File Equivalency" dialog of sepolicy gui queues the
+# equivalence that was entered: "Path" is the new path and "Equivalence
+# Path" the existing one whose labeling it is given, which semanage spells
+# "fcontext -a -e EQUIVALENCE_PATH PATH".
+#
+# Only the handlers behind the dialog are run, on a SELinuxGui object whose
+# __init__() was bypassed, so this needs neither a display, D-Bus, setools
+# nor an SELinux enabled system.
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
+    # requires setools) at module level. The handlers exercised here use
+    # none of them, so provide placeholders while the module is loaded.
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
+
+
+class ListStore(list):
+    """The little of Gtk.ListStore that the handlers use."""
+
+    def append(self, row=None):
+        list.append(self, [None, None, None])
+        return len(self) - 1
+
+    def set_value(self, iter, column, value):
+        self[iter][column] = value
+
+
+class FileEquivDialogTests(unittest.TestCase):
+
+    def setUp(self):
+        # Bypass SELinuxGui.__init__(), which builds the whole window and
+        # connects to the org.selinux D-Bus service.
+        self.gui = object.__new__(gui.SELinuxGui)
+        self.gui.window = mock.Mock()
+        self.gui.current_popup = mock.Mock()
+        self.gui.update_treestore = []
+        self.gui.liststore = ListStore()
+        self.gui.cur_dict = {"fcontext-equiv": {}}
+        self.gui.modify = False
+        # The entry beside the label "Path" ...
+        self.gui.file_equiv_source_entry = mock.Mock()
+        # ... and the one beside the label "Equivalence Path".
+        self.gui.file_equiv_dest_entry = mock.Mock()
+
+    def add_equivalence(self, path, equivalence_path):
+        self.gui.file_equiv_source_entry.get_text.return_value = path
+        self.gui.file_equiv_dest_entry.get_text.return_value = equivalence_path
+        self.gui.update_to_file_equiv()
+
+    def test_add_queues_equivalence_for_path(self):
+        "Path is the target and Equivalence Path the substitute"
+        self.add_equivalence("/srv/www", "/var/www")
+        self.assertEqual(self.gui.cur_dict["fcontext-equiv"],
+                         {"/srv/www": {"action": "-a", "src": "/var/www"}})
+
+    def test_add_semanage_command(self):
+        "The command sent to semanage is the one of help/file_equiv.txt"
+        self.add_equivalence("/srv/www", "/var/www")
+        self.assertEqual(self.gui.format_update(), "fcontext -a -e /var/www /srv/www\n")
+
+    def test_add_list_columns(self):
+        "The new row has the column order of file_equiv_initialize()"
+        self.add_equivalence("/srv/www", "/var/www")
+        self.assertEqual(self.gui.liststore,
+                         [[self.gui.markup("/srv/www"), self.gui.markup("/var/www"), None]])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

