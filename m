Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492191;
	b=gJ8ZSPIEPhXEZoZlbbim2kAgT6mO4H/JEANJwzUgkbZ9zANCq1rD9VWWBkS/Eqsy8vWF
	 WO4H6URKzsJdYUGsWSpm+vqhdrU2wwgMFF+MvOqkPNTyZCxk2fSGDXz92nyUVfA035OPu
	 2LyghgJMwS+O2+eZpCOPRWs7XqMcJrVfBffrBrym/49ar2cNBC3kcp9WzZ0msykvrEObl
	 vbkMLuvYGr9nI7QDztzIQ9zhEYkt0SwfxxUceh029ZE10Aky9iXTLdUSxkuLVyB15GrM1
	 feOKeHamxn6bwAt7TtIpDfmVp4H5+GBeFjLq+1aPR2CNt1Xv5eghoAcOUIW4dQcMpCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zm5Fy73+WSOhxtOwfbwSBEorVI67z3fywqYORrTftx4=;
	b=wBlvlDIsBpYco8nJYKMXAzSoH2pgF7R7Qa/o9Cyrs0xLxvmrUDkrJ5H+MAsh5JaqRJCZ
	 NiUFF52nWGphuEDXqKfNA51gZujbTMdUwVmmoBgFStr/dQH4bBx0Up7Cbqt43EJutnqGW
	 fLVvPKLDuvhPPAfQGRc7keVK0b5gAIu1+pXnZPKLxLn7bEJ1mMmRL0EOQuhJucY1x893P
	 d0eIx4nsw3LOflGIcCLqp87udBKGlZI3D6LvI3/jN9Kku1D0+gGmclIPKieUninAVccLt
	 /nZNXhxfsbiZRaLuiELSfPaaJWdxF7/4w2GavSTW1D8jQYwfBl6c1Wvkybf6nzijujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lm6gsraA;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD96606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD96606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lm6gsraA
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9545d18b1bdso622652785a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492190; x=1799096990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zm5Fy73+WSOhxtOwfbwSBEorVI67z3fywqYORrTftx4=;
        b=lm6gsraANFQdbgyUDTEyOtHQW4BxYpfxmDExlmTpRHJ31UJXukBjnBf5ILpNsqXwkJ
         ZLTyh4r3rMR9cMhO/SDy/g5OBM+0jHhPgoP4NdjI/1XElL/qsXFe5dVek83mn6udm+Ys
         9PmVHeIFk7D5V9EqagwlBp4iKk2R/fOXrR8vcGL/gVmmapXwHHTFpC0M++KtWJeQBMKo
         G4cN4NZRcE7u1xnl/wAQWRBIN9SwBK0SYB0QR7ODTh4TmjRblh3pfW0qtk8kJQwjjXf4
         isC6wxptzucrSne+aG+XgWTuIbg8YLSIwkUB1JSqCqJo0+GFi6L7xlpy8f2Nc6vwWDdm
         Uotw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492190; x=1799096990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zm5Fy73+WSOhxtOwfbwSBEorVI67z3fywqYORrTftx4=;
        b=McrV/4HvtVpyWPo0f8XXc/L7k6yNyEI3s3EgdtAukUDPruFWTskHYuKDr/BBXFcyrT
         lOjMsqYX+aK6BIvaXzo1uQjDVHCxPUcKbgshb3zfK54uPvuX4bgB4w8TdVSb0axMVfmD
         7s7UZNrPY0G7mDH/+nC9xXDX6xurtLirfoEqu7MZItZZMI4E8MTBgcqVMFlBqDPoIo9k
         cPV4IsiE9iLQ9c8pDzzUACiD/Y6OHsRyQEQCH9LSZW0uMUtUynH1vq0EPDTpwXGD6Pd4
         UI83LVNRKhrGet2TSy+GfxvIRuLDDdA7q0NRZhQGIAulbD9tSgYPbmiTJDfc+AmKGlFK
         TrPg==
X-Gm-Message-State: AB4q+uEOfHVnZTKDmkf1qrwMxQMbxSEtU+PIGeZOaKI9VC5Yf5sVJ+3i
	7KQ3iSA3y/pG58mIDeJYyIQ/KiOaXK9nQwKJa2sl6TS326gFvWo9VbozUicP/W4d
