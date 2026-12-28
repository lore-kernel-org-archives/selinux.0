Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492089;
	b=TRZ53qdwjhsC8AiX1q7RCn2kP8Lei5e6C2rYbYKDGPzm5ge21X2hGfXuKi0aAKnlyka7
	 hakAIPbL/E5SzDnYSXbu5PNVhWSsZ4f+HuCpHk3MiLH7LoI2zVgL01lL7+l/CoPWS3HZO
	 fWsBDKR8NoLxsOZ5bQ2CScPx41ugSaSqR73As1iP1f6ujRRvwxZGXJs0dhFB1O9OqWE4Q
	 Lw2SYPOjYNAEIEgo1mmgsv/flnWYRAxchblO2Nbprq8NxnxGYbi7X0WIC7TlLI3s6Mtey
	 AHHeQbWXtdGxKy42pwC5DwAmlpi1ihSISokfxyVd76QCg69lKHdVkpzosRAXJRUy6Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AbOB7+Lgso/zfbLiGSvNcFdVb7T/zaIUynDzNYcVGXs=;
	b=aG5W+QV1EcTOPJJhqyTqrb3Cgd5Sufid+cX6k29VL89p6mdQ1ZdVRAUkT9bqNGLMGB37
	 b+6syiYHHp+DEdWnob7vY8lsQXWOpwA7F0+jJS0VJueOjGmhDDRjpaqmnQ5NnQ+TnA1qB
	 AvYXm0Ho13516HhVsTQx04H//92Pf3ab70KkqJEAfMnmj1H49A+tUdDpZY0k0twvTtY5L
	 U8aS8DR+7bEdO9/rMNaK5IFdOdGJHNS12qXvuptLiUhrHhSvI1rM7h7+fyTubxGF5tbmD
	 CdMOCGBW8IBqnRzDiMzbvdRrGNxXI5gJuqXuFQ2BrJL50XgrzhpJ2OdwIyHT2nVaM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oUgh/uHN";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9112606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9112606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUgh/uHN
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-952e66f8555so694888485a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492088; x=1799096888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AbOB7+Lgso/zfbLiGSvNcFdVb7T/zaIUynDzNYcVGXs=;
        b=oUgh/uHNEBMsbwrrQTgwo47eBk934+btvmP4oEnLvx+bmw0cmWwZvkia0x9gySFEVf
         hl7RsiQcPQwdiQeyYtuFfu/c8yiTVjq7OpWBZEAPGlES+Z9I653xuEzphaMfTJMSfiJW
         +NbvnXvAvXwdym81UnqW12sc/OEbJ3uMAoQTgQaXpRhMG/9YZXF8lVer/SfC/c6dBUH+
         Ri9pWLg8qVIX3acgoMS+qyKWJE8tANQX1w5kWsN6ELBXwhXHPhMLUZYT6JEFYHu2ENmJ
         jSXYuWIw/OvzPRi27i721NbbZWEdI0kvS4m2rHIPgC3ugeVwNUrSpA0V4rDj88udB5b9
         hLRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492088; x=1799096888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AbOB7+Lgso/zfbLiGSvNcFdVb7T/zaIUynDzNYcVGXs=;
        b=KBihZ2TZQ3o9zvJ7929fjSsN9V7MqXn7+1RWewkOLy7EP89jBbGH4WhIhhrlY/FuQN
         80J5cilMLILFkmQU9UgCOgfDjnqR86PUYseBNGHSdEmpS8iLjWcf0+aEf3ogKtEMaTm3
         HWfBgM3jCGycVlk2jlH1QKZABx1vqKG/W700R/LRZOlXroGcfqOUCs0x4e2d5UFibmop
         eUjLmI78BrF5ai1X1pK6HhnJ3wntae9A4/on3Sh4v5dkVZm+pzNU2kr1B+PKaCjzU4XV
         eXMCYB0bUJSw9Z7xuWk4fLPw6qogNYvg46RHAhYvECZ5c7e25A1IZGtr3SyC/1XQGUtI
         0WwQ==
X-Gm-Message-State: AB4q+uHLRtHZeotzShPaluM4doEKmEECcRGOXjvmYl85Hqcy8P6QhiXc
	K4dfUsdUXLSxZVX6DDbaogzNqGn+AOcWS5f3u6RjA6nVp2FU9K9ks98yKaecBWi8
