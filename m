Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492194;
	b=ETO5rCXdpY92Z+2r0UrfFdq/wLgwkQqazyHhB9BxXfMsgXnqAgQxN0tNlWz2ndRYuEeY
	 o/tPy76csMl0lpy4CM0uPg5xq46WpIBUVOaIZcEFlA94SKQ+um3HHxuIUGU0/wE4rqsy1
	 aPOBCk1SaR9PzSjptSiMcqXRNy/rGO8UP3WZzDYKf5dpOyHJsJqplUv1+lMTOTHSS3fuc
	 YyvWke55pg6yodPUIz3XKhUdH66KjEcGeKhhGjhOZITUXQoYJJT6WDoACc7zaWeaeQoMZ
	 xQ2Fg4hCg02P9AP/KtIVcpwJPvi+PNq0kULWqxZqagCKLRtrMjPG2EZXGTSD8XP0vWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2KmNV68ru7JmeQ6hcNENvtbptH65LsL7qlFWFkTlUvw=;
	b=s8Ldk/zwe2/2yT6lTcABzmqeqIuYQc3XzhpTVJoKXLHv4p5eCG/NUakZxyj/t/TTJ4Z3
	 qFVPx7sFoTkDMKkycZP2FcsjUj2Ovq81G3fNlb45Yf0tRPdu8X3Pcxhg5JJhdUmaMAKer
	 xTZF1RWxVBhd5VfpkjsqqSQt04zlbKvJCBdoVpPjeYTPXZd+hVOwQO1EAWShauaV6irj7
	 W0N+Px7u2mkV34OVbQjVbl3IMd9UO7jnY6qrXPbzH24epF5uQko0Pqq7N9hYW83MnkLiY
	 xukmbZ0zgoCZVRqu1tqgUdO3oOoHCF3/gRLVhtmU2LCNQEHDo7k/a2tOx5QTKlde5dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgwWESrB;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523BE606A699
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523BE606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgwWESrB
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9524f0aecfdso711711785a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492193; x=1799096993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2KmNV68ru7JmeQ6hcNENvtbptH65LsL7qlFWFkTlUvw=;
        b=SgwWESrBwVSoGpsOTNMp/+NQxR1oVA8g7xm/+AOapmLsMCTeM9DktQf/wITouJy6bb
         3TSY+xWnU8sckYhg7lCTMajRXt5lTzDpL7bROSA5R4ioA2n6zxgOqDph3pFUQevx1pw9
         KSkPQK6NHUifLtijpJ1gL6P670GhrN/Rp/yRwjaPV3dLpuVsSgFw259ao7XMP6XpRV2a
         ktzal4qIlf1CJ5C2FnjiSX/O5RNWHXUZWCCsAvUq7najSLi8MQoyRlZH+nKZ0GjHqIow
         vcBsKPRN9TXpMmI5ETr+DmFEjjihxCUWeAofZdKYlgZIjZWYKrY0gx3oUlQXtq5dK6yY
         PVzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492193; x=1799096993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2KmNV68ru7JmeQ6hcNENvtbptH65LsL7qlFWFkTlUvw=;
        b=FSsg3LBHvIuiw4HojgFXJJDEFywU6iU2zJVywS9wTtZrz7DVj2GlBuawI+p6sjaR+A
         bs+uhN5YLaVaHS/UiyQBPxwOoaPia4cUGQx/iE/R8HfhoEwzacBXUQJ7D8lRQktlcdeZ
         hw8IHCpY/Sf6GHAeLnWRfvddqzdNeNJLMbmnqaoyhbU84CilpH2zNhgGib8KN3q0iQKA
         bbjsYKyinFWEVJLnokdIUn6+VBvKqgHquoBHel0qAD74ouzfhEcc5BzgZ7Z8Gs9ygFz4
         /X8nDqW0ppFMKtJ5XHsCTpVagnH7mPg2+CEKh+KuRYOx4mH7ffZR0bdor3XGxG3/0Ahu
         7cHQ==