X-Gm-Gg: AZFdTZcP5xYgCRyLlneDTpCgni24O1JF2VBnpwpN1rJW8ducul/UZwR2Zqq2IHgIWXZ
	sRNwhc+RvYVqOVMsoYH2XocmuHYDbexXDFtD2L0JEmrymf1VbtvdWDMCL0mMcVbZIbXPtXQidjB
	0ctUOoWpSUgUY3jSiikQHLRVat6wAUgQZDRJw+OYyw6vVJYfQspyISJYJLTau1+Alr8actgT884
	Xc9lLehsjlWXKW8+iQ+DzTC1+Y9t7IJhPT1Gsftj/u3dYjBhO/h3dfn8NGlKGbizn/SGYKUM92f
	EtXs1gq3fiqsT1//SE7GQQpsIZD8bwpR7Rzu6JlTTMVslj8NI5xxNQbCCK6LPFXacILHkUaXEop
	L1CDYlX+Ti7+83oBQcgPF5uEa4neUtj9uUjORha7EPZNwKiiU+ZYVu9NKGEMcHvI+BdEJdo/Ax7
	m6ZFazO2QBPFf9nW3/vLaClkRDGjaCBiXum2UykS4eIZ6M0vm9RRcznE6DoW630yccUVCu3f2iV
	kbotkDda9/OuNNfx9A/WWxbDtM54gbvnSleKO3MYHL8sPHs+aHLxT+UWogqrKg1z4rlIRj1VbUr
	tPF+B4JnjnXV/5DIjfWghdC0FD5jXJs8kGriBuNgRK64SD5anIU6F/QZpNQa/FzhYg+kr2w7Hlm
	7QoKm9XgmqzdySdTPRFwJcHHSPyFECjy/iHuCB5yZpZrCNbd8rEjqchyj6rcU7SUBwptX4hOJ9P
	BE+D2kxndh6gbPAkxGOAumEolcWqDAeEFzoM9rr/k4ZIZtjjX/5RMKY8HHGgBAiX9iF+Ek
X-Received: by 2002:a05:620a:440c:b0:940:7e5c:7424 with SMTP id af79cd13be357-9562b93e340mr3859284485a.66.1798492189938;
        Mon, 28 Dec 2026 13:09:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 271/423] python/sepolicy: quote the paths of a generated .fc file for m4
Date: Mon, 28 Dec 2026 16:03:42 -0500
Message-ID: <20261228210648.3758819-271-stephen.smalley.work@gmail.com>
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

sepolicy generate writes the paths of the program, the init script and
the -w files and directories to NAME.fc as regular expressions.
NAME.sh then builds the module with the refpolicy Makefile, which runs
m4 over that file, and re.escape() leaves words and the quote
characters of m4 as they are. A word of a path that is the name of an
m4 builtin or of a refpolicy macro is expanded: "-w /srv/app/shift"
gives an entry for "/srv/app/?", and a path with a macro that expands
to a newline adds an entry with a path and a context of its own, for
example where the program to confine is a symbolic link to a file with
such a name. With "-w DIR/*", directory names like "changecom" and
"patsubst" can be put together to a macro call that runs a command
when the module is built.

Put each path in m4 quotes. The quote characters themselves cannot be
escaped for m4, so write them as \xhh, which only the regular
expression gives a meaning to. Do the same for white space, which ends
the pattern of an entry and is not helped by the backslash that
re.escape() puts in front of it, and for a double quote, which ends the
string that the pattern becomes in the module.

The entry of a path without these characters is the same as before
once m4 has taken the quotes off.

Reference: ANT-2026-VG7H2WYD
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                  |  1 +
 python/sepolicy/sepolicy/generate.py      | 10 ++-
 python/sepolicy/tests/test_generate_fc.py | 96 +++++++++++++++++++++++
 3 files changed, 106 insertions(+), 1 deletion(-)
 create mode 100644 python/sepolicy/tests/test_generate_fc.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index e53b9dfd0ce9..dda7e229c48e 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -24,6 +24,7 @@ sepolgen:
 
 test:
 	@$(PYTHON) test_sepolicy.py -v
+	@$(PYTHON) tests/test_generate_fc.py -v
 	@$(PYTHON) tests/test_generate_initscript.py -v
 	@$(PYTHON) tests/test_generate_symbols.py -v
 	@$(PYTHON) tests/test_gui_customized.py -v
diff --git a/python/sepolicy/sepolicy/generate.py b/python/sepolicy/sepolicy/generate.py
index 89d4f5264661..ebdc42fc76ae 100644
--- a/python/sepolicy/sepolicy/generate.py
+++ b/python/sepolicy/sepolicy/generate.py
@@ -1088,7 +1088,15 @@ allow %s_t %s_t:%s_socket name_%s;
 
     def generate_fc(self):
         def render(template, path):
-            pattern = re.escape(path)
+            # The file is expanded by m4 when the module is built: quote the
+            # pattern, so that no word in it is taken for a macro.  The quote
+            # characters of m4 cannot be escaped for it, white space would
+            # end the pattern, and a double quote would end the string that
+            # the pattern becomes in the module: write those in a form that
+            # only the regular expression gives a meaning to.
+            pattern = "`%s'" % "".join(
+                r"\x%02x" % ord(c) if c in "`'\" \t\n\v\f\r" else re.escape(c)
+                for c in path)
             return re.sub(r"TEMPLATETYPE|FILENAME|EXECUTABLE",
                           lambda m: self.name if m[0] == "TEMPLATETYPE" else pattern,
                           template)
