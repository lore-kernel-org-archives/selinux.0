Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492053;
	b=Bwd62UKy/XVI4+NaGKoKuVRxdxSVYbJzOKZgRwri8BTBr95ireK0WacPX6tMR+IZlRYQ
	 9u3ugKW6WAYl9mMvObi3f7uSPJNBuzFCL75POLPYlyPGwTmQC6lyGaRKNMN+3EzwMPt0E
	 z7upxIcVnvzONShIPAxohm2UDQoMFZ1S6yBlMCghv2tX7pmxrLVXYNyWwi0Tp6/cpcdY1
	 oKxjMJm9QmRyWI8Fjrg34L/1CbB1WAUjsGRiVl7o14UGQ/RYGn2xAtQWLxJqpQWuvZ/Ze
	 7LjCaekxI8DCpEK04eSAuzZ2jW23N775LT8/4kjt/b0l0HqOt5Tmcbz4DV+0a/pkflg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H2gEMSxERA7CZ0qPL4ptNjsLhYCg2q0VaRAUmkCZK58=;
	b=LL7DmscbzCn6cAEMiHg+oByh0JI8UBVdcieNS0haWdSRUztn7WjPgBhELHvkFqnQ11ac
	 ZAOENbIGgKj1oPUdf+ey/VUVFAUgMVREeZGlqeMYRBDLgLi2h8ZRh00waD9zkb61Y+SQF
	 QTFcTb5A9qtQqyNYlivTlrG6uv5mzgzBNS2iRRLOrmZEj9JzTqPmQIH92BWUAdWgT6cSP
	 LbivU2rEX6bgK0nWkAqjsuP7N06hlYm1VqoZDC/Is9I+bX63TkX1MUQDQzoKab98RiXJN
	 qRrKCmnVziTKTP78Pr8/+weTNXcJCnvwvHrtzvOqTwTJBGYJbZ4p5qXAMYvFPOKz/9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ur6KT0OI;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64151606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64151606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ur6KT0OI
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9243e459b1aso73940006d6.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492052; x=1799096852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2gEMSxERA7CZ0qPL4ptNjsLhYCg2q0VaRAUmkCZK58=;
        b=Ur6KT0OI9yg4NWc2491cYcPAlHon12hbEEOJZ3YQlOr5GMS22u9eVcEC23jUVKBdI/
         R3UDO5/2eO6Rf1qoViUaIj5xKDVDWhIOpLAHBwtJ9/Ps0qYjljO3eiRGWTwfvKBgJ9Bp
         KQ7wFXUcoICpaOA6yIpbG8FvgDHBM5OC0zrDWGhUDAxS0eYZl1edq99hSXswMbp+scy1
         0mN1vt8T/0q0RBSK7+1sCc+TQ7lHZxqAGL9LJyDinZZOBaDHscHbXV6HUqmPIVCKhlXm
         xPhQ6+36ju/TB1OCbzTaakkKydMEJqitT9EoDyjQf+HtnolZrBfSFthOFgvnEr4I5qQ4
         pwRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492052; x=1799096852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2gEMSxERA7CZ0qPL4ptNjsLhYCg2q0VaRAUmkCZK58=;
        b=eDeuel2K3WK24jrgKtDruwEbpP5OuggOC7FsgQ2g3hh6CGtkOJaz0mHLhXKyY5IYDM
         lQAqqPS6sM9dL6/zBPuld7ITV4Q0Hb6eY/IsL+Najhp5EFkWM9HkYkQMLREzORBdabfG
         VaAX3UDzP/q100RmXFGfkW35/b/k4kw7je2C8mr6ty+eEywf1RvJ/6a8bqw/JZ5EJ2Fk
         kuK2YPugYzydmStYdw4MA5F9I7ju+9rjWrGupVEywY6b5It6JouTAd8utH4cZ6zT7Nel
         lrcx3nTRNxjqkdfA3tJYHXqbHh+Xizu6qZ7CdK/PzG0ruJidt/KbuwfuicZ6B5rtrO7A
         COAw==
