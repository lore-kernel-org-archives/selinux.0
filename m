Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492181;
	b=dIh6TfnCXfETqnNPxx9163lxqKZdxiV4kUY1cnJDWmZQggqRHeSBJhIIE1TomcS7SIEC
	 iDAzw/q23o56u3zfb8/YjntImsQTUja4ONEGYAEZdgbnR2Dh3pEpE1uIC2aOpDrI30qA0
	 S6JJ1906tXxTurYARuoU7MhfUWtRUgGYTPYkjxxalT6Of6gA7r9RlWgLp0bhZb5EB3dJ7
	 hPB2ZgZONERbyiNeu3gMSBiiZIXdSSXyuhQXPvNBmJQxjVXy6MzB19uRmfwA/phWswK4n
	 eE7VJNBMjLLyafFv6LrBS1HDM2cqwCVZYt6MN69wtywHeC7IfZe/TJaMoSeorYXwiuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LetFpX+Ew7cMfLy6X7kFDZ/9jZneTcAw0Ar+gt8lH6w=;
	b=e/bjR3V9t6wWFJcsI93q1SSAwmsE90QukPSnupnA4oKOS+ItNqNq820ff+/0kaFGLBCE
	 RSKcSgwGogUc5FmWQYGqzs3fokCDD9cB0Y0OKZVrfyen11nh8dcHuSCuYRJVXp+Go62dE
	 LrPmwMyfGN1pADNOTTp22Jpkf0sSkW20USpOGLrbUf0gAbeex8izKljhRKXSv8CvAZ0+D
	 yPRLd+zn/2RJrXjE6fVy3h9xneO2nNCfyO7q1fqH0BMqhnh2A5G/qkb0I0ziwJCPZ9lIA
	 OxNWf5GMk4HlZqBMHBsKskJDlytVNR/PBjHMv8EZVueL2OQwFYKI2yR4ttQ7xVnwi+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzy0iieQ;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9313A606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9313A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzy0iieQ
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952e98a9400so662929085a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492179; x=1799096979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LetFpX+Ew7cMfLy6X7kFDZ/9jZneTcAw0Ar+gt8lH6w=;
        b=nzy0iieQFuXxdAFN6a+WwzU8Uhk6bOd1y6FixZIdwXROwTkZtw/wqzOqVm4flpQgF/
         Bu3BqBSCSjpiapbn9ARIuA7TR1bwmQah/yQweILo4GI8cVN2opr6YgN34JFf7703NtRM
         D8TIUC4CSBQJayd+5YSZevwR7ZX/L//jvz0NHfKpwrhdUJ216Hapv2Nqv5LY8DcodBss
         alNNWDzCgVtgxjjk9jdordBdBZQRfgM0CCzLxQbKA5XnRqBwSPNfz7RZWBVV83IMeUHy
         x4BQG37/Ey0ggi0voUruYJL8NfhAhX7sNbgNFZd3Xe+kpT2xYvN3w/ZlJL0NYsV8SiJR
         JOQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492179; x=1799096979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LetFpX+Ew7cMfLy6X7kFDZ/9jZneTcAw0Ar+gt8lH6w=;
        b=Voy2yM1XBYgadNF5kEMF0scmaTqtRz9URh1zmroEDXv1DJ96w5c3EQlKg20HevTAjB
         dn3cJFyFKoe6EQ2L+cQMUX8DX8VOHHADW7IlxCuAoye9cNWqvTwoHy+EycKE/yXz2mQf
         OD0aKIhlnJuSnG11TH0IclQquooqJADnsEX1yxmHCj2Zy3DKFLy9vFe3IQ/vtUMRGr6v
         pEDfG8tuYyDaazmruZhipB138IWAlVm/WS908KYi96RhYd/sr4kwSGDuzJF9Pus0rUsO
         jLMu4vfLszTAQu5iAOwMeriVZBtOTYqBnRbaH4Rs2+whCKxexpPRIzxWF+jO5zIaIHE4
         /dag==
