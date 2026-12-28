Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492140;
	b=ZmPpEdFjfAuD3If8wclmk57K5fsMibVfiegNZf+S3kHbGJyjKQXer94C/3F1DDkLkA3y
	 itOM/MBa43IpVhkx68oUCEhQC76pNfMHA03nfWLzLGQgbbb9EcY8iM+8e4r4j8gcgj9TY
	 kVItslBlS3p6jaM0ofDWmxweGswB/4e3ra8t+RAfR6E0IdCAa4joHw/Y/Z6w43AOUd0YK
	 CCqhFv6/gd1kOHc89PJ6UDgwg/YRADOBug9ppP89CtPJ5pFHSJVPmYX2dEHqT53M052bT
	 KlLKb56MKwG6NPkq7I9cygY08pzPWIiKFcKD2E2HuD9swAx3lbLk2SrGtZOVy7LY7Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qshLNlOp2/PQGET/DU5N0uCMEDdwuro3/nzvYXj7isA=;
	b=eGlq+3ZTKeKSohSzvZIqU1ktTMIjM9E2IJXLO6b9ypj2RNEvF3XFZftUHv0MdtnJ6ysR
	 uoXaxqfD71i8+T2xXsefcMZeHKI4vEJSVY+XzobWPt76mLsSbp0tejEh9ZxbC5hIAQVtW
	 A1gBXJtrLEAuUKADYrI787TvFninlRMAACTJbx9SAlpUKVvg3IwcePCnwG9VRKxlGaZ/9
	 HhBRVXz9MG7/VL8QWZWpzFdgCKvxt8sYj6Alrd0N7c1zBgR7MPg3P2LW9cDEX/B+gsELr
	 5g6oGKCxTq0Kn9aTTQfY0J/Xu5Da03EUwbmZZmCex1TB8x1quQ1ZXtHACupFdRZuuBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUH1iUig;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B70606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B70606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUH1iUig
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-952c36154ceso565378385a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492139; x=1799096939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qshLNlOp2/PQGET/DU5N0uCMEDdwuro3/nzvYXj7isA=;
        b=wUH1iUignlC2L8Am2xnPXPLSgToa1cv8hf/ql9BWYYkdDCfvUQd+q1qvZoHEG1GdZ3
         JxtpK+AkMW1VaBf7T9aKBDteu+j7zAqFsDNtS52FqXsoxFrlNKOrRCOIh5Ju2uOt+ZxY
         vt5vmmf0kQ6HGbUk6Q6Anwi47bL1BCjYgHvL/6W8fFaMO4LnwLKZQr661Pq3WUP4s90L
         OiVpI8MRsya9P5qQSzF21DxeSWpXqHV4rnRxfZSU/tvXW7xaDl4TOIOMFLJ58gdzacKG
         MWoBmQw0CDtWL3/d23Qsuvg7DxAot1PeG2qXYgBfLpLVI4JDJJNq5bi6CV2QefQh1QeJ
         LcwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492139; x=1799096939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qshLNlOp2/PQGET/DU5N0uCMEDdwuro3/nzvYXj7isA=;
        b=a0JNgDXmgZmgVCWrBfKdsrFCnmCNzQJmQQeRXsIM/Oer661CFWteNR+xwzpPE7pAVl
         KQ29GgOytEg1rjJBJ6+uwL+yMsAaA+0SFNYugOHXl8ZCY2j1IJpVNp0cAkQGJMBMrvfY
         zH6RIRfvz+rLiZWlW1yQKk0h3GitU6B4nfJ/SNyc+hWOyiPdji108jADVQUSCFAQeNa8
         d7n3IRy14Wwju7+xjnRqtEh5CkebVOZaUXq4cIYo0dGLXqLFnOuSg1MvUDnb6J6EYmRp
         HSb2G90YrMkKRJLCRHA7THHmOZd6SVs7lurBTKTY86+l+DOKEbln+/KfNemNR9Bo6Iqt
         UOIg==
X-Gm-Message-State: AB4q+uHJnXfFzB4z4NfFwyXgu29/LrdqQD1uu1YMAojsyZer/QBU/NqM
	14w7DCBwvH9quiC9MOZPbAvxC5h6kANqB5GRPxsqO+0gPOJpGkTy+fxALg1itZgA
