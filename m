Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492185;
	b=hzZtNk9c7zQxogklYpKuJOIvHwRybEyKAdKr/LogR5NuWPmEVHkYWOcuQ2I0RGxByWYM
	 0iPezDniIb/msYTs1z6y10Vd3fHszQ7wwPzU9MaMqbONb20eVPC0etl86KC6X+tEFWmgT
	 3hJ9yiRrickUFeV2YVkaKi3xZR0g/ldk3eNCpm7R1seyxoI70MxVam4wKb77tO58U3JjY
	 pjFLC54TdFtIPcnmbbJAHuHWtLZkvPalt4HnR7UGvkseaq+3zRpqZ1RgrEk0bTZ6Wq74u
	 zhkxNIeezSo8hwbq3DFI4NK01zFuwmeu3hOog9rsmHnEpc5QEKfvt3gHLNL6vTuIkHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oKqFQLzFOBgcyGVITnlNc2oJbio7Z6+8r+f7OJN6MWU=;
	b=11FdgZWgo+SdLusj6UoeVy8SRffk+IZ0WU6TNDGQN2iyZztIWXupjDu4/yaIC+RJ72MN
	 koebr+OvmZDZkWJmfKS7yYRC2elDAfPgq6wx2V6+js7Ix/1ZSbheNjq2PF5aAmbP/kjpz
	 hrEEpQOXjqSeVubBl8qmUQaF8WEbnj8tqzW1pxuoqtzF6wqWjjt3/2r1TKLGdvrSB3Iyo
	 cb9T0CK65cc2s6wo5/qpxdwRUaPRraJvnVFQg1nvQCFLOG2wsTQ/AaEIoC0f7DvDF1kso
	 EEaI2NyrCRTihob1s7/fDjnzo47JXI3CMi+BLmiVSf94S9BW/ion3kcee0+QB5QUnQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oW4tKCii;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D68606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D68606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oW4tKCii
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93a40a9a01aso762089185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492184; x=1799096984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKqFQLzFOBgcyGVITnlNc2oJbio7Z6+8r+f7OJN6MWU=;
        b=oW4tKCiimSJ30/ZwhHOaXFGzPO3nhzbN50lpOkRgDqsxuCpazoyOKIZRK6oAVebqIL
         XvmJacr7jkWxkb1aSRspJ3EQY/9GmPYt7i7sZQlD1Skou42vGaHYf79QFXr6LX5KVgP/
         DiD4836uRI+WT6PzebD3wiP6M4DqgOJWwRuSvfCupDgv04toAyXA+2YRFIFjMO6MoZL9
         YqL3T/KggRi+47hGI0SWR8xUNRg0/hxHqx53XHlydLEg2upm1R5QP1pBZ4IMT8LH6SMf
         ORGEL2PympZ59kcV/x7jj/pdBL3hJ4QWoQ11UdMTPDpUrk1d0ltZwtASG5F3JdQcsuce
         i83w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492184; x=1799096984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oKqFQLzFOBgcyGVITnlNc2oJbio7Z6+8r+f7OJN6MWU=;
        b=ucKph66+lqeDPztX3JSseNcBrOSyN370ibxJU3Hr6RJLrspHOnMKrAQwg3SJWhkNWF
         Gi7CcqTXrpxf5rUAl67FssTLywf31Owwk3i9Q7uwq/wLEwqc8VB2I1B+vV5mZKbjNH+X
         lgMD+tsgcLZlK9X6W1EPW6+Zaqcedp2JeaH4x8tMPWBsu2PXlgY230JnA+fABn84T7Oj
         fDUWl0shWzpOGQTy//fy7loIEvO+SwRaMS5byadTBqTFZi/skM4WNwmcAmagISLXWVeq
         N25Ke7vK/JU2FYLACrk1wKAoflbibYS3jCpaFVK/fNDhS3ZIvFULtwUUdYcLXXkkghTv
         gt8g==
X-Gm-Message-State: AB4q+uFFiXIh1pQgVKPiaAnmWeBIRF+VrE7hthf6ajTMwzzIF1AxxmKz
	+NTuSOZNjMQU8hQEBB/Dev7TO0QEU/KIELZqiF2fIihjEIWuPyY+jNkj7iFyS34Y
