Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492197;
	b=y3NBMYLHXAGvr9jVBOGP9mP2zO7GqnuyS7YaJ4xvNZ3yHzefeI8Ow2K321RC0l+aieWx
	 MmF7Tw5r7xZeAPbiylgLCUlm7vsu8Bbp2wpu1lwQ6b9t/CIMbCbcGqOro/5RkriDS1+Fn
	 Bg3k80K5KB7mxmwyDeoqM4sw+4AHyz7SH7USdkDYaddvGVUpm1AoPRwmlGFIcruDk7wgn
	 9LKOb/A40RcosigULxYCMdgeuXsmmcK2cOA129OAS16IOCjZuRCohuv7hzBcniXLR3jdo
	 74zYMHNH0iZYOOzo/DvqIp4+wSbKIMoqO04RXDssPi/ScRE9AnYAe76VDVhLj09dIJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AdR2E+sjP0FX6tzttxv1u08T6xCsowVula9OasHwgWA=;
	b=P5JtG4+efmDoOAYdPwUBihnpiuA5vjsbQkLYuwVIRX9UneDU17Ejzm5pKMYfJcqV9tV4
	 6Wm4d9i6EIMiDbbiYfGiaJsGLhYoIYxY2VRxNFwXtErjbwVZjkuVCROGZLYPsQhAZ9KoR
	 nPV0XK4Wq9onJ++gC9EUaEizFE2v79svUfWmT9aTFBv3d+XR7yjwTkvSjw4+qMiJeyMNr
	 G1Mpw2XjjHg388yVYnzka9W0U6NoaRtj8JYV7sD7EvlSzOhhj7ze4vBb4WPmyauu4Dw/f
	 Imf45cPNsMbtj+V7xCncq810hEvhQpJbDxNQzh8d89QnpXZyevs+0MnTBy7faZylqnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYBFTujj;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F72606A6A1
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F72606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYBFTujj
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952643d2dffso734753685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492196; x=1799096996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdR2E+sjP0FX6tzttxv1u08T6xCsowVula9OasHwgWA=;
        b=EYBFTujjEL2CPd3G6ML3Upb4UAuXLvTbtld0hP4kKbFarTcBsc8erwuknsxCjZ98XM
         zMciHMfB16grEwq+LvSh3cPrreoDvdPPuQ1QrySSGnnZC775l+5JckBgsESmE8maK5bk
         bFsOPXxgjy08QswCqEcWUwt65d1H44mA8PcFVIqDrT+MqZLohUu3Ll7+qZkmoa/1XeLK
         hL/fjbxgU4LZO47k8GQ2huR2YyF3tK9xnzhs+eILwhQon+bkqPdroLN5Enun49ACDGTN
         HRTHGt71GKSZDpd4zTAp9l3canUJbquT98+ZY9wXRxojcbpKAzeqGncSyYD9lXsvGdzy
         oLDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492196; x=1799096996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdR2E+sjP0FX6tzttxv1u08T6xCsowVula9OasHwgWA=;
        b=gakOuiVyGZ9ITXcwbZ7QDYef16rSpq9PWMZvxMgi+HPrwkJkqWrt0SDhYedi6hrvsn
         zgLCzUumKU3RvmUldORyn/w29J+EvVTgpxLKSLLphCYGWnh5ANaqHzFE+foC1Xi/tvZ/
         4TQAIeSPNt7lyZ9acvLEk2EM2cRUbpCRujb6TDiCzZrlMU6jFExJyObIZLTWWw72kwm5
         MksP/AhcnDkTu5oqAKAx/5eNjI5BMebfrCnNf14+pNPS8jwVg0JjUmunGWLr4aL4d1MS
         e3hC/PWcNp4+KHRFwNS/DTPF/KdQEy+lZ5s7Bl7papzEqmeBj68TcdzMF2fkhC7BZKGl
         /WEQ==
X-Gm-Message-State: AB4q+uFXlqI/rMxSFRuLo+86KfzZh5THVRY30Lg8VifHfgNJIufu0IP1
	Yj2PBp9wPIWevS4QI0w+A8o+hmn5rYoNpnh71l8dZ9LqD0Q6Wn+QomuDSxNic0WW