X-Gm-Message-State: AB4q+uHRixJYE+ey1U1GOnWxUSRIBnprDAAI/uQR0SX7iIhjoyQjki8s
	UlZ5HKf6loIbwI2zHMx5spGrpWZDCfhJYZy2eVejd8kEVbi920HMrSJrKBAjHhys
X-Gm-Gg: AZFdTZfnb8RccRCROv50bPcMgHT57VXDkE1CGOO9CE6wnVlA7BfvK8r7Q4FE881pxOD
	SItMW/qEtK7MTAk59cBNg870W+9z8n9LR9apmGrbLiaGCpg1iGoYlvMG8iFwLvcvGJnrU9rp1CK
	GTs4IIATkRNdDZf9jIVMoGy4Dt2ePmel0tcBfvvkzCmFJheFWBu6ZwCXvkwHDfI+srDL1QxWkHk
	5hR7sLAu4fh+nxpAi80ikdQ/KsiYfD1xpNbi7tMzmRnW3o/I9/FUr82lJ+VaCLv7JINqHt509K9
	FTnb6TwZCleXPLa5yjgnhg0N6pqdY6nvS1ehkWe0NnJ8sWXN8z6U1qk+ea185bKTS6CkxDOS/tW
	AOpvKRdN5RyI21Zzt5Qm+Q7R3RSXH8Qedw9q7xCFFpuzyqa7HuEmjzVKNwj2147Jd/ObjFdAOva
	hWqXjxFM9s8i0C/DfCwA8nxcdYBtawjH8+8sdalXqL/Do821HDbsktVCWteJu566q8M8AsM45s9
	OenYBrks7tMRDndDUFq9mBSm7i/eq0TMm0miDAnM0k/EFcZIYhWcJXpZxd9YxismYvzKMuZUuxf
	Ltg+q+lJk/bNUytK8yvHJSjBC69BkM7zPGihDTySXvhoaPDu/LjrvYFK+19ozwaPjEEywUu4OvL
	FtMGKz6AporZLVUNfU7edCgvPTmra1wRzymQPSfvzf2p6oYs9MreGs3uWSZUkJUi1+0Rth25Z/X
	2cc9SuByl73IYgs3msW6aei+wMneMXJXcQ+0ZcgpzcPBnzc7aH4bvDnhbngwKrxj9J98nHi2AYv
	NWZwwbzebHg4cFG3Q==
X-Received: by 2002:a05:620a:1988:b0:94c:ace0:b64c with SMTP id af79cd13be357-9562c7c8557mr4014970485a.40.1798492193363;
        Mon, 28 Dec 2026 13:09:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 277/423] python/semanage: quote a login name with a blank on export
Date: Mon, 28 Dec 2026 16:03:48 -0500
Message-ID: <20261228210648.3758819-277-stephen.smalley.work@gmail.com>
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

semanage export and semanage login -E write the name of a login mapping
as it is.  For a name with a blank, as the group "%domain users" has,
the line cannot be read back:

    # semanage export | semanage import
    semanage: error: unrecognized arguments: users

When the import stops there, the lines that delete the local
customizations are committed already, and all of them are gone.

Put such a name between single quotes, as the file specification of an
fcontext line is.  semanage import reads the words between the quotes
as one argument.  A name without a blank is written as before.

Not changed: mkargv() joins the words between quotes with one blank and
takes any quote for the start or the end of such a group, so a name
with a tab, with blanks in a row or with a quote is still not read
back, and a failing line of an import still leaves the customizations
deleted.

Reference: ANT-2026-6GJE3V62
Fixes: f3fbc5d6dee7 ("policycoreutils: semanage: introduce extraction of local configuration")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/Makefile             |  1 +
 python/semanage/seobject.py          |  7 ++-
 python/semanage/test-export-login.py | 72 ++++++++++++++++++++++++++++
 3 files changed, 78 insertions(+), 2 deletions(-)
 create mode 100755 python/semanage/test-export-login.py