X-Gm-Message-State: AB4q+uEnx1+3QGXzcTNz6sQ/XD3eIUdboThojihGCKUpKlsKBH01uKLg
	+IqnB1j/A39mFqmvZsp97mex4BMg5ZS7YAihud+/ljyW/4T8GhPPZtsdAOO59K2I
X-Gm-Gg: AZFdTZfIq3mw4nKVvrSW28EJY7IDOB2WTNSMiLwYAkLnn02/XYP26U/WpKvQkkjMds6
	jSc0xuON8HZIRj21F7LJWcN9baORHOdQYU8Hq1s3Ifxzhqr2IhpFMxYSdNkIOk15/UTkZAtP6Pg
	Mi8CoZVqswCbOs7VOGJqCGepKcbMHKOzA8ZcH2wEd76s9DKzwLBuK+cKh5hj+UiWNJUYHt71A6U
	mEqd/6xqjnj2N/liKyNDzEK0S2Ho0yN335CzMHxMWKL0u79cntjmCFQfWNvfLuJTmFXnZXn2kgG
	H7Vafbg8MJM1Q/i/clWVx4jg8j0waoMh6IOoWJge7rVRa0fIPjjdfQZwdYwQFEaHeE+Er2Rwh3z
	7SpypEF/+Y/6q8RyLLg7+VZShc+Esier6cHBm++0VdfKO3JTKWTpbcspw8H8q5tHbrjoFzSG16r
	gHIfuqXTSuuVhkC1wyRrl0aTNvKn9fl36+14Uf0rL9SSYW8JKn1nFO1pWLpeskns7DYeWxVJYPS
	TOXTTpnK769o41CPX8l0oCvC5usvZbKkIwTQ5qRRNkbbe+Q8Wj4vWjxQTkW34cQKukfhQVJwlMr
	EeK/fdxfZv+HjESzErtNEDLrKUaDo/tpyrkIPXtO2nc6w0Y0LT6kDgC8eSzZa0EZKa5T2/EV6NA
	44XDvCwoHz/Vvl0vzVYftp38Hnc/yLHKOXA6jeENGMRvL+smP2SM6vF/w43+N8lOY25PYis3How
	lpR51R64UiRaehEh6b5I4dFzoOKQFgna8Y4GWwrQ9XQJVElhiAe1TQmkyJ+xc1lhI8791v
X-Received: by 2002:a05:620a:46a4:b0:949:7fb4:2712 with SMTP id af79cd13be357-9562c5d0eb7mr3653328285a.66.1798492179519;
        Mon, 28 Dec 2026 13:09:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 253/423] semanage: user -m: keep the level and the prefix that are not given
Date: Mon, 28 Dec 2026 16:03:24 -0500
Message-ID: <20261228210648.3758819-253-stephen.smalley.work@gmail.com>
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

semanage user -m sets the default level of the SELinux user to s0 and
its labeling prefix to "user" whenever -L and -P are not given:

    # semanage user -m -r s0-s1:c0 staff_u

changes the range, and with it a level of s1 and a prefix of "staff".
semanage user -a for a user that exists does the same.

seluserRecords leaves alone what it is given as an empty string, as
for -r and -R.  The options have the values for a new user as their
defaults: -P has always had "user", and -L has s0 since commit
c1f763e2933c ("Convert semanage command to use argparse").

Make both defaults empty and let __add() fill in "user" for a new
user, as it fills in s0.  As a prefix that is not given no longer
replaces the one of the policy, write -P for every user in the output
of semanage export and of user -E, so that a local prefix of "user" is
restored by an import.  Write it after the roles: dbus/selinux_client.py
takes the level, the range and the roles of such a line by their
position, which a -P at the start of the line moves.  semanage user -m
with nothing to change now fails with "Requires prefix, roles, level
or range".