X-Gm-Gg: AZFdTZe3mZdWLbv61dkoHO28FTTPZjjunR39cQbkUDm+7ritAnNFOFaTBel0Ugv4rVW
	ZSrJpb5V+/kZP5934cDhySnC3uX/tuGMw9uTru6n8bU2YAHD9UvtYrZPfNnn3HoGyZH4y9op8v3
	tFap4Ev6YPQUDYA08XDzHMygyZ39SSYw0I+vSa5g+4OBnPUTt3XpOxsPAdBbImbsELHpcTJI+VD
	cp0qnuKYUhSmxBBBY2HLnh5+azxAqsFIui8joUUVquXILnLu3v/gzg0kXH4ko0LFU3Rrx1oCBf4
	ieliCf4B/3E3eX91cKkHdOhoAARnAWJAyqQ/y+h1kPb1vp/71Ot8GI64mfre4agAlkUnOFS073w
	rUN6a6XkVFXSVbFlHYTCtLO0LfC3+kkgURxdnwPcvTVwnfvMkX+ZJkcd+yOY76xvdWG+jy/ElX9
	mYAFn0xWl5BIJPTba85U6WQFcnM1aujpMQ3IiazOhuNzDk+TSeowiTfortJJX/IssKY1qmLXAk/
	Ej5QglVtlm4lSQRMGzTAb2finf2OzAe9gOTN0ueRKCNcCPhvCjYQj1FPQA7JOOmz3cLXuj3a1c5
	VNQVppxLrQCnDh6vcsDLTWcOqSnTysNlrAZ5qu4PoQScHwLCNzc2dd4T4rKMXE6vpJTA9gFMK0t
	qD4NLVTM2++Qysk73xRAj7ki6ynXcFrmvVZjooI9wEpx916igEVvKF1Da7Q3OFGdZb7L4NWNwJo
	Y0EUpuZ9ibl+a4pcIZJgEhM1uHNQ915uLqpL6FuktV6Tz4Wiae2j69MPtbtuFgvXmUIQ8Ee7lyj
	QZ4pa0fQfTluIKlTA==
X-Received: by 2002:a05:620a:7009:b0:94c:abda:7256 with SMTP id af79cd13be357-9562c001ee8mr3854327385a.50.1798492138700;
        Mon, 28 Dec 2026 13:08:58 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:58 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 182/423] semanage: fcontext: do not need the audit bindings to log a change
Date: Mon, 28 Dec 2026 16:02:13 -0500
Message-ID: <20261228210648.3758819-182-stephen.smalley.work@gmail.com>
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

Where Python cannot import the audit bindings, "semanage fcontext"
cannot add, modify or delete a rule or an equivalence:

    NameError: name 'audit' is not defined

and the store is left as it was.  Ports, logins and the other records
work there, with their changes logged to syslog.

seobject.py takes the syslog logger when "import audit" fails, but the
eight log_change() calls of fcontextRecords build their text with
audit.audit_encode_nv_string().

Define encode_nv_string() next to each logger: the one of the audit
logger calls the bindings, the one of the syslog logger writes
name="value".

Reference: ANT-2026-SW8I8RS6
Fixes: 4c5b8a956829 ("semanage: add auditing of changes in records")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile                  |   1 +
 python/semanage/seobject.py               |  22 ++-
 python/semanage/test-fcontext-no-audit.py | 212 ++++++++++++++++++++++
 3 files changed, 227 insertions(+), 8 deletions(-)
 create mode 100755 python/semanage/test-fcontext-no-audit.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index fdb2eaba0bbe..da078694b8e9 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -38,6 +38,7 @@ test:
 	@$(PYTHON) test-boolean-import.py
 	@$(PYTHON) test-boolean-store.py
 	@$(PYTHON) test-import-deletions.py
+	@$(PYTHON) test-fcontext-no-audit.py
 	@$(PYTHON) test-port-zero.py
 	@$(PYTHON) test-semanage.py -a
 clean:
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index 269f611cd905..6e25886cc8fb 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -144,7 +144,13 @@ try:
 
             self.log_list = []
             self.log_change_list = []
