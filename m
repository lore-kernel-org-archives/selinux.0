Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492178;
	b=mFNRy7O+oCphEVrQ1EOB1r2McBt0YOEo5aN7q9J3E5oOGUYSKD3sDDEF8r+hPHdIRPbH
	 jD8bHZdq2rtCyH/Qepv45ZYbUTH5JcSOvjy5YMlxnDEf5rhXy/2PDxMI8ITBiVvHCR36U
	 kuYSOdWZzIGv4gs4iV6Xf3p4IGi/xc9hYN9Vr3gsz4ksQsI7jDCQeHj8h/tt9TfQcj0y/
	 TYTr+e//mfaG2N4SYfvc5Z3r3N09Li/YRIJ3oxobIZl8oh3Xsl+01OBrbTUtSswvAZHJp
	 v5JFp+C3I+Z5EbyJZTEztbS9vU5aYTcOpXHBfaxRUKX/RZfD67CXXucRvNAMSeA0vmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3TB1RwnKyNcpj1vVs5eBImlcEsJrxqe7h62I74r2AC0=;
	b=ba9ZumrZav+JNtf0vYIjc09Kr9YoV23Ha0tcxlnmfMrqTUikI7gMETYsWKLpprUxBr4N
	 5EpNsPz2Foy9U9CV1ywJ3mJYgc5+sjhq6FejvK1Rmnfm+dZ+mor1NDDt3XXDNKqsFJLyW
	 t3R4o/ln72RO/4kxFBGcSDnAj7K5aOzscs+RxlTYHBxOvJkMvdR4qC5skCofbyk5sLju6
	 lSzbL+AgMEwVvxk6yk/XCThTKR87VeSVI5osF7cEvJIvk4SHf98QYazBDtJpKiE3eeiV5
	 1GdfyuN/t2nsXRLh/chxgxUHMjdURdYghxx2b6BwInfGU3NRKElT9tLNi2SgV1XCAFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0cqE5vW;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5471606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5471606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0cqE5vW
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c71ef500aso457427885a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492177; x=1799096977; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TB1RwnKyNcpj1vVs5eBImlcEsJrxqe7h62I74r2AC0=;
        b=S0cqE5vW4YxN6H5m8vp68AZ7Pm8vdu9bgrQ9Ea4aEd+GmUGMjU2DJg4an51SYhORW3
         mydSwOymuseBzYLEtkIuMuLdYDHH7XWjG4D/vMAAY02/F1SVUX//943RJl6y9q+ctOrq
         jUc3TLqyy+h26qtNDThL2pGWWNhSnFV1MqCsLhcafSL9hNzB6723sWe+KZeKZoaKVyfg
         sok5G3wCZQkAjbbo8NFg1dVMH2fZaSOYxw8ybYmk7HNiIqqpn5prPGb9sbV4LGrC6/u1
         v7FPgXnzkz28g8dMJw63+6YiFeakYMpwGZfmQKSzF3y4f7nIKRhh8GhPuG9O1kDQhW0L
         bqvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492177; x=1799096977;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3TB1RwnKyNcpj1vVs5eBImlcEsJrxqe7h62I74r2AC0=;
        b=wDZO8fuZa6v5F+g2MkFNutwI6XmCD7iHplEkuOCdCGNDAd9lT1uoKEiePJIvvRhqWI
         EjD3l+d28K2gvoKaakgSmRctftHf7dpyhK1NOv6Lx7NtCw3sgCQViFFmtFOsSMJ6Qm/A
         mtkKd7IVDwPKt7lqMuNoE5ejS93I4n1KrZyhCQx9D5y4/2qVX6nAHwrVXbuhDBOTRTZA
         k/HSYm+CCenGU7Dol6rdZK8qe7oYOfX3FEVB+lyZ5P6JDBb/iWnMBw6QD67w8bS8MzPM
         uSy9uJh9/+OZHnIahWVpdaTL6LrKzS+wclwv+18PVF+EbtnNXKoamlko1oXYVB6jnJPb
         ro7w==
X-Gm-Message-State: AB4q+uHpZIqr2B+HUk7BhrfCm3CefcsgnqQJOl48pbv6eAFmMixnP8IM
	EWLyj6gp6cQXhvJrKeZyNC6FBz2PVhpa0vbjxQJghMtbaZxu0EBh5Ij+ux2t45CD