X-Gm-Message-State: AB4q+uHEZZjPG4LH5Iys3EeIrEmfFR2LFuGZXdpiyF2NSwZIMUdW+HKQ
	LdS90/rR38JIqrJ1ZjQjgDuEQ7MqSVh1CuOMfPwereQNmpcJhtAiAH/znRPlCAvg
X-Gm-Gg: AZFdTZelrFWiBuFm3Z1IDsowxQ3DaWY1RVSTT0D4ZBqniX1lVb4yw+nYGkILNKae46q
	5iYd7syKgRYrDY03hvM8hPZivjH3MRhdnT5T3Y/mgzxEA8HaQ9vuLuHGD3olXOjTiQG5HxGbuBu
	iYtf+5YJObtNRorwFMkCu1MkH/gh+Ud0zpfFTr66wAPLa9eWF5GKBs6OSqA5Sk+DFrKiw6QP9Ax
	cxKW+Gi59EBhWuNMzw87wV6IoozIc9BE4m8psSzQEihYq22ZxHm7B6ziYXG1RPTBmqyI/7yPnBZ
	xXPxobyufjwE+n6TFXAFrPLPz6/jpqHu9+iH4Bq/T3MDLwUcqg/jHkbd7n4QppaeGBsG34WhU8q
	Rz0qy0VsNc+kz2O9fU9GNMla6mTlZZvARtq9pSr13JIPAqY350Dz6/cXlXf8onushHOvlKrJYkA
	gHCfbAY1r4usr4LL1i3gO8Mie5+kNDnvysNURPT3zj99ImPzLl9HFM+pxE/iNkHieXERIhpjgnJ
	7lTCRVTu9C26ERYpDZhrWnLRr+R9c8t0Wg4d6G+9+j3SS9WtH7v0wIRZ3ta2Ii4Ha09QOH1NbHq
	crio+5KqArYx7Ny/CtxDhX2NoVonYatxjNR1c5qn3kZxo3eQQZ0RPaa5RSe6hh6Bd1OiimbDkFI
	tTCy6WOnLxr939nYvMqXXzluNLVhZ7CXERt7VIymtoieXh558rMS89sdAgzjmuc0qdx3NEggYwF
	eg4VdPHXygHwQSniT27JQFIu3ZUpFZHQCoDvzbsGb9li/rTLQHmOIsAryxGR1K//GIIVn8
X-Received: by 2002:a05:620a:2a16:b0:954:4681:7d24 with SMTP id af79cd13be357-9562c8c0c51mr3463119085a.40.1798492052305;
        Mon, 28 Dec 2026 13:07:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 038/423] python/sepolgen: look up the write hint in the policy given with -p
Date: Mon, 28 Dec 2026 15:59:49 -0500
Message-ID: <20261228210648.3758819-38-stephen.smalley.work@gmail.com>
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