diff --git a/python/sepolicy/tests/test_generate_fc.py b/python/sepolicy/tests/test_generate_fc.py
new file mode 100644
index 000000000000..e612c70988d9
--- /dev/null
+++ b/python/sepolicy/tests/test_generate_fc.py
@@ -0,0 +1,96 @@
+"""Check that m4 leaves the paths of a generated .fc file as they are.
+
+The policy module is built with the refpolicy Makefile, which runs m4 over
+NAME.fc. A path is written there as a regular expression, and its words are
+names of files that others may have chosen: "shift", "dnl" or the name of a
+refpolicy macro must not be expanded, and no character of a path may end the
+entry or start another one.
+"""
+import os
+import re
+import shutil
+import subprocess
+import sys
+import types
+import unittest
+
+# generate.py of this tree, without setools and without a policy
+sys.dont_write_bytecode = True
+HERE = os.path.dirname(os.path.abspath(__file__))
+sepolicy = types.ModuleType("sepolicy")
+sepolicy.__path__ = [os.path.join(HERE, "..", "sepolicy")]
+sepolicy.get_all_types = sepolicy.get_all_attributes = list
+sepolicy.get_all_roles = list
+sepolicy.PORT = None
+sepolicy.info = lambda *args: []
+sys.modules["sepolicy"] = sepolicy
+
+from sepolicy import generate  # noqa: E402
+
+# What the entries need of the support macros of refpolicy, and two macros
+# that a path can do harm with.
+SUPPORT = """\
+define(`gen_context',`$1:$2')dnl
+define(`BLANK',` ')dnl
+define(`NL',`
+')dnl
+"""
+
+NAMES = ("shift", "dnl", "include", "esyscmd", "changecom", "gen_context",
+         "NL", "a#b", "a`b", "a'b", "`a'", "'a`", "a\\'b", "'dnl",
+         'a"b', "a b", "a ", "a\tb", "a\nb", "a\rb", "a\vb", "a\fb",
+         "a(b)c", "a,b", "a$1b",
+         "a`'BLANK`'system_u:object_r:bin_t:s0`'NL`'/etc/shadow")
+
+
+@unittest.skipUnless(shutil.which("m4"), "m4 is required")
+class GenerateFcTests(unittest.TestCase):
+    def entries(self, policy):
+        "Return the fields of the entries of the .fc file after m4"
+        m4 = subprocess.run(["m4"], input=SUPPORT + policy.generate_fc(),
+                            stdout=subprocess.PIPE, stderr=subprocess.PIPE,
+                            universal_newlines=True)
+        self.assertEqual((m4.returncode, m4.stderr), (0, ""))
+        return [line.split() for line in m4.stdout.split("\n") if line]
+
+    def check(self, entry, path, *fields):
+        "Verify that entry has these fields after a pattern for path alone"
+        self.assertEqual(entry[1:], list(fields))
+        self.assertTrue(re.fullmatch(entry[0], path),
+                        "%r does not match %r" % (entry[0], path))
+        self.assertNotIn('"', entry[0])
+
+    def test_plain_path(self):
+        "Verify that the entry of an ordinary path is what it was"
+        policy = generate.policy("demo", generate.DAEMON)
+        policy.set_program("/usr/bin/demo.d")
+        self.assertEqual(self.entries(policy),
+                         [[r"/usr/bin/demo\.d", "--",
+                           "system_u:object_r:demo_exec_t:s0"]])
+
+    def test_names(self):
+        "Verify that each path has one entry of each kind, for itself"
+        for name in NAMES:
+            path = "/nonexistent/" + name
+            with self.subTest(path=path):
+                policy = generate.policy("demo", generate.DAEMON)
+                policy.set_program(path)
+                policy.set_init_script(path)
+                policy.add_file(path)
+                policy.add_dir(path)
+                entries = sorted(self.entries(policy), key=lambda e: e[1:])
+                self.assertEqual(len(entries), 4)
+                self.check(entries[0], path, "--",
+                           "system_u:object_r:demo_exec_t:s0")
+                self.check(entries[1], path, "--",
+                           "system_u:object_r:demo_initrc_exec_t:s0")
+                self.check(entries[2], path, "--",
+                           "system_u:object_r:demo_rw_t:s0")
+                self.check(entries[3], path + "/below",
+                           "system_u:object_r:demo_rw_t:s0")
+                self.check(entries[3], path,
+                           "system_u:object_r:demo_rw_t:s0")
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

