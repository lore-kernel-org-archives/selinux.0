Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492087;
	b=yfQPL8llUzsz2c4RyTP134yalCc2P1o21/PSHqBZMedvQ5ZzzkCQJInhbhtSU99P/ist
	 lGmTm+zEsGA3Q35oKmOHGYA6eC1L1DWx2TgygzneXcb6Wt7TOAbb9cmc1mf95J3xBRy+Y
	 Ji28UV5fgavGoF86Y+LHZHLZIcHudc/q8iVtN5K3Ohzw6RmKlBkGlAk0JrAZHpc4Mxhas
	 J14hzTKBVU5n5wV0LeEcfrtw0dAXKihwPpexOPoIyUFLIxMiuzmHpstxVerTiqM9/dnLH
	 UtgdwN7jXfCyjOyR1mrjkUB2XMYcbighSbEWUSirMD4Dt0367gZIQW8cDBAQjGGBLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UX+qGi/rUE66f6Qy1jPhllp+RS6wV0E0SakiYQmH1so=;
	b=j1AYWXmaYgySpkbBQg7bVHAT+vTH2j3t92aqV8uogxv6pTqDgIpiz5XFcE++Rew8/TZ7
	 WsDSe9W7SyRlgB1Z87NMcjqr41CGFLH86ST1d1TkAuuLuPF9m9rGG2aWEhe/zHs+WjKLn
	 H7rMvE6leS5ZiEkSIAx8e7sq1PxU0Ha4VfYRzIt2uVVcN8JcpHwQOywJrCJ/8FYs7fqyd
	 tDjSe/S2mCujdWV8tgP+mnmCe6AQGuiXPmLeVf5zWW93SotLzvF3aMO6PCgmJWM4iHpdf
	 7c47MurECqOFgNces8HJfsY34DDa+ZWwtTj562nMJbCWLVAxud9fVno41T72fVYbtqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v9R/t+IJ";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44093606A69D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44093606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9R/t+IJ
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9545d18b1bdso622535585a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492086; x=1799096886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UX+qGi/rUE66f6Qy1jPhllp+RS6wV0E0SakiYQmH1so=;
        b=v9R/t+IJyTfr4QunowehDVZQBlJ7mKLFbivSP2SmLTb+wyvt/AW4GU51hhbZ9pUeWt
         /GJpgI/JNwS27xkWhy48P1DrxIXliluuove4UeXwHmYvLUDap7mY2F7nfmr6iMe8fOLC
         LjsIsQ1SfL4GTgy1fcpCPbgq53lEY+qx7eMkBbryW48Zx/U22n4fGmHwqTOCZjZz+Z+3
         dD4qCddhvrM+/shJlQAvxdW5N3QSvdto+VXw0tBae77RqsouPlXLl2Bjw++yHcuXTHAp
         BGQqQ0BM46mIk1qBcjulMqLwMhllptT0SACu3IXCWQZPGCHpfqZEVDllf+UdRndfVI6Y
         lpOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492086; x=1799096886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UX+qGi/rUE66f6Qy1jPhllp+RS6wV0E0SakiYQmH1so=;
        b=2ZJb9nLsUpD3H5amUaNYhPIAjuH2u3pPMhaUPPIT3cZyHrOD4+ZmkvN08CZrdtFwd6
         Qlw7rOwlNnT3aZE1/qzeaDRWNl+rmx2xk/4XCLOP6ERZpj8gI379uKicFdm0DHQmo/wy
         s0uTcmUvq3WxSR0MydWgIxJ5uz18pcmk87PeoBOybGTyCMZ3gegUpA+vZauqJ61zn5HF
         xBpX8sQt2s6SGK1X++p3RYCsGuddlV8GESKPeUsevzmki9qO4Wb87VZTbmUpOiouIELg
         N/S7dSRQwQv/juYr2wT+JwZzBd0CqLndkVdI6BwH+4UnGu+GBltxC0O2XChOdXMj0yKx
         VsvQ==