X-Gm-Gg: AZFdTZd5OqZsEWxiJoj3bx4gfhzRXcY0+MNv/cLqC0Q3ZLguF8wOErglYNNmfS15Jw+
	H61blPHvjzk5HM+EI3tMG+kPWOh3M030PMF66rNIFm9uRRJ6gNl+tN8YAFyx8PO8ClUivhBPyHK
	f0Yk18aEkEMMG8LshFTsy8nYHg3CC7Pnj11d/B4w/HalOz+hjjXolTb/0fcJtF0RwBaDMq0hPDX
	d5zVJKe741eez2tXaNNAssYGFEsCP6fMOEL+MvpZ9IAhf+h0a67hkZ+wfwwReczfu9D3CRzI7+G
	n7RA0S8ufj4YxLzYX56KOrrTDxS+wgj0JCvdw2pPysQDOfHDJb4Pe4VJo/dBb+zvvj5mZYtP4iA
	r35vVYVpbGqYCfZH+GJdhZHv2/cc47EGIZD81QPrc2TvTh3GWXh55kWNouYYo3rjwUVlmJE0qa/
	zrefMqkr6nm1M3dv/QNzaJVd4ihTkEz2hs6KYDWMtqr3PGw0c8cBZPGsiLw5Z3y5wBeJ54GFQgX
	vbgHUf7UCcJO8MvSMktwKkKd/1/zAZ7vjXhiSHB1n6+GKkFvTQz770Vmb22/HS9nY7TWwyfnBBx
	4DJm/pN3N7wD8K5j2FabCg4b43bDhGxN2ZtEWJa1udGRyTVQlcvnHrsF6p7y6UvSdo3GpojYunv
	6tPi15WIuyJV1h95ICtTs9BnAJrU+l88E5rFguIzpB30/R49Pgs0sDd23t/zhXM8RzNU2ElvtgR
	B5C1wf8Jj1DlOt8+0IE0fiOp5llxS1BGUaYzgYurcwkzZcSjHWzRoLNbX3YWOtdY77E2vX
X-Received: by 2002:a05:620a:454c:b0:953:de73:456d with SMTP id af79cd13be357-9562b55358bmr3842737785a.16.1798492195611;
        Mon, 28 Dec 2026 13:09:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 281/423] sepolicy: communicate: add up the rules that give a type its permissions
Date: Mon, 28 Dec 2026 16:03:52 -0500
Message-ID: <20261228210648.3758819-281-stephen.smalley.work@gmail.com>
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

"sepolicy communicate" leaves out a type when the policy gives the
permissions that were asked for in more than one rule.  With

    allow app_t readable:file { open read };
    allow app_t data_t:file write;

and data_t in the attribute readable, app_t can open and write the
files of data_t, but

    $ sepolicy communicate -s app_t -t app_t -S open,write -T open,read

does not print data_t, and prints nothing if no type is left.  The same
happens when a part of the permissions comes from a rule for an
attribute of the source, or from a conditional rule.

get_types() keeps a target only if one of the rules has all of the
permissions.  An access decision is made from all rules for the two
types and the class, and from the conditional rules that are enabled.

Collect the permissions for each target type and class from all rules.
Count conditional rules together with each other, and with the
unconditional ones, where one setting of the booleans enables all of
them.  A type whose permissions are all in one conditional rule is
printed for either value of its boolean, as before.

The conditions have to be evaluated for this, and sepolicy.search()
returns them as text: query the rules with setools directly.

Add a test, which compiles a small policy with secilc.

Reference: ANT-2026-VBQZURUU
Fixes: 1dce0bf16d63 ("policycoreutils: sepolicy: new command to unite small utilities")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                  |   1 +
 python/sepolicy/sepolicy/communicate.py   |  53 ++++++-
 python/sepolicy/tests/test_communicate.py | 182 ++++++++++++++++++++++
 3 files changed, 231 insertions(+), 5 deletions(-)
 create mode 100755 python/sepolicy/tests/test_communicate.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index 38d426c5f54c..d84963748627 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -31,6 +31,7 @@ test:
 	@$(PYTHON) tests/test_gui_update.py -v
 	@$(PYTHON) tests/test_generate_ports.py -v
 	@$(PYTHON) tests/test_generate_spec.py -v
+	@$(PYTHON) tests/test_communicate.py -v
 	@$(PYTHON) tests/test_gui_file_equiv.py -v
 	@$(PYTHON) tests/test_gui_file_chooser.py -v
 	@$(PYTHON) tests/test_gui_format_update.py -v
diff --git a/python/sepolicy/sepolicy/communicate.py b/python/sepolicy/sepolicy/communicate.py
index 238f9ab34e31..ac5d35d56553 100755
--- a/python/sepolicy/sepolicy/communicate.py
+++ b/python/sepolicy/sepolicy/communicate.py
@@ -19,9 +19,12 @@
 #                                        02111-1307  USA
 #
 #
+import itertools
 import sepolicy
 import sys
 
+from setools.terulequery import TERuleQuery
+
 
 def usage(parser, msg):
     parser.print_help()
@@ -38,12 +41,52 @@ def expand_attribute(attribute):
         return [attribute]
 
 