X-Gm-Gg: AZFdTZcNFyyLKQPoK2HAl5rBTdWobq/tlCEotObawnBDNARXXAn90VXAaJOkTBimkG8
	WLmqLwrzvBW2WHg3ntgxHKP1TfvbQ751keI7Jk3oJy9vsNxL3n+CJYvVWDF+beHn2INnMSRddfI
	7N90kIHZEqchoPh/Un/qalfgNPt4C4RZy/ZU4xndaIYhcFbycTv64x/vhszoKpu7j6XQVurs6LX
	Y7+YQ43/Fw4FWyHvthYNr+QgLKe2I//OsGWWC6UUCwNkMTrAZAY+E6R4Nmkzmnn8nDep58/39pG
	Kefvc06x31RovFrgoXLLcUdJyc1gZRZPmQMSN6tZeD4HR6ZxeK7MLrmnn0S8LqWDyXESR+TATQG
	cZxUe+J0mPx4h/wtRYUWDq/MJPJgadp2zu6UzZZK8WfZLsjX8wz49Pf+CalT4g1v/Up2YTpBDyz
	7Uq/XpCZMPlUKmnpxkX9XFP7MJX/BvQYq3HA0dZkG/P4PWTt3PVgDuVj1RuR9lreTXl2a8ldFJa
	jI+FUJpiHs5nKTmgijFvk0r5620yYhJQW/8qtipEkHqANb1qPNE3kturSS3xkNlBMvbVj1VqoQO
	xC1MCKVPL4t1+01DB8lAHyWf+kfaN8IlRZVdpoX4w4tuAFhNxkOkWrwB00WIbRJ8Ld/3F96BTSv
	QdYQMvQT25OIPgagdtLZWxwTkC5acybMDA/ddokyvhSp1mX7foZ2wIGengi/WQ00hYtYMtrKV3M
	p9LhA0pkOmHgC4SRXe4cwVB+51Dpk3CMBE29r7OxQTYszJM/aKJ848S78A7QJ0lWAOncOa
X-Received: by 2002:a05:620a:f06:b0:94a:ce9d:c052 with SMTP id af79cd13be357-9562c4dac90mr3705934785a.36.1798492087713;
        Mon, 28 Dec 2026 13:08:07 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:07 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 097/423] sandbox: have -Y imply -X
Date: Mon, 28 Dec 2026 16:00:48 -0500
Message-ID: <20261228210648.3758819-97-stephen.smalley.work@gmail.com>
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

sandbox -Y without -X mounted the directories and gave the program the
Wayland session, as "-X -Y" does, but started it in sandbox_t, the type
for programs without a display, since only -X selected sandbox_x_t.
With the policy of Fedora (selinux-policy 45.35) the D-Bus daemon that
is started for the program may not open /etc/passwd in that type, so it
ended before the program was started, and sandbox -Y exited at once
without a message.  The question whether to save a changed file was
asked on the terminal and not in a window.

Have -Y imply -X, so that "sandbox -Y" is the same as "sandbox -X -Y",
which works as before.

Fixes: 2c9007f2275a ("sandbox: Add support for Wayland")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                   |  1 +
 sandbox/sandbox                    |  4 ++
 sandbox/sandbox.8                  |  8 ++--
 sandbox/tests/test_default_type.py | 75 ++++++++++++++++++++++++++++++
 4 files changed, 84 insertions(+), 4 deletions(-)
 create mode 100644 sandbox/tests/test_default_type.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index befc239eae1c..f76530a60d5e 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -53,6 +53,7 @@ test: seunshare tests/fail_caps.so
 	@$(PYTHON) tests/test_seunshare_user_name.py -v
 	@$(PYTHON) tests/test_empty_name.py -v
 	@$(PYTHON) tests/test_seunshare_ptrace.py -v
+	@$(PYTHON) tests/test_default_type.py -v
 	@$(PYTHON) tests/test_savefile.py -v
 	@$(PYTHON) test_sandboxX.py -v
 	sh ./tests/test_seunshare_var_tmp.sh
diff --git a/sandbox/sandbox b/sandbox/sandbox
index fd33fde5e6ab..22996bb004f2 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -765,6 +765,10 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
 
         self.__options, cmds = parser.parse_args()
 
+        # -Y is -X without the X server of the sandbox
+        if self.__options.Y_ind:
+            self.__options.X_ind = True
+
         if self.__options.X_ind:
             self.setype = DEFAULT_X_TYPE
         else:
diff --git a/sandbox/sandbox.8 b/sandbox/sandbox.8
index dae50ef26b31..c98c9ab0ff33 100644
--- a/sandbox/sandbox.8
+++ b/sandbox/sandbox.8
@@ -3,7 +3,7 @@
 sandbox \- Run cmd under an SELinux sandbox
 .SH SYNOPSIS
 .B sandbox