X-Gm-Message-State: AB4q+uG6l3u+IPVS+s5R4R0PIYZuO65TBzAACqx7kSs2qT9Dholhnog7
	xIKV9pZ3OYN4T7Zi47jcQaRV0tEn3EHOGG0PQLabbS3mqkLHwmU+KCMXsyhBrmjb
X-Gm-Gg: AZFdTZfO2nufBm03jfGSPbUxpa7/vZIq1XRKxwZZtaJftqO/wyVJaBK7s1y7aehOy/f
	6DhdAeDAkjGyKR9MV9kyXeMD0zwoIOAF6OWWD494vuGn3smXDZ3JlTCcS623FhqkOHi2dWXV+Ur
	3JXvixbYg5xBfyBjrMBT1X/rQ8rhfrVrkFgyn7HMS1Q3SHD6qlnLQvBnATGPbuD3y8AUSOQxO/O
	r6tz1qudTMuzXv8oe87sHRByQC4v/LU4OKKmS9k4tamc5jEj37QrN82x+mBGxIVJxpVcJ/d0QdB
	8XtGjVWJY29UtLmzJpvi6n3gyb6RVp9BMCSaB/X7vPEbD7gzfPCrlEhCScUdu5+E8Bwr2NT1qVo
	NXXuZBKEIQFjm0I3r6smup2JkqrE4ucZtb8CJTNa7hBEK9z23ub8o6A0DFzbW/OS0y2dAUNuH/S
	15EfUb3zixYZv8mNZ2rsqGSovSH+ANJvBM1SzTkQBbcCmQHmQjkAwTKKYrblNNY+UtHolz0MlR3
	zQTx9doM73hyzXE60rGYA7tjAzjvZbxfpDqeKBsz/qFjpTMxSWbRcCZaEMrh8n5mXAkyREUL3/O
	XTA7ZW9IGHknqqq2kGhCWVtD4QxTnPR4vQp+LjS2MPlvwVj61ENNwMlYI9ZDiAoXHozwbhZFHKh
	qVIlHTtTmSDScLQpYBbkvSLlNay6KadK9mRvWVLLFd+jfLrWgrgZvO9yzAHfo5WAmQE8LLgKYMp
	LDpI6H14fOUEQqul9Cnd6e1RBvzxbzqimdeZcUaan+fnw9OZDj0yYNDijMt1/7p9ZaFii5
X-Received: by 2002:a05:620a:46ac:b0:964:8e23:9a9b with SMTP id af79cd13be357-9648e23a031mr767728785a.64.1798492086254;
        Mon, 28 Dec 2026 13:08:06 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:05 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 096/423] semanage: ibendport -a: modify an end port that is already defined
Date: Mon, 28 Dec 2026 16:00:47 -0500
Message-ID: <20261228210648.3758819-96-stephen.smalley.work@gmail.com>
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

Adding an infiniband end port that the policy or a local record
already defines is meant to modify the record, as for the other record
types.  For ibendport the message that says so names a variable that
does not exist in that function, so the command ends with

    NameError: name 'port' is not defined

before anything is modified.

Use the end port that the function was given.

Reference: ANT-2026-QE2I4EU8
Fixes: f5d4b60e69e8 ("python/semanage: Allow modifying records on "add"")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile                |   1 +
 python/semanage/seobject.py             |   2 +-
 python/semanage/test-ibendport-store.py | 167 ++++++++++++++++++++++++
 3 files changed, 169 insertions(+), 1 deletion(-)
 create mode 100755 python/semanage/test-ibendport-store.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index 2944f51af238..6b5895ed739e 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -33,6 +33,7 @@ install: all
 
 test:
 	@$(PYTHON) test-permissive-store.py
+	@$(PYTHON) test-ibendport-store.py
 	@$(PYTHON) test-login-import.py
 	@$(PYTHON) test-boolean-import.py
 	@$(PYTHON) test-boolean-store.py
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index afa3e73a396e..989d46bf1229 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -1684,7 +1684,7 @@ class ibendportRecords(semanageRecords):
     def add(self, ibendport, ibdev_name, serange, type):
         self.begin()
         if self.__exists(ibendport, ibdev_name):