X-Gm-Gg: AZFdTZeiKNJwpU0VYUUCcqeUncejTGGDl/scspZYXwmKSnreyVrlf34n9wH8lN1l3bm
	faNnadaO5AoPo+D57nuCfwi24JlFRtpgiJb0T0n8zj0woye0mSvYAE1bQ9iDacjZrl9xjEL2ni6
	ngPy6UD6R+uDuQUInCOUBl/LPaFwD0Wb7synaKyhX8rkHMoFpXAJFqlDU2aUUhjbLnK53K7b5P5
	uUMXwC3KVfB4YFm9lcAFUzb4zU7vwswKKpbg6x8Q0YDZTFHmYY7N2m2i9XpbZEg7rLGuTM3nLtp
	z86MCyIO1fDwB2RCHIMf7pk3Dki5g52UitfuvdmqnHLQGy93wSMrzZfxOos3HD/g1FbzzmwlhRu
	JcbEwvgCM4HhQb9Rgsir/auAm9JiXDAniFP/tqq9j4wRCKJzrE+1jW+53ufhDPh9zWYy7YTEt0i
	hOZV3ZzZHYPVb14TJafPcgnAw2/ZUaqdfMckb4D8pJCRZDVuktxY7rnjaWAsMDR9QYfGPKZQbjo
	1yx5dCOmY61dPWgOym23YPLek1Vm5MXPw3XR3n+5ujqB6KL7DeKVc8mwuuQKzAyb4OQ9uA2qsbn
	+ZmvNc2AI9vOQuL+s2shE0osZHrkObo3xD5KHu7+JOEZ67fbAgXY7zUpqZf6y6VKd/+4rHdovHH
	5odZiGKcWkxzl38etFdDDbJEuZMWjnd07L18XmTzWeA8nigUZYjFihvMsgDBlzXPsozQaVHG7Cx
	ZYP3tfpBiLNcKhqKtTCRN0rbz7oRBtqTnLJjWuXGXEWEb2xPqFoERMUUJwSkDvV0LanrAfOQ==
X-Received: by 2002:a05:620a:19a0:b0:949:6f45:8244 with SMTP id af79cd13be357-955a2ef3305mr3690653585a.40.1798492184006;
        Mon, 28 Dec 2026 13:09:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 261/423] sepolicy: read the policy again in reinit()
Date: Mon, 28 Dec 2026 16:03:32 -0500
Message-ID: <20261228210648.3758819-261-stephen.smalley.work@gmail.com>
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

reinit() empties the lists that sepolicy keeps of what it has read,
but not the policy that they are read from: that one is opened once
and kept.  The lists are filled again from the policy as it was then.
In sepolicy gui, the range of an SELinux user that was reduced and
applied is shown as it was before, and a later change of the same
user, of its role only, sends the range from before with it, which
undoes the reduction with no message.

Open the policy again in reinit(), from the file that it was read
from.  If that file is gone, forget the policy, so that the installed
one is opened at the next use.  Also empty the lists of rules, of
transitions and of the details of the types, which were left out.

Reference: ANT-2026-T5T62BH3
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile             |   1 +
 python/sepolicy/sepolicy/__init__.py |  24 ++++-
 python/sepolicy/tests/test_reinit.py | 137 +++++++++++++++++++++++++++
 3 files changed, 161 insertions(+), 1 deletion(-)
 create mode 100644 python/sepolicy/tests/test_reinit.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index 8c42a90e59de..89c87aaa8629 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -36,6 +36,7 @@ test:
 	@$(PYTHON) tests/test_gui_policy_type.py -v
 	@$(PYTHON) tests/test_gui_login_mappings.py -v
 	@$(PYTHON) tests/test_gui_apply.py -v