diff --git a/python/semanage/Makefile b/python/semanage/Makefile
index 121a06da26ce..a82fdce36df4 100644
--- a/python/semanage/Makefile
+++ b/python/semanage/Makefile
@@ -37,6 +37,7 @@ test:
 	@$(PYTHON) test-login-import.py
 	@$(PYTHON) test-boolean-import.py
 	@$(PYTHON) test-boolean-delete.py
+	@$(PYTHON) test-export-login.py
 	@$(PYTHON) test-boolean-store.py
 	@$(PYTHON) test-modify-without-type.py
 	@$(PYTHON) test-user-modify.py
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index 8f9d1902299e..2671b167e7df 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -752,10 +752,13 @@ class loginRecords(semanageRecords):
         l = []
         ddict = self.get_all(True)
         for k in sorted(ddict.keys()):
+            # semanage import takes a name with a blank as one word only
+            # between quotes
+            name = "'%s'" % k if " " in k else k
             if ddict[k][1]:
-                l.append("-a -s %s -r '%s' %s" % (ddict[k][0], ddict[k][1], k))
+                l.append("-a -s %s -r '%s' %s" % (ddict[k][0], ddict[k][1], name))
             else:
-                l.append("-a -s %s %s" % (ddict[k][0], k))
+                l.append("-a -s %s %s" % (ddict[k][0], name))
         return l
 
     def list(self, heading=1, locallist=0):
diff --git a/python/semanage/test-export-login.py b/python/semanage/test-export-login.py
new file mode 100755
index 000000000000..e2ef976a1bb5
--- /dev/null
+++ b/python/semanage/test-export-login.py
@@ -0,0 +1,72 @@
+#!/usr/bin/python3
+#
+# Check that the login mappings written by semanage export come back from
+# semanage import with the same name, SELinux user and range. This needs
+# neither root nor an SELinux enabled system, only seobject importable.
+
+import importlib.machinery
+import importlib.util
+import os
+import sys
+import types
+import unittest
+
+SRCDIR = os.path.dirname(os.path.abspath(__file__))
+sys.path.insert(0, SRCDIR)
+
+# seobject imports sepolicy and setools at module level, but the code
+# exercised here never uses them. Provide empty placeholders when setools
+# is not available, e.g. in CI.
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
+import seobject  # noqa: E402
+
+# "semanage" as a module name already belongs to the libsemanage bindings.
+loader = importlib.machinery.SourceFileLoader("semanage_cli", os.path.join(SRCDIR, "semanage"))
+cli = importlib.util.module_from_spec(importlib.util.spec_from_loader(loader.name, loader))
+loader.exec_module(cli)
+
+
+def export(name, serange):
+    # Skip semanageRecords.__init__(): it would connect to the policy store.
+    records = object.__new__(seobject.loginRecords)
+    records.get_all = lambda locallist: {name: ("staff_u", serange, "*")}
+    return ["login %s\n" % line for line in records.customized()]
+
+
+class ExportLoginTests(unittest.TestCase):
+
+    def test_round_trip(self):
+        for name in ["alice", "%users", "EXAMPLE\\alice", "%domain users",
+                     "%EXAMPLE\\domain users", "%a b c"]:
+            for serange in ["s0", None]:
+                with self.subTest(name=name, serange=serange):
+                    line, = export(name, serange)
+                    args = cli.createCommandParser(importing=True).parse_args(cli.mkargv(line))
+                    self.assertEqual(args.login, name)
+                    self.assertEqual(args.seuser, "staff_u")
+                    self.assertEqual(args.range, serange or "")
+
+    def test_single_word_is_not_quoted(self):
+        for name in ["alice", "%users", "EXAMPLE\\alice"]:
+            self.assertEqual(export(name, "s0"), ["login -a -s staff_u -r 's0' %s\n" % name])
+            self.assertEqual(export(name, None), ["login -a -s staff_u %s\n" % name])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