+
+    def encode_nv_string(name, value):
+        return audit.audit_encode_nv_string(name, value, 0)
 except (OSError, ImportError):
+    def encode_nv_string(name, value):
+        return '%s="%s"' % (name, value)
+
     class logger:
 
         def __init__(self):
@@ -2468,7 +2474,7 @@ class fcontextRecords(semanageRecords):
             print(_("Equivalence class for %s already exists, modifying instead") % target)
             self.equiv[target] = substitute
             self.equal_ind = True
-            self.mylog.log_change("resrc=fcontext op=modify-equal %s %s" % (audit.audit_encode_nv_string("sglob", target, 0), audit.audit_encode_nv_string("tglob", substitute, 0)))
+            self.mylog.log_change("resrc=fcontext op=modify-equal %s %s" % (encode_nv_string("sglob", target), encode_nv_string("tglob", substitute)))
             self.commit()
             return
 
@@ -2479,7 +2485,7 @@ class fcontextRecords(semanageRecords):
                 if i.startswith(target + "/"):
                     raise ValueError(_("File spec %s conflicts with equivalency rule '%s %s'") % (target, i, fdict[i]))
 
-        self.mylog.log_change("resrc=fcontext op=add-equal %s %s" % (audit.audit_encode_nv_string("sglob", target, 0), audit.audit_encode_nv_string("tglob", substitute, 0)))
+        self.mylog.log_change("resrc=fcontext op=add-equal %s %s" % (encode_nv_string("sglob", target), encode_nv_string("tglob", substitute)))
 
         self.equiv[target] = substitute
         self.equal_ind = True
@@ -2492,7 +2498,7 @@ class fcontextRecords(semanageRecords):
         self.equiv[target] = substitute
         self.equal_ind = True
 
-        self.mylog.log_change("resrc=fcontext op=modify-equal %s %s" % (audit.audit_encode_nv_string("sglob", target, 0), audit.audit_encode_nv_string("tglob", substitute, 0)))
+        self.mylog.log_change("resrc=fcontext op=modify-equal %s %s" % (encode_nv_string("sglob", target), encode_nv_string("tglob", substitute)))
 
         self.commit()
 
@@ -2581,7 +2587,7 @@ class fcontextRecords(semanageRecords):
         if not seuser:
             seuser = "system_u"
 
-        self.mylog.log_change("resrc=fcontext op=add %s ftype=%s tcontext=%s:%s:%s:%s" % (audit.audit_encode_nv_string("tglob", target, 0), ftype_to_audit[ftype], seuser, "object_r", type, serange))
+        self.mylog.log_change("resrc=fcontext op=add %s ftype=%s tcontext=%s:%s:%s:%s" % (encode_nv_string("tglob", target), ftype_to_audit[ftype], seuser, "object_r", type, serange))
 
     def add(self, target, type, ftype="", serange="", seuser="system_u"):
         self.begin()
@@ -2680,7 +2686,7 @@ class fcontextRecords(semanageRecords):
         if not seuser:
             seuser = "system_u"
 
-        self.mylog.log_change("resrc=fcontext op=modify %s ftype=%s tcontext=%s:%s:%s:%s" % (audit.audit_encode_nv_string("tglob", target, 0), ftype_to_audit[ftype], seuser, "object_r", setype, serange))
+        self.mylog.log_change("resrc=fcontext op=modify %s ftype=%s tcontext=%s:%s:%s:%s" % (encode_nv_string("tglob", target), ftype_to_audit[ftype], seuser, "object_r", setype, serange))
 
     def modify(self, target, setype, ftype, serange, seuser):
         self.begin()
@@ -2707,7 +2713,7 @@ class fcontextRecords(semanageRecords):
                 raise ValueError(_("Could not delete the file context %s") % target)
             semanage_fcontext_key_free(k)
 