Reference: ANT-2026-APOR9WQN
Fixes: c1f763e2933c ("Convert semanage command to use argparse")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile                 |   1 +
 python/semanage/semanage                 |   4 +-
 python/semanage/seobject.py              |   9 +-
 python/semanage/test-import-deletions.py |   2 +-
 python/semanage/test-user-modify.py      | 221 +++++++++++++++++++++++
 5 files changed, 231 insertions(+), 6 deletions(-)
 create mode 100755 python/semanage/test-user-modify.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index 5dbbf46b5d01..6524d43b857c 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -39,6 +39,7 @@ test:
 	@$(PYTHON) test-boolean-delete.py
 	@$(PYTHON) test-boolean-store.py
 	@$(PYTHON) test-modify-without-type.py
+	@$(PYTHON) test-user-modify.py
 	@$(PYTHON) test-import-deletions.py
 	@$(PYTHON) test-fcontext-no-audit.py
 	@$(PYTHON) test-port-zero.py
diff --git a/python/semanage/semanage b/python/semanage/semanage
index 596c90a0fdac..8062da03b77f 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -236,7 +236,7 @@ def parser_add_type(parser, name):
 
 
 def parser_add_level(parser, name):
-    parser.add_argument('-L', '--level', default='s0', help=_('Default SELinux Level for SELinux user, s0 Default. (MLS/MCS Systems only)'))
+    parser.add_argument('-L', '--level', default='', help=_('Default SELinux Level for SELinux user, s0 Default. (MLS/MCS Systems only)'))
 
 
 def parser_add_range(parser, name):
@@ -418,7 +418,7 @@ def setupUserParser(subparsers):
     userParser.add_argument('-R', '--roles', default=[],
                             action=CheckRole,
                             help=_("SELinux Roles. You must enclose multiple roles within quotes, separate by spaces. Or specify -R multiple times."))