X-Gm-Gg: AZFdTZf5RKZ8vVIjsJQ/eYk0Y9h+5iCQ5mNCSXwMeDjNy/JPD/1eknutuqh2z8DXS92
	ajFAdVK7ucF2GkEVr5pnb7a93Q1BKaRtTg6BYLg0j7O8Y8m/+yqTAsdJztgrNQiy8dmYu4PZ2oM
	EDGR6nuWAeKXZrK9svNTyblVikx3dwJ/mIjx04FEIaLqEynJKjnaD/wM46jf5ZLL0mYRCOM/8cz
	yufDCotdN/RvXBc0puuU0OV3+3afoLSJGP6QKnJ2zFHRjtxQgfzaIGIB89dHc2+awPSlHt1uRmj
	MxoJXBjP3jZ8s/5PRH8ByQa8F0r4ok0eTFf5xT5+MUYV609gyEkgR7IpGN6+vyU+kev1HRFu1uQ
	U//81yIS54vQcSa9JymCC8RgOT/ezj1R5+0gJYevcRwxrXdJaa76X5txVI5/1sme6+Dlyh7yuv8
	UprOKC3qcEzF92ezQGV+KfUT7i34oG4hcHFM2y/C00NCpGa+c+PgOJU12C2JlnmdxA+iNcAaySH
	uzZNoZ60FcnkEG1fKuEVSy8+wXDAaQRpaR6Bebyt3qVkSRqSxoqcmu04rQM7+Fff0dj9wM2awBG
	AgTG/pRnRl8KIfbCKHhjagPFqXgI14hI9l0tTMyz/0q9RzruCxTExjXg7heR8vdQ5ose8JMwbgg
	2FWdvO99AWUX+laf/imECiEJCSYHErz09FGXEN8++IHFuB914yB6B5JJqhs2B9nOE+myh1E3JT6
	bZbP/Q6TXdPgo2dVdBTF2cIqk6cHdZWkhKgs6Skk7lz4geT5gaCk4gunT0odUZkt3TaWRz
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr3967764185a.61.1798492176787;
        Mon, 28 Dec 2026 13:09:36 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.36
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
Subject: [PATCH 248/423] python/semanage: accept boolean -d again
Date: Mon, 28 Dec 2026 16:03:19 -0500
Message-ID: <20261228210648.3758819-248-stephen.smalley.work@gmail.com>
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

semanage boolean has no option that removes the local customization of
one boolean:

    # semanage boolean -d httpd_can_sendmail
    semanage boolean: error: one of the arguments -m/--modify
    -l/--list -E/--extract -D/--deleteall is required