-            self.mylog.log_change("resrc=fcontext op=delete %s ftype=%s" % (audit.audit_encode_nv_string("tglob", target, 0), ftype_to_audit[file_type_str_to_option[ftype_str]]))
+            self.mylog.log_change("resrc=fcontext op=delete %s ftype=%s" % (encode_nv_string("tglob", target), ftype_to_audit[file_type_str_to_option[ftype_str]]))
 
         self.equiv = {}
         self.equal_ind = True
@@ -2718,7 +2724,7 @@ class fcontextRecords(semanageRecords):
             self.equiv.pop(target)
             self.equal_ind = True
 
-            self.mylog.log_change("resrc=fcontext op=delete-equal %s" % (audit.audit_encode_nv_string("tglob", target, 0)))
+            self.mylog.log_change("resrc=fcontext op=delete-equal %s" % (encode_nv_string("tglob", target)))
 
             return
 
@@ -2744,7 +2750,7 @@ class fcontextRecords(semanageRecords):
 
         semanage_fcontext_key_free(k)
 
-        self.mylog.log_change("resrc=fcontext op=delete %s ftype=%s" % (audit.audit_encode_nv_string("tglob", target, 0), ftype_to_audit[ftype]))
+        self.mylog.log_change("resrc=fcontext op=delete %s ftype=%s" % (encode_nv_string("tglob", target), ftype_to_audit[ftype]))
 
     def delete(self, target, ftype):
         self.begin()