-[\-C] [\-s] [ \-d DPI ] [\-l level ] [[\-M | \-X [\-Y]]  \-H homedir \-T tempdir ] [ \-R runuserdir ] [\-I includefile ] [ \-W windowmanager ] [ \-w windowsize ] [[\-i file ]...] [ \-t type ] cmd
+[\-C] [\-s] [ \-d DPI ] [\-l level ] [[\-M | \-X | \-Y]  \-H homedir \-T tempdir ] [ \-R runuserdir ] [\-I includefile ] [ \-W windowmanager ] [ \-w windowsize ] [[\-i file ]...] [ \-t type ] cmd
 
 .br
 .B sandbox
@@ -66,7 +66,7 @@ Create a Sandbox with temporary files for $HOME and /tmp.
 Shred temporary files created in $HOME and /tmp, before deleting.
 .TP
 \fB\-t\fR \fB\-\-type\fR
-Use alternate sandbox type, defaults to sandbox_t or sandbox_x_t for \-X.
+Use alternate sandbox type, defaults to sandbox_t or sandbox_x_t for \-X and \-Y.
 
 \fBExamples:\fR
 .br
@@ -106,8 +106,8 @@ Create an X based Sandbox for gui apps, temporary files for
 $HOME and /tmp, secondary Xserver, defaults to sandbox_x_t
 .TP
 \fB\-Y\fR
-Run a native Wayland application within the sandbox.  Together with
-\-X, the application is given the Wayland session instead of the
+Run a native Wayland application within the sandbox.  This implies
+\-X, but gives the application the Wayland session instead of the
 sandbox X Server.  Without \-Y, applications under \-X are directed to
 the sandbox X Server even if they link against a Wayland library.
 In a Wayland session the sandbox X Server is itself a client of the
diff --git a/sandbox/tests/test_default_type.py b/sandbox/tests/test_default_type.py
new file mode 100644
index 000000000000..fa3d7624fbc2
--- /dev/null
+++ b/sandbox/tests/test_default_type.py
@@ -0,0 +1,75 @@
+"""Check that -Y implies -X, and the SELinux type when -t is not given.
+
+The programs of -X and -Y need the type for graphical programs: in
+sandbox_t not even the D-Bus daemon that is started for them can run.
+
+The tests stop after the options are parsed, so they need neither root nor
+SELinux.
+"""
+import importlib.machinery
+import importlib.util
+import os
+import sys
+import types
+import unittest
+from unittest import mock
+
+HERE = os.path.dirname(os.path.abspath(__file__))
+COMMAND = os.path.realpath(sys.executable)
+
+
+def load_sandbox():
+    try:
+        import sepolicy  # noqa: F401
+    except ImportError:
+        # it needs setools, which may be missing
+        sys.modules["sepolicy"] = types.ModuleType("sepolicy")
+    path = os.path.join(HERE, "..", "sandbox")
+    loader = importlib.machinery.SourceFileLoader("sandbox_script", path)
+    spec = importlib.util.spec_from_loader("sandbox_script", loader)
+    module = importlib.util.module_from_spec(spec)
+    sys.dont_write_bytecode = True
+    loader.exec_module(module)
+    # The options are parsed without a policy: sandbox only asks it for the
+    # sandbox types. The options that mount want seunshare to be there, and
+    # -X and -Y also sandboxX.sh.
+    module.sepolicy = types.SimpleNamespace(
+        TYPE=None, ATTRIBUTE=None,
+        info=lambda setype, name: iter([{"types": ["sandbox_t"]}]))
+    module.SEUNSHARE = COMMAND
+    module.SANDBOXSH = COMMAND
+    return module
+
+
+class DefaultTypeTests(unittest.TestCase):
+    def setUp(self):
+        self.sandbox = load_sandbox()
+
+    def assertType(self, setype, *args):
+        s = self.sandbox.Sandbox()
+        with mock.patch.object(sys, "argv", ["sandbox"] + list(args) + [COMMAND]):
+            s._Sandbox__parse_options()
+        self.assertEqual(s.setype, setype, args)
+        return s._Sandbox__options
+
+    def test_graphical(self):
+        "-X and -Y select the type for graphical programs"
+        self.assertType("sandbox_x_t", "-X")
+        for args in (["-Y"], ["-X", "-Y"], ["-Y", "-X"]):
+            options = self.assertType("sandbox_x_t", *args)
+            self.assertTrue(options.X_ind, args)
+            self.assertTrue(options.Y_ind, args)
+
+    def test_not_graphical(self):
+        "without -X and -Y the type is sandbox_t"
+        self.assertType("sandbox_t")
+        self.assertType("sandbox_t", "-M")
+
+    def test_given_type(self):
+        "the type given with -t is used"
+        for option in ("-M", "-X", "-Y"):
+            self.assertType("sandbox_web_t", option, "-t", "sandbox_web_t")
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