It had -d until commit c1f763e2933c ("Convert semanage command to use
argparse"), booleanRecords.delete() is still there for it, and the
Revert button of the Boolean page of system-config-selinux runs the
command.

Add -d and --delete to the parser.  The option needs the name of a
boolean and is refused with --on, --off and -C.

Reference: ANT-2026-FAG2L997
Fixes: c1f763e2933c ("Convert semanage command to use argparse")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile               |  1 +
 python/semanage/semanage               |  7 ++-
 python/semanage/semanage-boolean.8     |  8 +++-
 python/semanage/test-boolean-delete.py | 63 ++++++++++++++++++++++++++
 4 files changed, 76 insertions(+), 3 deletions(-)
 create mode 100644 python/semanage/test-boolean-delete.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index 6400ccbc5c9d..b82673061d31 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -36,6 +36,7 @@ test:
 	@$(PYTHON) test-ibendport-store.py
 	@$(PYTHON) test-login-import.py
 	@$(PYTHON) test-boolean-import.py
+	@$(PYTHON) test-boolean-delete.py
 	@$(PYTHON) test-boolean-store.py
 	@$(PYTHON) test-import-deletions.py
 	@$(PYTHON) test-fcontext-no-audit.py
diff --git a/python/semanage/semanage b/python/semanage/semanage
index 243db272fb84..a9868334d2b3 100644
--- a/python/semanage/semanage
+++ b/python/semanage/semanage
@@ -77,7 +77,7 @@ usage_interface = "semanage interface [-h] [-n] [-N] [-S STORE] ["
 usage_interface_dict = {' --add': ('-t TYPE', '-r RANGE', 'interface'), ' --modify': ('-t TYPE', '-r RANGE', 'interface'), ' --delete': ('interface',), ' --list': ('-C',), ' --extract': ('',), ' --deleteall': ('',)}
 
 usage_boolean = "semanage boolean [-h] [-n] [-N] [-S STORE] ["
-usage_boolean_dict = {' --modify': ('(', '--on', '|', '--off', ')', 'boolean'), ' --list': ('-C',), '  --extract': ('',), ' --deleteall': ('',)}
+usage_boolean_dict = {' --modify': ('(', '--on', '|', '--off', ')', 'boolean'), ' --delete': ('boolean',), ' --list': ('-C',), '  --extract': ('',), ' --deleteall': ('',)}
 
 class CheckRole(argparse.Action):
 
@@ -682,7 +682,7 @@ def setupNodeParser(subparsers):
 
 
 def handleBoolean(args):
-    boolean_args = {'list': [('state', 'boolean'), ('')], 'modify': [('localist'), ('boolean', 'state')], 'extract': [('locallist', 'state', 'boolean'), ('')], 'deleteall': [('locallist'), ('')], 'state': [('locallist', 'list', 'extract', 'deleteall'), ('modify')]}
+    boolean_args = {'list': [('state', 'boolean'), ('')], 'modify': [('localist'), ('boolean', 'state')], 'delete': [('locallist', 'state'), ('boolean',)], 'extract': [('locallist', 'state', 'boolean'), ('')], 'deleteall': [('locallist'), ('')], 'state': [('locallist', 'list', 'extract', 'deleteall'), ('modify')]}
 
     handle_opts(args, boolean_args, args.action)
 
@@ -691,6 +691,8 @@ def handleBoolean(args):
     if args.action == "modify":
         if args.boolean:
             OBJECT.modify(args.boolean, args.state, False)
+    if args.action == "delete":
+        OBJECT.delete(args.boolean)
     if args.action == "list":
         OBJECT.list(args.noheading, args.locallist)
     if args.action == "deleteall":
@@ -712,6 +714,7 @@ def setupBooleanParser(subparsers):
     boolean_action = booleanParser.add_mutually_exclusive_group(required=True)
     #add_add(boolean_action)
     parser_add_modify(boolean_action, "boolean")
+    parser_add_delete(boolean_action, "boolean")
     parser_add_list(boolean_action, "boolean")
     parser_add_extract(boolean_action, "boolean")
     parser_add_deleteall(boolean_action, "boolean")
diff --git a/python/semanage/semanage-boolean.8 b/python/semanage/semanage-boolean.8
index 3b664023d3fe..064c494ad728 100644
--- a/python/semanage/semanage-boolean.8
+++ b/python/semanage/semanage-boolean.8
@@ -2,7 +2,7 @@
 .SH "NAME"
 semanage\-boolean \- SELinux Policy Management boolean tool
 .SH "SYNOPSIS"
-.B semanage boolean [\-h] [\-n] [\-N] [\-S STORE] [  \-\-extract  | \-\-deleteall  | \-\-list [\-C] | \-\-modify ( \-\-on | \-\-off ) boolean  ]
+.B semanage boolean [\-h] [\-n] [\-N] [\-S STORE] [ \-\-delete boolean | \-\-extract  | \-\-deleteall  | \-\-list [\-C] | \-\-modify ( \-\-on | \-\-off ) boolean  ]
 
 .SH "DESCRIPTION"
 semanage is used to configure certain elements of
@@ -31,6 +31,9 @@ List local customizations
 .I  \-m, \-\-modify
 Modify a record of the specified object type
 .TP
+.I  \-d, \-\-delete
+Remove the local customization of the specified boolean
+.TP
 .I  \-l, \-\-list
 List records of the specified object type
 .TP
@@ -54,6 +57,9 @@ Turn on the "apache can send mail" boolean (persistent version of #setsebool htt
 List customized booleans
 # semanage boolean \-l \-C
 
+Revert the "apache can send mail" boolean to its default value
+# semanage boolean \-d httpd_can_sendmail
+
 .SH "SEE ALSO"
 .BR selinux (8),
 .BR semanage (8),
diff --git a/python/semanage/test-boolean-delete.py b/python/semanage/test-boolean-delete.py
new file mode 100644
index 000000000000..f20c9099050b
--- /dev/null
+++ b/python/semanage/test-boolean-delete.py
@@ -0,0 +1,63 @@
+#!/usr/bin/python3
+#
+# Check that "semanage boolean -d BOOLEAN" is accepted and removes the local
+# customization of that boolean only. The command line handling of the
+# semanage script is run against a placeholder for seobject, so this needs
+# neither root, nor an SELinux enabled system, nor the SELinux bindings.
+
+import contextlib
+import importlib.machinery
+import io
+import os
+import sys
+import types
+import unittest
+from unittest import mock
+
+sys.modules["seobject"] = mock.MagicMock()
+
+# The semanage script has no .py suffix and cannot be imported by name.
+path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "semanage")
+semanage_cli = types.ModuleType("semanage_cli")
+importlib.machinery.SourceFileLoader("semanage_cli", path).exec_module(semanage_cli)
+
+
+class BooleanDeleteTests(unittest.TestCase):
+
+    def setUp(self):
+        self.records = mock.MagicMock()
+        patcher = mock.patch.dict(semanage_cli.object_dict, {"boolean": lambda args: self.records})
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+    def semanage(self, *argv):
+        output = io.StringIO()
+        with contextlib.redirect_stdout(output), contextlib.redirect_stderr(output):
+            args = semanage_cli.createCommandParser().parse_args(list(argv))
+            args.func(args)
+
+    def test_delete(self):
+        for option in ("-d", "--delete"):
+            self.records.reset_mock()
+            self.semanage("boolean", option, "httpd_can_sendmail")
+            self.records.delete.assert_called_once_with("httpd_can_sendmail")
+            self.records.deleteall.assert_not_called()
+            self.records.modify.assert_not_called()
+
+    def test_delete_needs_boolean(self):
+        with self.assertRaises(SystemExit) as refused:
+            self.semanage("boolean", "-d")
+        self.assertNotEqual(refused.exception.code, 0)
+        self.records.delete.assert_not_called()
+        self.records.deleteall.assert_not_called()
+
+    def test_delete_refuses_state(self):
+        with self.assertRaises(SystemExit) as refused:
+            self.semanage("boolean", "-d", "--on", "httpd_can_sendmail")
+        self.assertNotEqual(refused.exception.code, 0)
+        self.records.delete.assert_not_called()
+        self.records.modify.assert_not_called()
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