diff --git a/python/semanage/test-fcontext-no-audit.py b/python/semanage/test-fcontext-no-audit.py
new file mode 100755
index 000000000000..1ed9d791d78e
--- /dev/null
+++ b/python/semanage/test-fcontext-no-audit.py
@@ -0,0 +1,212 @@
+#!/usr/bin/python3
+#
+# Exercise the modifying operations of seobject.fcontextRecords when the
+# Python audit bindings are not available, i.e. when seobject falls back to
+# its syslog logger. This runs against a private, throw-away policy store and
+# needs neither root nor an SELinux enabled system, only the selinux and
+# semanage bindings and seobject importable.
+
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+from unittest import mock
+
+import selinux
+import semanage
+
+# Make "import audit" raise ImportError in seobject, whether or not the
+# bindings are installed.
+sys.modules["audit"] = None
+
+# seobject imports sepolicy (which requires setools) at module level. Provide
+# an empty placeholder when setools is not available, e.g. in CI; the one
+# sepolicy function the file context operations call is replaced in setUp().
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
+(type test_t)
+(roletype object_r other_t)
+(type other_t)
+(sidcontext security (system_u object_r test_t ((s0) (s0))))
+(class test_class (test_perm))
+(classorder (test_class))
+(allow test_t self (test_class (test_perm)))
+"""
+
+STORE = "store"
+
+
+class FcontextNoAuditTests(unittest.TestCase):
+
+    # libsemanage computes the paths of the store once per process, so all
+    # tests share one root.
+    @classmethod
+    def setUpClass(cls):
+        cls.root = tempfile.mkdtemp(prefix="semanage-fcontext-test-")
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
+        # fcontextRecords.commit() writes the equivalence rules to
+        # file_contexts.subs below the policy root.
+        policy_root = os.path.join(cls.root, "etc", "selinux", STORE)
+        os.makedirs(os.path.join(policy_root, "contexts", "files"))
+        selinux.selinux_set_policy_root(policy_root)
+        cls.subs_file = selinux.selinux_file_context_subs_path()
+
+        semanage.semanage_set_root(cls.root)
+
+    @classmethod
+    def tearDownClass(cls):
+        semanage.semanage_set_root("/")
+        selinux.selinux_reset_config()
+        shutil.rmtree(cls.root)
+
+    def setUp(self):
+        self.sh = semanage.semanage_handle_create()
+        self.assertIsNotNone(self.sh)
+        semanage.semanage_set_create_store(self.sh, 1)
+        semanage.semanage_set_reload(self.sh, 0)
+        # Do not spawn setfiles to validate file contexts: the host setfiles
+        # may not match the libsepol this test was built against (or may not
+        # exist at all).
+        semanage.semanage_set_check_contexts(self.sh, 0)
+        semanage.semanage_set_store_root(self.sh, "")
+        semanage.semanage_select_store(self.sh, STORE, semanage.SEMANAGE_CON_DIRECT)
+        self.assertGreaterEqual(semanage.semanage_connect(self.sh), 0)
+
+        # Bypass fcontextRecords.__init__(), which consults the policy
+        # configuration and the policy of the running system.
+        self.records = object.__new__(seobject.fcontextRecords)
+        self.records.sh = self.sh
+        self.records.noreload = True
+        self.records.mylog = seobject.logger()
+        self.records.valid_types = ["test_t", "other_t"]
+        self.records.equiv = {}
+        self.records.equiv_dist = {}
+        self.records.equal_ind = False
+        seobject.is_mls_enabled = 1
+
+        patcher = mock.patch.object(seobject.sepolicy, "get_real_type_name",
+                                    lambda name: name, create=True)
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+        # Collect what the fallback logger sends to syslog.
+        self.messages = []
+        patcher = mock.patch.object(seobject.syslog, "syslog",
+                                    lambda priority, message: self.messages.append(message))
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+    def tearDown(self):
+        semanage.semanage_disconnect(self.sh)
+        semanage.semanage_handle_destroy(self.sh)
+
+    def local(self):
+        return self.records.get_all(locallist=1)
+
+    def test_fallback_logger(self):
+        # The audit logger keeps an audit_fd, the syslog one does not.
+        self.assertFalse(hasattr(seobject.logger, "audit_fd"))
+
+    def test_add_modify_delete(self):
+        spec = "/srv/www(/.*)?"
+        self.assertEqual(self.local(), {})
+
+        self.records.add(spec, "test_t", "", "s0", "system_u")
+        self.assertEqual(self.local(),
+                         {(spec, "all files"): ("system_u", "object_r", "test_t", "s0")})
+
+        self.records.modify(spec, "other_t", "", "", "")
+        self.assertEqual(self.local(),
+                         {(spec, "all files"): ("system_u", "object_r", "other_t", "s0")})
+
+        self.records.delete(spec, "")
+        self.assertEqual(self.local(), {})
+
+        for message in (
+                'Successful:  resrc=fcontext op=add tglob="%s" ftype=any tcontext=system_u:object_r:test_t:s0' % spec,
+                'Successful:  resrc=fcontext op=modify tglob="%s" ftype=any tcontext=system_u:object_r:other_t:' % spec,
+                'Successful:  resrc=fcontext op=delete tglob="%s" ftype=any' % spec):
+            self.assertIn(message, self.messages)
+
+    def test_deleteall(self):
+        self.records.add("/srv/www(/.*)?", "test_t", "", "s0", "system_u")
+        self.records.add("/srv/ftp", "other_t", "d", "s0", "system_u")
+        self.assertEqual(len(self.local()), 2)
+
+        self.records.deleteall()
+        self.assertEqual(self.local(), {})
+
+    def test_equal(self):
+        self.records.add_equal("/srv/web", "/var/www")
+        self.assertEqual(self.records.equiv, {"/srv/web": "/var/www"})
+        with open(self.subs_file) as f:
+            self.assertEqual(f.read(), "/srv/web /var/www\n")
+
+        # Adding an existing equivalence modifies it instead.
+        self.records.add_equal("/srv/web", "/var/lib/www")
+        self.records.modify_equal("/srv/web", "/usr/share/www")
+        with open(self.subs_file) as f:
+            self.assertEqual(f.read(), "/srv/web /usr/share/www\n")
+
+        self.records.delete("/srv/web", "")
+        self.assertEqual(self.records.equiv, {})
+        with open(self.subs_file) as f:
+            self.assertEqual(f.read(), "")
+
+        for message in (
+                'Successful:  resrc=fcontext op=add-equal sglob="/srv/web" tglob="/var/www"',
+                'Successful:  resrc=fcontext op=modify-equal sglob="/srv/web" tglob="/var/lib/www"',
+                'Successful:  resrc=fcontext op=modify-equal sglob="/srv/web" tglob="/usr/share/www"',
+                'Successful:  resrc=fcontext op=delete-equal tglob="/srv/web"'):
+            self.assertIn(message, self.messages)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