+def enabling_states(rule, state):
+    """Yield every way to complete the boolean values in state so that the conditional rule is active."""
+    names = list(map(str, rule.conditional.booleans))
+    unset = [b for b in names if b not in state]
+    for values in itertools.product((True, False), repeat=len(unset)):
+        newstate = dict(state)
+        newstate.update(zip(unset, values))
+        if rule.conditional.evaluate(**{b: newstate[b] for b in names}) == rule.conditional_block:
+            yield newstate
+
+
+def can_grant(perms, rules, state):
+    """Tell whether the conditional rules can grant all of perms under a single completion of state."""
+    if not perms:
+        return True
+    # each missing permission has to come from some rule, so branch on the one with the fewest candidates
+    for rule in min(([r for r in rules if p in r.perms] for p in perms), key=len):
+        left = perms - rule.perms
+        for s in enabling_states(rule, state):
+            if can_grant(left, [r for r in rules if left & r.perms and any(enabling_states(r, s))], s):
+                return True
+    return False
+
+
 def get_types(src, tclass, perm):
-    allows = sepolicy.search([sepolicy.ALLOW], {sepolicy.SOURCE: src, sepolicy.CLASS: tclass, sepolicy.PERMS: perm})
+    # The conditional expressions must be evaluated below, and search() hands them out as text only
+    if not sepolicy._pol:
+        sepolicy.init_policy()
+    q = TERuleQuery(sepolicy._pol, ruletype=[sepolicy.ALLOW], source=str(src), tclass=str(tclass).split(','))
+    q.perms = perm
+    allows = list(q.results())
     if not allows:
         raise ValueError("The %s type is not allowed to %s any types" % (src, ",".join(perm)))
 