-    userParser.add_argument('-P', '--prefix', default="user",
+    userParser.add_argument('-P', '--prefix', default="",
                             help=_("Labeling prefix for the SELinux user, used by genhomedircon when generating home directory labels. Defaults to 'user'."))
     userParser.add_argument('selinux_name', nargs='?', default=None, help=_('selinux_name'))
     userParser.set_defaults(func=handleUser)
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index fa83ce4d57ed..1846488701fe 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -818,6 +818,9 @@ class seluserRecords(semanageRecords):
             else:
                 selevel = untranslate(selevel)
 
+        if prefix == "":
+            prefix = "user"
+
         if len(roles) < 1:
             raise ValueError(_("You must add at least one role for %s") % name)
 
@@ -1050,11 +1053,11 @@ class seluserRecords(semanageRecords):
         ddict = self.get_all(True)
         for k in sorted(ddict.keys()):
             prefix, level, srange, roles = ddict[k]
-            popt = "-P %s " % prefix if prefix and prefix != "user" else ""
+            popt = "-P %s " % prefix if prefix else ""
             if level or srange:
-                l.append("-a %s-L %s -r %s -R '%s' %s" % (popt, level, srange, roles, k))
+                l.append("-a -L %s -r %s -R '%s' %s%s" % (level, srange, roles, popt, k))
             else:
-                l.append("-a %s-R '%s' %s" % (popt, roles, k))
+                l.append("-a -R '%s' %s%s" % (roles, popt, k))
         return l
 
     def list(self, heading=1, locallist=0):
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 4d690a15103a..721abeff5f01 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -407,7 +407,7 @@ class ImportDeletionsTests(unittest.TestCase):
             "fcontext -m -f a -t test_t -r 's0:c0' '/opt(/.*)?'\n"
             "fcontext -m -f a -t test_data_t '/opt(/.*)?'\n", lambda: None)
         self.assertEqual(self.customized(), {
-            "user": ["-a -L s0 -r s0 -R 'staff_r' test_u"],
+            "user": ["-a -L s0 -r s0 -R 'staff_r' -P user test_u"],
             "login": ["-a -s test_u -r 's0' alice"],
             "port": ["-a -t test_data_t -r 's0:c0' -p tcp 8089"],
             "ibpkey": ["-a -t test_data_t -r 's0:c0' -x fe80:: 16"],
diff --git a/python/semanage/test-user-modify.py b/python/semanage/test-user-modify.py
new file mode 100755
index 000000000000..da3c06564108
--- /dev/null
+++ b/python/semanage/test-user-modify.py
@@ -0,0 +1,221 @@
+#!/usr/bin/python3
+#
+# Run "semanage user" against a private, throw-away policy store and check
+# that modifying an SELinux user only changes the attributes named on the
+# command line. Like test-permissive-store.py, this needs neither root nor
+# an SELinux enabled system, only the semanage bindings.
+
+import importlib.machinery
+import importlib.util
+import os
+import shutil
+import sys
+import tempfile
+import types
+import unittest
+from unittest import mock
+
+import semanage
+
+# seobject imports sepolicy (which requires setools) at module level. The
+# only use made of it here is semanage -R asking for the list of roles,
+# which is mocked below. Provide an empty placeholder when setools is not
+# available, e.g. in CI.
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
+# Test the seobject.py and the semanage script of this source tree.
+SRCDIR = os.path.dirname(os.path.abspath(__file__))
+sys.path.insert(0, SRCDIR)
+
+import seobject
+
+
+def load_semanage_script():
+    # The semanage script has no .py suffix, so it cannot simply be imported.
+    loader = importlib.machinery.SourceFileLoader("semanage_script", os.path.join(SRCDIR, "semanage"))
+    spec = importlib.util.spec_from_loader(loader.name, loader)
+    module = importlib.util.module_from_spec(spec)
+    loader.exec_module(module)
+    return module
+
+
+# staff_u is defined by the policy with a labeling prefix, a default level
+# and a range which all differ from what semanage user -a defaults to.
+BASE_CIL = b"""
+(handleunknown allow)
+(mls true)
+(sid security)
+(sidorder (security))
+(sensitivity s0)
+(sensitivity s1)
+(sensitivityorder (s0 s1))
+(category c0)
+(category c1)
+(category c2)
+(categoryorder (c0 c1 c2))
+(sensitivitycategory s0 (range c0 c2))
+(sensitivitycategory s1 (range c0 c2))
+(class test_class (test_perm))
+(classorder (test_class))
+(role object_r)
+(role staff_r)
+(role sysadm_r)
+(type test_t)
+(roletype object_r test_t)
+(roletype staff_r test_t)
+(roletype sysadm_r test_t)
+(allow test_t self (test_class (test_perm)))
+(user system_u)
+(userrole system_u object_r)
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s1 (range c0 c2))))
+(sidcontext security (system_u object_r test_t ((s0) (s0))))
+(user staff_u)
+(userrole staff_u staff_r)
+(userprefix staff_u staff)
+(userlevel staff_u (s1))
+(userrange staff_u ((s0) (s1 (range c0 c2))))
+"""
+
+STORE = "store"
+
+
+class UserModifyTests(unittest.TestCase):
+
+    # libsemanage sets up the paths of the policy store once per process,
+    # hence one store for all tests; setUp() arranges for the local changes
+    # of a test to be dropped again.
+    @classmethod
+    def setUpClass(cls):
+        cls.root = tempfile.mkdtemp(prefix="semanage-user-test-")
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
+        semanage.semanage_connect(cls.sh)
+
+        # Build the policy, so that the users it defines can be queried.
+        semanage.semanage_begin_transaction(cls.sh)
+        semanage.semanage_set_rebuild(cls.sh, 1)
+        semanage.semanage_commit(cls.sh)
+
+        cls.semanage = load_semanage_script()
+
+    @classmethod
+    def tearDownClass(cls):
+        semanage.semanage_disconnect(cls.sh)
+        semanage.semanage_handle_destroy(cls.sh)
+        semanage.semanage_set_root("/")
+        shutil.rmtree(cls.root)
+
+    def setUp(self):
+        # Have semanage work on this handle instead of opening the policy
+        # store of the running system, and keep it from logging the changes.
+        # semanage user -R only accepts the roles sepolicy finds in the
+        # policy of the running system.
+        patches = (
+            (seobject.semanageRecords, "handle", self.sh),
+            (seobject, "is_mls_enabled", semanage.semanage_mls_enabled(self.sh)),
+            (seobject, "logger", seobject.nulllogger),
+            (sys.modules["sepolicy"], "get_all_roles", lambda: ["object_r", "staff_r", "sysadm_r"]),
+        )
+        for target, attribute, value in patches:
+            patcher = mock.patch.object(target, attribute, value, create=True)
+            patcher.start()
+            self.addCleanup(patcher.stop)
+        self.assertEqual(seobject.is_mls_enabled, 1)
+        self.addCleanup(seobject.seluserRecords().deleteall)
+
+    def run_semanage(self, *argv):
+        # What semanage does with each line of "semanage import"
+        args = self.semanage.createCommandParser().parse_args(argv)
+        args.func(args)
+
+    def get_user(self, name):
+        # (labeling prefix, MLS level, MLS range, roles)
+        return seobject.seluserRecords().get_all()[name]
+
+    def test_modify_range_only(self):
+        self.assertEqual(self.get_user("staff_u"), ("staff", "s1", "s0-s1:c0.c2", "staff_r"))
+
+        self.run_semanage("user", "-m", "-r", "s0-s1:c0", "staff_u")
+        self.assertEqual(self.get_user("staff_u"), ("staff", "s1", "s0-s1:c0", "staff_r"))
+
+    def test_modify_roles_only(self):
+        self.run_semanage("user", "-m", "-R", "staff_r sysadm_r", "staff_u")
+        prefix, level, mlsrange, roles = self.get_user("staff_u")
+        self.assertEqual((prefix, level, mlsrange), ("staff", "s1", "s0-s1:c0.c2"))
+        self.assertEqual(sorted(roles.split()), ["staff_r", "sysadm_r"])
+
+    def test_modify_level_and_prefix(self):
+        self.run_semanage("user", "-m", "-L", "s0", "staff_u")
+        self.assertEqual(self.get_user("staff_u"), ("staff", "s0", "s0-s1:c0.c2", "staff_r"))
+
+        self.run_semanage("user", "-m", "-P", "user", "staff_u")
+        self.assertEqual(self.get_user("staff_u"), ("user", "s0", "s0-s1:c0.c2", "staff_r"))
+
+    def test_modify_nothing(self):
+        with self.assertRaises(ValueError):
+            self.run_semanage("user", "-m", "staff_u")
+        self.assertEqual(self.get_user("staff_u"), ("staff", "s1", "s0-s1:c0.c2", "staff_r"))
+
+    def test_add_defaults(self):
+        self.run_semanage("user", "-a", "-R", "staff_r", "test_u")
+        self.assertEqual(self.get_user("test_u"), ("user", "s0", "s0", "staff_r"))
+
+    def test_add_existing_user(self):
+        # semanage user -a modifies a user which is already defined.
+        self.run_semanage("user", "-a", "-R", "staff_r", "-r", "s0-s1:c0", "staff_u")
+        self.assertEqual(self.get_user("staff_u"), ("staff", "s1", "s0-s1:c0", "staff_r"))
+
+    def test_export_import_default_prefix(self):
+        # A local prefix has to be exported even when it is "user", as it
+        # is not the one the policy gives to staff_u.
+        self.run_semanage("user", "-m", "-P", "user", "staff_u")
+        customized = seobject.seluserRecords().customized()
+        self.assertEqual(customized, ["-a -L s1 -r s0-s1:c0.c2 -R 'staff_r' -P user staff_u"])
+
+        self.run_semanage("user", "-D")
+        self.assertEqual(self.get_user("staff_u"), ("staff", "s1", "s0-s1:c0.c2", "staff_r"))
+
+        self.run_semanage("user", *self.semanage.mkargv(customized[0]))
+        self.assertEqual(self.get_user("staff_u"), ("user", "s1", "s0-s1:c0.c2", "staff_r"))
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