+	@$(PYTHON) tests/test_reinit.py -v
 
 install: python-build
 	$(PYTHON) -m pip install --no-build-isolation --force-reinstall --prefix=$(PREFIX) `test -n "$(DESTDIR)" && echo --root $(DESTDIR) --ignore-installed --no-deps` dist/*.whl
diff --git a/python/sepolicy/sepolicy/__init__.py b/python/sepolicy/sepolicy/__init__.py
index bb241121cef5..200ac0cdf06f 100644
--- a/python/sepolicy/sepolicy/__init__.py
+++ b/python/sepolicy/sepolicy/__init__.py
@@ -99,8 +99,9 @@ trans_file_type_str["-s"] = "s"
 trans_file_type_str["-l"] = "l"
 trans_file_type_str["-p"] = "p"
 
-# the setools policy handle
+# the setools policy handle and the file it was read from
 _pol = None
+_pol_file = None
 
 # cache the lookup results
 file_equiv_modified = None
@@ -178,11 +179,13 @@ def policy(policy_file):
     file_types = None
     port_types = None
     global _pol
+    global _pol_file
 
     try:
         _pol = SELinuxPolicy(policy_file)
     except:
         raise ValueError(_("Failed to read %s policy file") % policy_file)
+    _pol_file = policy_file
 
 def load_store_policy(store):
     policy_file = get_store_policy(store)
@@ -1249,9 +1252,14 @@ def get_os_version():
 
 
 def reinit():
+    global _pol
+    global all_allow_rules
     global all_attributes
+    global all_bool_rules
     global all_domains
+    global all_transitions
     global all_types
+    global all_types_info
     global booleans
     global booleans_dict
     global bools
@@ -1268,9 +1276,23 @@ def reinit():
     global login_mappings
     global selinux_user_list
     global user_types
+
+    # The policy may have been rebuilt since it was opened. Read it again,
+    # otherwise the caches emptied below are refilled from the old one.
+    if _pol:
+        try:
+            policy(_pol_file)
+        except ValueError:
+            # That file is gone: the next use opens the installed policy
+            _pol = None
+
+    all_allow_rules = None
     all_attributes = None
+    all_bool_rules = None
     all_domains = None
+    all_transitions = None
     all_types = None
+    all_types_info = None
     booleans = None
     booleans_dict = None
     bools = None
diff --git a/python/sepolicy/tests/test_reinit.py b/python/sepolicy/tests/test_reinit.py
new file mode 100644
index 000000000000..fbda68704338
--- /dev/null
+++ b/python/sepolicy/tests/test_reinit.py
@@ -0,0 +1,137 @@
+#!/usr/bin/python3
+#
+# Check that sepolicy.reinit() reads the policy again instead of refilling the
+# caches it empties from the policy that was opened earlier, which may have
+# been rebuilt in the meantime (e.g. by sepolicy gui applying a change).
+#
+# The setools classes used on the way are replaced by stand-ins, so this
+# needs neither setools, nor root, nor an SELinux enabled system.
+
+import os
+import sys
+import tempfile
+import types
+import unittest
+from unittest import mock
+
+# Test the sepolicy module of the source tree, without leaving files there
+sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
+sys.dont_write_bytecode = True
+
+# sepolicy imports setools at module level. Provide placeholders when setools
+# is not available, e.g. in CI; the tests replace the classes they go through.
+try:
+    import setools  # noqa: F401
+except ImportError:
+    sys.modules["setools"] = types.ModuleType("setools")
+    for module_name, class_name in (("boolquery", "BoolQuery"),
+                                    ("objclassquery", "ObjClassQuery"),
+                                    ("policyrep", "SELinuxPolicy"),
+                                    ("portconquery", "PortconQuery"),
+                                    ("rbacrulequery", "RBACRuleQuery"),
+                                    ("rolequery", "RoleQuery"),
+                                    ("terulequery", "TERuleQuery"),
+                                    ("typeattrquery", "TypeAttributeQuery"),
+                                    ("typequery", "TypeQuery"),
+                                    ("userquery", "UserQuery")):
+        module = types.ModuleType("setools." + module_name)
+        setattr(module, class_name, type(class_name, (), {}))
+        sys.modules["setools." + module_name] = module
+
+import sepolicy
+
+
+class Policy:
+    """Like the setools one, reads the policy file once, when it is opened.
+    The "policy file" holds nothing but the MLS range of staff_u."""
+
+    mls = True
+
+    def __init__(self, policy_file):
+        with open(policy_file) as f:
+            self.staff_range = f.read()
+
+
+class User(str):
+    roles = ["staff_r"]
+    mls_level = "s0"
+
+
+class UserQuery:
+
+    def __init__(self, policy):
+        self.policy = policy
+
+    def results(self):
+        user = User("staff_u")
+        user.mls_range = self.policy.staff_range
+        return [user]
+
+
+class ReinitTests(unittest.TestCase):
+
+    def setUp(self):
+        self.stand_ins = mock.patch.multiple(sepolicy, SELinuxPolicy=Policy, UserQuery=UserQuery, _pol=None)
+        self.stand_ins.start()
+        fd, self.policy_file = tempfile.mkstemp(prefix="sepolicy-reinit-test-")
+        os.close(fd)
+
+    def tearDown(self):
+        os.unlink(self.policy_file)
+        # Leave neither the stand-in policy nor anything read from it behind.
+        self.stand_ins.stop()
+        sepolicy.reinit()
+
+    def install_policy(self, staff_range):
+        with open(self.policy_file, "w") as f:
+            f.write(staff_range)
+
+    def staff_range(self):
+        users = sepolicy.get_selinux_users()
+        self.assertEqual([u["name"] for u in users], ["staff_u"])
+        return users[0]["range"]
+
+    def test_reinit_reads_rebuilt_policy(self):
+        self.install_policy("s0 - s0:c0.c1023")
+        sepolicy.policy(self.policy_file)
+        self.assertEqual(self.staff_range(), "s0-s0:c0.c1023")
+
+        # The range of the user is reduced and the policy rebuilt.
+        self.install_policy("s0")
+        sepolicy.reinit()
+        self.assertEqual(self.staff_range(), "s0")
+
+    def test_reinit_empties_rule_caches(self):
+        caches = ("all_allow_rules", "all_bool_rules", "all_transitions", "all_types_info")
+        self.install_policy("s0")
+        sepolicy.policy(self.policy_file)
+        for cache in caches:
+            setattr(sepolicy, cache, ["read from the policy opened above"])
+
+        sepolicy.reinit()
+        for cache in caches:
+            self.assertIsNone(getattr(sepolicy, cache), cache)
+
+    def test_reinit_policy_file_gone(self):
+        "Verify that a policy file that was removed is not an error of reinit()"
+        self.install_policy("s0")
+        sepolicy.policy(self.policy_file)
+        gone = self.policy_file + ".gone"
+        os.rename(self.policy_file, gone)
+        try:
+            sepolicy.reinit()
+        finally:
+            os.rename(gone, self.policy_file)
+        # the installed policy is opened at the next use
+        self.assertIsNone(sepolicy._pol)
+
+    def test_reinit_without_policy(self):
+        # No policy has been opened yet: nothing to read again.
+        with mock.patch.object(sepolicy, "SELinuxPolicy") as opened:
+            sepolicy.reinit()
+        opened.assert_not_called()
+        self.assertIsNone(sepolicy._pol)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