For a denial of write on a directory, or of write together with open,
audit2allow adds a comment that names the types that the source type
can write to already.  Since commit 931e8cd42bc5 ("python/sepolgen: port
policygen.py to setools 4 API") the types are looked up with setools,
in the policy that setools opens when it is given none: the loaded
policy or else the installed one.  The policy given with -p goes to
audit2why only.

So with -p the comment names types of another policy than the one that
the log was analyzed against.  And on a host without a policy that
setools can open, where a log from another machine is analyzed with
-p, audit2allow prints an error or a traceback, exits with status 1 and
writes no rule at all for the whole log:

    $ audit2allow -p policy.33 -i audit.log
    [Errno 22] Invalid argument: '/sys/fs/selinux/policy'

setools raises RuntimeError when it finds no policy, and OSError when
it cannot read the one that it finds; only its own exceptions were
caught.  A policy without the attribute "domain" was opened but its
domains were not set, and the next such denial ended with a TypeError.

Add PolicyGenerator.set_policy_path(), have audit2allow call it with
the value of -p, and open that file for the comment.  When the value is
not a regular file, it cannot be read a second time and the comment is
left out.  Try to open the policy once, use it only if its domains
could be read as well, and leave out the comment, not the rule, when
the policy cannot be opened or the lookup fails with one of these
exceptions or with UnicodeError.

Reference: ANT-2026-4JNARDRD
Fixes: 931e8cd42bc5 ("python/sepolgen: port policygen.py to setools 4 API")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/audit2allow/Makefile                  |  1 +
 python/audit2allow/audit2allow               |  1 +
 python/audit2allow/tests/test_policy_hint.py | 52 +++++++++++
 python/sepolgen/src/sepolgen/policygen.py    | 32 ++++++-
 python/sepolgen/tests/run-tests.py           |  1 +
 python/sepolgen/tests/test_policygen_hint.py | 93 ++++++++++++++++++++
 6 files changed, 176 insertions(+), 4 deletions(-)
 create mode 100644 python/audit2allow/tests/test_policy_hint.py
 create mode 100644 python/sepolgen/tests/test_policygen_hint.py

diff --git a/python/audit2allow/Makefile b/python/audit2allow/Makefile
index 90d10d1a8dce..a3986d77eae4 100644
--- a/python/audit2allow/Makefile
+++ b/python/audit2allow/Makefile
@@ -28,6 +28,7 @@ audit2why:
 
 test: all test_dummy_policy
 	@$(PYTHON) test_audit2allow.py -v
+	@$(PYTHON) tests/test_policy_hint.py -v
 
 test_dummy_policy: test_dummy_policy.cil
 	$(SECILC) -o $@ -f /dev/null $<
diff --git a/python/audit2allow/audit2allow b/python/audit2allow/audit2allow
index f4cafbcdd1f4..af72b94fe20e 100644
--- a/python/audit2allow/audit2allow
+++ b/python/audit2allow/audit2allow
@@ -326,6 +326,7 @@ semodule -i {packagename}
         g = policygen.PolicyGenerator()
 
         g.set_gen_dontaudit(self.__options.dontaudit)
+        g.set_policy_path(self.__options.policy)
 
         if self.__options.module:
             g.set_module_name(self.__options.module)
diff --git a/python/audit2allow/tests/test_policy_hint.py b/python/audit2allow/tests/test_policy_hint.py
new file mode 100644
index 000000000000..2335434afbcd
--- /dev/null
+++ b/python/audit2allow/tests/test_policy_hint.py
@@ -0,0 +1,52 @@
+import os
+import subprocess
+import sys
+import tempfile
+import unittest
+
+# setools is optional, so a small module takes its place. Every query it
+# answers yields one type whose name says which policy was opened.
+SETOOLS = """
+from unittest.mock import Mock
+
+TERuletype = Mock()
+
+class exception:
+    SEToolsException = RuntimeError
+
+def SELinuxPolicy(path=None):
+    policy = Mock(hint="from_%s" % (path or "system"))
+    policy.lookup_typeattr.return_value.expand.return_value = []
+    return policy
+
+def TERuleQuery(policy, **kwargs):
+    rule = Mock()
+    rule.target.expand.return_value = [policy.hint]
+    return Mock(results=lambda: [rule])
+"""
+
+AVC = ("type=AVC msg=audit(1.000:1): avc:  denied  { open write } for  pid=1 "
+       "scontext=system_u:system_r:httpd_t:s0 "
+       "tcontext=system_u:object_r:var_t:s0 tclass=file\n")
+
+
+class PolicyHintTests(unittest.TestCase):
+
+    def test_hint_from_policy_option(self):
+        "Verify that the write hint is looked up in the -p policy"
+        with tempfile.TemporaryDirectory() as tmp:
+            with open(os.path.join(tmp, "setools.py"), "w") as f:
+                f.write(SETOOLS)
+            env = dict(os.environ)
+            env["PYTHONPATH"] = os.pathsep.join(
+                filter(None, [tmp, env.get("PYTHONPATH")]))
+            out = subprocess.check_output(
+                [sys.executable, "./audit2allow", "-p", "test_dummy_policy"],
+                input=AVC, env=env, universal_newlines=True)
+
+        self.assertIn("allow httpd_t var_t:file { open write };", out)
+        self.assertIn("\n# from_test_dummy_policy\n", out)
+
+
+if __name__ == "__main__":
+    unittest.main()
diff --git a/python/sepolgen/src/sepolgen/policygen.py b/python/sepolgen/src/sepolgen/policygen.py
index d47169a70907..78350ab26e34 100644
--- a/python/sepolgen/src/sepolgen/policygen.py
+++ b/python/sepolgen/src/sepolgen/policygen.py
@@ -22,6 +22,7 @@ classes and algorithms for the generation of SELinux policy.
 """
 
 import itertools
+import os
 import textwrap
 
 import selinux.audit2why as audit2why
@@ -85,6 +86,8 @@ class PolicyGenerator:
         self.dontaudit = False
         self.xperms = False
 
+        self.write_hint = True
+        self.policy_path = None
         self.policy = None
         self.domains = None
         self.gen_cil = False
@@ -138,6 +141,18 @@ class PolicyGenerator:
         else:
             self.comment_start = '#'
 
+    def set_policy_path(self, path):
+        """Set the binary policy file that the access vectors were
+        analyzed against. The hints on types that the source type can
+        already write to are looked up in the same file. None, the
+        default, means the loaded or installed policy.
+        """
+        self.policy_path = path
+        self.policy = None
+        # The analysis has read the policy by now. A regular file can
+        # be opened a second time; a pipe is empty or would block.
+        self.write_hint = not path or os.path.isfile(path)
+
     def __set_module_style(self):
         if self.ifgen:
             refpolicy = True
@@ -207,15 +222,20 @@ class PolicyGenerator:
                 rule.comment += "\n%s" % self.comment_start
                 rule.comment += "\tPossible cause is the source %s and target %s are different." % reason
 
-        if ( setools and
+        if ( setools and self.write_hint and
              av.type == audit2why.TERULE and
              "write" in av.perms and
              ( "dir" in av.obj_class or "open" in av.perms )):
             try:
                 if not self.policy:
-                    self.policy = setools.SELinuxPolicy()
+                    # One attempt only: no hint unless the policy and
+                    # its domains can be read.
+                    self.write_hint = False
+                    policy = setools.SELinuxPolicy(self.policy_path)
                     self.domains = set(str(t) for t in
-                                       self.policy.lookup_typeattr("domain").expand())
+                                       policy.lookup_typeattr("domain").expand())
+                    self.policy = policy
+                    self.write_hint = True
                 q = setools.TERuleQuery(self.policy,
                                         ruletype=[setools.TERuletype.allow],
                                         source=av.src_type,
@@ -230,7 +250,11 @@ class PolicyGenerator:
                     rule.comment += "\n%s!!!! The source type '%s' can write to a '%s' of the following type:\n%s %s\n" % (self.comment_start, av.src_type, av.obj_class, self.comment_start, ", ".join(types))
                 elif len(types) >= 1:
                     rule.comment += "\n%s!!!! The source type '%s' can write to a '%s' of the following types:\n%s %s\n" % (self.comment_start, av.src_type, av.obj_class, self.comment_start, ", ".join(types))
-            except setools.exception.SEToolsException:
+            except (setools.exception.SEToolsException, RuntimeError,
+                    OSError, UnicodeError):
+                # No policy to open (RuntimeError), one that cannot be
+                # read, or a name that setools cannot decode: the rule
+                # goes without the hint.
                 pass
 
         self.module.children.append(rule)
diff --git a/python/sepolgen/tests/run-tests.py b/python/sepolgen/tests/run-tests.py
index 3e0c448cda96..b19a95e211b8 100644
--- a/python/sepolgen/tests/run-tests.py
+++ b/python/sepolgen/tests/run-tests.py
@@ -7,6 +7,7 @@ from test_audit import *
 from test_refpolicy import *
 from test_refparser import *
 from test_policygen import *
+from test_policygen_hint import *
 from test_matching import *
 from test_interfaces import *
 from test_objectmodel import *
diff --git a/python/sepolgen/tests/test_policygen_hint.py b/python/sepolgen/tests/test_policygen_hint.py
new file mode 100644
index 000000000000..0320196f2f0b
--- /dev/null
+++ b/python/sepolgen/tests/test_policygen_hint.py
@@ -0,0 +1,93 @@
+import os
+import tempfile
+import unittest
+from unittest import mock
+
+import sepolgen.access as access
+import sepolgen.policygen as policygen
+
+class SEToolsException(Exception):
+    pass
+
+
+class TestWriteHint(unittest.TestCase):
+    """ The "source type can write to" hint. setools is optional, so a
+        mock takes its place. """
+
+    def setUp(self):
+        patcher = mock.patch.object(policygen, "setools")
+        self.setools = patcher.start()
+        self.addCleanup(patcher.stop)
+        self.setools.exception.SEToolsException = SEToolsException
+
+        self.policy = self.setools.SELinuxPolicy.return_value
+        self.policy.lookup_typeattr.return_value.expand.return_value = ["src_t"]
+        rule = mock.Mock()
+        rule.target.expand.return_value = ["src_t", "log_t"]
+        self.query = self.setools.TERuleQuery.return_value
+        self.query.results.return_value = [rule]
+
+        self.g = policygen.PolicyGenerator()
+
+    def generate(self):
+        """ Generate two rules and return their comments. """
+        avs = access.AccessVectorSet()
+        avs.add_av(access.AccessVector(["src_t", "a_t", "dir", "write"]))
+        avs.add_av(access.AccessVector(["src_t", "b_t", "dir", "write"]))
+        self.g.add_access(avs)
+
+        rules = self.g.module.children
+        self.assertEqual(sorted(r.to_string() for r in rules),
+            ["allow src_t a_t:dir write;", "allow src_t b_t:dir write;"])
+        return [r.comment for r in rules]
+
+    def test_system_policy(self):
+        """ Test that the system policy is queried by default. """
+        self.g.set_policy_path(None)
+        for comment in self.generate():
+            self.assertIn("# log_t\n", comment)
+        self.setools.SELinuxPolicy.assert_called_once_with(None)
+
+    def test_policy_file(self):
+        """ Test that the given policy file is queried. """
+        with tempfile.NamedTemporaryFile() as f:
+            self.g.set_policy_path(f.name)
+            for comment in self.generate():
+                self.assertIn("# log_t\n", comment)
+            self.setools.SELinuxPolicy.assert_called_once_with(f.name)
+
+    def test_policy_pipe(self):
+        """ Test that a policy given as a pipe is not opened again, and
+            that the system policy is not opened in its place. """
+        with tempfile.TemporaryDirectory() as tmp:
+            fifo = os.path.join(tmp, "policy")
+            os.mkfifo(fifo)
+            self.g.set_policy_path(fifo)
+            self.assertEqual(self.generate(), ["", ""])
+        self.setools.SELinuxPolicy.assert_not_called()
+
+    def test_load_failure(self):
+        """ Test that a policy which fails to load is tried once and
+            costs the hint only, not the rules. """
+        for error in (RuntimeError, PermissionError, UnicodeError,
+                      SEToolsException):
+            with self.subTest(error=error):
+                self.g = policygen.PolicyGenerator()
+                self.setools.SELinuxPolicy.reset_mock()
+                self.setools.SELinuxPolicy.side_effect = error
+                self.assertEqual(self.generate(), ["", ""])
+                self.setools.SELinuxPolicy.assert_called_once_with(None)
+
+    def test_no_domain_attribute(self):
+        """ Test that a policy lacking the domain attribute costs the
+            hint only. """
+        self.policy.lookup_typeattr.side_effect = SEToolsException
+        self.assertEqual(self.generate(), ["", ""])
+        self.setools.SELinuxPolicy.assert_called_once_with(None)
+
+    def test_query_failure(self):
+        """ Test that a failed query costs the hint of that rule only. """
+        self.query.results.side_effect = [UnicodeError, mock.DEFAULT]
+        comments = self.generate()
+        self.assertEqual(comments[0], "")
+        self.assertIn("# log_t\n", comments[1])
-- 
2.56.1