-            print(_("ibendport {ibdev_name}/{port} already defined, modifying instead").format(ibdev_name=ibdev_name, port=port))
+            print(_("ibendport {ibdev_name}/{port} already defined, modifying instead").format(ibdev_name=ibdev_name, port=ibendport))
             self.__modify(ibendport, ibdev_name, serange, type)
         else:
             self.__add(ibendport, ibdev_name, serange, type)
diff --git a/python/semanage/test-ibendport-store.py b/python/semanage/test-ibendport-store.py
new file mode 100755
index 000000000000..541f308cecfe
--- /dev/null
+++ b/python/semanage/test-ibendport-store.py
@@ -0,0 +1,167 @@
+#!/usr/bin/python3
+#
+# Exercise seobject.ibendportRecords.add() on end ports that are already
+# defined, against a private, throw-away policy store. "semanage ibendport -a"
+# and "semanage import" are expected to modify such a record instead of
+# failing. This needs neither root nor an SELinux enabled system, only the
+# semanage bindings and seobject importable.
+
+import contextlib
+import io
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+
+# Leave no __pycache__ behind in the source tree
+sys.dont_write_bytecode = True
+
+import semanage
+
+# seobject imports sepolicy (which requires setools) at module level. Provide
+# placeholders when setools is not available, e.g. in CI; the only sepolicy
+# function the ibendport record operations use is replaced in setUpClass().
+try:
+    import sepolicy  # noqa: F401
+except ImportError:
+    sys.modules["sepolicy"] = types.ModuleType("sepolicy")
+
+try:
+    import setools  # noqa: F401
+except ImportError:
+    setools = types.ModuleType("setools")
+    setools.policyrep = types.ModuleType("setools.policyrep")
+    setools.policyrep.SELinuxPolicy = type("SELinuxPolicy", (), {})
+    setools.typequery = types.ModuleType("setools.typequery")
+    setools.typequery.TypeQuery = type("TypeQuery", (), {})
+    sys.modules["setools"] = setools
+    sys.modules["setools.policyrep"] = setools.policyrep
+    sys.modules["setools.typequery"] = setools.typequery
+
+import seobject
+
+# The policy itself labels end port 1 of mlx5_0.
+BASE_CIL = b"""
+(typeattribute cil_gen_require)
+(roleattribute cil_gen_require)
+(handleunknown allow)
+(mls true)
+(sid security)
+(sidorder (security))
+(sensitivity s0)
+(sensitivityorder (s0))
+(user system_u)
+(userrole system_u object_r)
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s0)))
+(role object_r)
+(roletype object_r test_t)
+(roletype object_r test_ibendport_t)
+(roletype object_r other_ibendport_t)
+(type test_t)
+(type test_ibendport_t)
+(type other_ibendport_t)
+(sidcontext security (system_u object_r test_t ((s0) (s0))))
+(class test_class (test_perm))
+(classorder (test_class))
+(allow test_t self (test_class (test_perm)))
+(ibendportcon mlx5_0 1 (system_u object_r test_ibendport_t ((s0) (s0))))
+"""
+
+STORE = "store"
+
+
+class IbendportStoreTests(unittest.TestCase):
+
+    # libsemanage derives the paths of the store from its root only once per
+    # process, so all the tests share one store and one connection.
+    @classmethod
+    def setUpClass(cls):
+        cls.root = tempfile.mkdtemp(prefix="semanage-ibendport-test-")
+        os.makedirs(os.path.join(cls.root, "etc", "selinux"))
+        with open(os.path.join(cls.root, "etc", "selinux", "semanage.conf"), "w") as f:
+            f.write("disable-genhomedircon = true\n")
+            f.write("[sefcontext_compile]\n")
+            f.write("path = /bin/true\n")
+            f.write("args = $@\n")
+            f.write("[end]\n")
+        base = os.path.join(cls.root, STORE, "active", "modules", "100", "base")
+        os.makedirs(base)
+        with open(os.path.join(base, "cil"), "wb") as f:
+            f.write(BASE_CIL)
+        with open(os.path.join(base, "lang_ext"), "w") as f:
+            f.write("cil")
+
+        semanage.semanage_set_root(cls.root)
+        cls.sh = semanage.semanage_handle_create()
+        semanage.semanage_set_create_store(cls.sh, 1)
+        semanage.semanage_set_reload(cls.sh, 0)
+        # Do not spawn setfiles to validate file contexts: the test policy
+        # defines none, and the host setfiles may not match the libsepol
+        # this test was built against (or may not exist at all).
+        semanage.semanage_set_check_contexts(cls.sh, 0)
+        semanage.semanage_set_store_root(cls.sh, "")
+        semanage.semanage_select_store(cls.sh, STORE, semanage.SEMANAGE_CON_DIRECT)
+        if semanage.semanage_connect(cls.sh) < 0:
+            raise RuntimeError("Could not connect to the test store")
+
+        # Build the policy of the store, so that the end port it defines is
+        # visible to the record operations.
+        semanage.semanage_set_rebuild(cls.sh, 1)
+        if semanage.semanage_begin_transaction(cls.sh) < 0 or semanage.semanage_commit(cls.sh) < 0:
+            raise RuntimeError("Could not build the policy of the test store")
+
+        # The test policy has no type aliases to resolve.
+        cls.real_type_name = getattr(seobject.sepolicy, "get_real_type_name", None)
+        seobject.sepolicy.get_real_type_name = lambda name: name
+
+    @classmethod
+    def tearDownClass(cls):
+        if cls.real_type_name is None:
+            del seobject.sepolicy.get_real_type_name
+        else:
+            seobject.sepolicy.get_real_type_name = cls.real_type_name
+        semanage.semanage_disconnect(cls.sh)
+        semanage.semanage_handle_destroy(cls.sh)
+        semanage.semanage_set_root("/")
+        shutil.rmtree(cls.root)
+
+    def setUp(self):
+        # Bypass semanageRecords.__init__(), which consults the policy
+        # configuration of the running system, and do by hand what it and
+        # ibendportRecords.__init__() would have done.
+        self.records = object.__new__(seobject.ibendportRecords)
+        self.records.sh = self.sh
+        self.records.noreload = True
+        self.records.mylog = seobject.nulllogger()
+        self.records.valid_types = set(["test_ibendport_t", "other_ibendport_t"])
+        seobject.is_mls_enabled = semanage.semanage_mls_enabled(self.sh)
+
+    def add(self, ibendport, ibdev_name, setype):
+        out = io.StringIO()
+        with contextlib.redirect_stdout(out):
+            self.records.add(ibendport, ibdev_name, "", setype)
+        return out.getvalue()
+
+    def test_add_defined_in_policy(self):
+        self.assertEqual(self.records.get_all()[(1, "mlx5_0")], ("test_ibendport_t", "s0"))
+        self.assertNotIn((1, "mlx5_0"), self.records.get_all(True))
+
+        out = self.add("1", "mlx5_0", "other_ibendport_t")
+        self.assertIn("mlx5_0/1", out)
+        self.assertEqual(self.records.get_all(True)[(1, "mlx5_0")], ("other_ibendport_t", "s0"))
+
+    def test_add_defined_locally(self):
+        out = self.add("2", "mlx5_0", "test_ibendport_t")
+        self.assertEqual(out, "")
+        self.assertEqual(self.records.get_all(True)[(2, "mlx5_0")], ("test_ibendport_t", "s0"))
+
+        out = self.add("2", "mlx5_0", "other_ibendport_t")
+        self.assertIn("mlx5_0/2", out)
+        self.assertEqual(self.records.get_all(True)[(2, "mlx5_0")], ("other_ibendport_t", "s0"))
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