-    tlist = []
-    for l in map(lambda y: y[sepolicy.TARGET], filter(lambda x: set(perm).issubset(x[sepolicy.PERMS]), allows)):
-        tlist = tlist + expand_attribute(l)
-    return tlist
+    # An access decision is the sum of every rule matching a type and class, so
+    # gather the rules that way. Conditional rules only add up with each other
+    # where one setting of the booleans makes all of them active at once.
+    missing = {}
+    conditional = {}
+    for rule in allows:
+        for t in expand_attribute(str(rule.target)):
+            key = (t, str(rule.tclass))
+            missing.setdefault(key, set(perm))
+            if hasattr(rule, "conditional"):
+                conditional.setdefault(key, []).append(rule)
+            else:
+                missing[key] -= rule.perms
+
+    return [key[0] for key in missing if can_grant(missing[key], conditional.get(key, []), {})]
diff --git a/python/sepolicy/tests/test_communicate.py b/python/sepolicy/tests/test_communicate.py
new file mode 100755
index 000000000000..e851d6b82dc3
--- /dev/null
+++ b/python/sepolicy/tests/test_communicate.py
@@ -0,0 +1,182 @@
+#!/usr/bin/python3
+#
+# Run sepolicy.communicate on a tiny policy that is compiled on the fly. No
+# root and no SELinux enabled host are required, just secilc and setools.
+
+import os
+import shutil
+import subprocess
+import sys
+import tempfile
+import unittest
+
+# Leave no __pycache__ directory behind in the sepolicy package
+sys.dont_write_bytecode = True
+sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
+
+# sepolicy depends on setools, which some environments (e.g. CI) do not have.
+try:
+    import sepolicy
+except ImportError as e:
+    print("sepolicy must be importable for this test: %s" % e)
+    sys.exit(0)
+
+from sepolicy.communicate import get_types
+
+POLICY = """
+(handleunknown deny)
+(mls false)
+(sensitivity s0)
+(sensitivityorder (s0))
+(class file (read write append open))
+(class dir (read write append open))
+(classorder (file dir))
+(sid kernel)
+(sidorder (kernel))
+(user system_u)
+(role system_r)
+(userrole system_u system_r)
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s0)))
+(type app_t)
+(type other_t)
+(roletype system_r app_t)
+(sidcontext kernel (system_u system_r app_t ((s0) (s0))))
+
+(typeattribute domain)
+(typeattributeset domain (app_t other_t))
+(typeattribute readable)
+(typeattributeset readable (target_attr_t open_only_t cond_on_t cond_off_t never_t))
+(allow app_t readable (file (open read)))
+
+(boolean on true)
+(boolean on2 true)
+(boolean off false)
+(boolean off2 false)
+
+; everything in a single rule
+(type single_t)
+(allow app_t single_t (file (open write)))
+(type single_off_t)
+(booleanif off (true (allow app_t single_off_t (file (open write)))))
+
+; spread over a rule on a type and a rule on an attribute
+(type target_attr_t)
+(allow app_t target_attr_t (file (write)))
+(type source_attr_t)
+(allow domain source_attr_t (file (open)))
+(allow app_t source_attr_t (file (write)))
+
+; spread over an unconditional rule and a conditional one
+(type cond_on_t)
+(booleanif on (true (allow app_t cond_on_t (file (write)))))
+(type cond_off_t)
+(booleanif on (false (allow app_t cond_off_t (file (write)))))
+
+; spread over two rules of the same branch
+(type same_branch_t)
+(booleanif off (true
+    (allow domain same_branch_t (file (open)))
+    (allow app_t same_branch_t (file (write)))))
+
+; spread over conditionals that can be active at the same time
+(type unrelated_t)
+(booleanif off (true (allow app_t unrelated_t (file (open)))))
+(booleanif on (false (allow app_t unrelated_t (file (write)))))
+(type shared_t)
+(booleanif (xor on off) (true (allow app_t shared_t (file (open)))))
+(booleanif (and off off2) (true (allow app_t shared_t (file (write)))))
+(type grouping_t)
+(booleanif (and (xor on off2) (not on2)) (true (allow app_t grouping_t (file (open)))))
+(booleanif (xor on (and off2 (not on2))) (true (allow app_t grouping_t (file (write)))))
+(type detour_t)
+(booleanif on
+    (true (allow app_t detour_t (file (open))))
+    (false (allow app_t detour_t (file (write)))))
+(booleanif off (true (allow app_t detour_t (file (open)))))
+
+; open and write are never held together
+(type open_only_t)
+(type write_only_t)
+(allow app_t write_only_t (file (write)))
+(allow other_t write_only_t (file (open)))
+(type classes_t)
+(allow app_t classes_t (file (open)))
+(allow app_t classes_t (dir (write)))
+(type opposite_t)
+(booleanif on
+    (true (allow app_t opposite_t (file (open))))
+    (false (allow app_t opposite_t (file (write)))))
+(type exclusive_t)
+(booleanif (or on off) (false (allow app_t exclusive_t (file (write)))))
+(booleanif (and off on2) (true (allow app_t exclusive_t (file (open)))))
+(type never_t)
+(booleanif (neq off2 off2) (true (allow app_t never_t (file (write)))))
+
+; each pair out of open, write and append is possible, all three are not
+(type pairs_t)
+(booleanif on (true (allow app_t pairs_t (file (open)))))
+(booleanif on2 (true (allow app_t pairs_t (file (write)))))
+(booleanif (and on on2) (false (allow app_t pairs_t (file (append)))))
+"""
+
+
+class CommunicateTests(unittest.TestCase):
+
+    @classmethod
+    def setUpClass(cls):
+        with tempfile.TemporaryDirectory() as tmpdir:
+            cil = os.path.join(tmpdir, "policy.cil")
+            binary = os.path.join(tmpdir, "policy.31")
+            with open(cil, "w") as f:
+                f.write(POLICY)
+            subprocess.check_call(["secilc", "-c", "31", "-o", binary, "-f", os.devnull, cil])
+            sepolicy.policy(binary)
+        cls.writable = get_types("app_t", "file", ["open", "write"])
+
+    def test_single_rule(self):
+        "Verify one rule holding every permission counts, enabled or not"
+        for t in ("single_t", "single_off_t"):
+            self.assertIn(t, self.writable)
+
+    def test_split_over_attributes(self):
+        "Verify rules on a type and rules on its attributes are added up"
+        for t in ("target_attr_t", "source_attr_t"):
+            self.assertIn(t, self.writable)
+
+    def test_split_over_conditionals(self):
+        "Verify rules that one boolean setting enables together are added up"
+        for t in ("cond_on_t", "cond_off_t", "same_branch_t", "unrelated_t",
+                  "shared_t", "grouping_t", "detour_t"):
+            self.assertIn(t, self.writable)
+
+    def test_missing_permission(self):
+        "Verify a type without one of the permissions is left out"
+        for t in ("open_only_t", "write_only_t"):
+            self.assertNotIn(t, self.writable)
+
+    def test_classes(self):
+        "Verify rules on different classes are not added up"
+        self.assertNotIn("classes_t", get_types("app_t", "file,dir", ["open", "write"]))
+
+    def test_exclusive_conditionals(self):
+        "Verify rules that no boolean setting enables together are not added up"
+        for t in ("opposite_t", "exclusive_t", "never_t"):
+            self.assertNotIn(t, self.writable)
+
+    def test_one_setting_for_all_permissions(self):
+        "Verify one and the same boolean setting has to grant all permissions"
+        for perm in (["open", "write"], ["open", "append"], ["write", "append"]):
+            self.assertIn("pairs_t", get_types("app_t", "file", perm))
+        self.assertNotIn("pairs_t", get_types("app_t", "file", ["open", "write", "append"]))
+
+    def test_no_rule(self):
+        "Verify a domain that has none of the permissions raises an error"
+        self.assertRaises(ValueError, get_types, "other_t", "dir", ["open", "write"])
+
+
+if __name__ == "__main__":
+    if shutil.which("secilc"):
+        unittest.main()
+    else:
+        print("secilc must be in PATH for this test")
-- 
2.56.1

