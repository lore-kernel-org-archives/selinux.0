Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492040;
	b=etpRTvLh1xTPkdm3hOVy2V6/g9Zyxj8Vv120loFXRIeAQOr1AF2Ef3XSc/qCiiSJZOec
	 YrYVPdl3eQyGaquAB7cdtCd3GUdQOFaymXYpTQJZ1Q3mqmZunbmS2f4IgxTOwtHqIkPIl
	 rkKouGoHo6/3tJtBjc0rs/iP5OD/ahvMICR5ufjVWZjH337V5BkDhYCPhaVcdIaLx3ltu
	 0+T6wlihfoozbtkG8fvO/eI91VL57xl+hAoKrB0YeL+0lfsK6hJhdq0LBWO34PAsBtwUz
	 BlC6KssTVMh+5UK2SR/0sfzBQ0fsIVtgeZqM0HRNLsqxjYcv8/0IO55J+FJkd3nHylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VbeBiegr3IrOMz/3sCFR1IFnauhaSxpu8SYl0ZYPszQ=;
	b=RgtYJ7Zjxy87lQ2uIhBm2qoWgesTbXXFbiSMc0fXBtoPf+6rsRUTWcaOKRv5EOJNCD1y
	 otoXfCwVB4fS90pFacE/2CsKoItaEPh5mZUQ353itOXs/C5wJv80JtyvEvbDZanyvlkt/
	 74eIyaXYu+qgkNbfVMneMx53BkhDxtPUXefrgy/vO6jeXb3ySheT4qBR6xK8ehKvC8Vqu
	 TbRoI0mbGvuYzPLZvPvMPFgL4mF7aRzjBeZA7iTLUTZfQZFxTGkxtvERzLd1RFsqiCZ4w
	 fyzpFJqwZBpp/I7x6nRZrMy/8sUColErIeL5/F+ZDQsUuGZlMRNR1F9tzOJO8xJcTDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvxNt1k6;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF475606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF475606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvxNt1k6
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9528b562a48so671716685a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492039; x=1799096839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VbeBiegr3IrOMz/3sCFR1IFnauhaSxpu8SYl0ZYPszQ=;
        b=cvxNt1k6MmDaQXuYZLOlefmS6TRMHsvz1wGLNBxkJw5TzD++E+ex/Yp+LAQggfDcgO
         /P0lTcmAN3hRbZY0ENrZrSpAstBZQFt+Gp1/yidDDA8Am1k7SIFI5lqhB4BJ6+0/Pqle
         nZibt+/uu4QIYct7n5beOcnNU4v0VkpVxDeo1xsgylu86AOX5F3nipYg0EUb2Ak89Upn
         Yh1HzvBn/Ot0BzUbynnqQMTQbRW944JCkF8OMbxja+BI8FViQZsU1kydhaXpWS6bdkcG
         7gZMiJmGrNjKSiXo+AlY8FZYV5ZsyCfhiKrK3E1Tw4e+cC1bC4KmBO0mevF1hgSOY15b
         eNfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492039; x=1799096839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VbeBiegr3IrOMz/3sCFR1IFnauhaSxpu8SYl0ZYPszQ=;
        b=MkLF/E07d8Am9Tsj/zBot+3q+D9pKvVMXTkTYIu4LMwo5qpXux4ZJ3fkYKu9wNSW2t
         bR0+iqsXjjO4n5mMSZXVlzhm/9dK8sp7mQ08sUk5Wgh+JEHztiSuqz+TeO7KCjOVzef0
         XMRBfl6fgoGILklb/gzly0fxRCtD086EjE7lOKNG6T88sdyoTnvH6OmNgaYtXiI/2Zu3
         Pj0LjXfigaJg8SQueUpkDxqoHWtXI5iB5CIqHkQl5hHCVj53ohsVNvzV8Cvx2jIRiHQd
         8jvj/+1Dxpyh9NqKwJi63lYUrd37/7uXlhZGJj4RMjlKM06ZLEgmTi7ia14bhZu1pIHk
         B1Bw==
X-Gm-Message-State: AB4q+uFodh1vRx3pLdZiNdMgoAYJys/wOppc3jYfwe3eO+0k5E4zW9Xt
	LB8BYPdhjYYPD9D6riReEnFC5/BIXIwsmS1ivK5YJk4oaoXBH3G6h2IDib5resYQ
X-Gm-Gg: AZFdTZcOFY5qDoe7Nf2F6Aec5aOheO4ZH2jDYW89ZUcE0GYawrfyJhXR7LEQpmL3GrN
	XlQF0p2Ro60dxRopPkenFcHnHctgZ+9GTWb8Rd4f2LlZRsukhzXP8WJcgjmBvUz+E+kOHh6p965
	4P9GSOtPzvsbmuuURFCKM5HD6eY05cefp9DloDYIY0lDhpfwAb5ecMsdvhTT7g2JNitUX492cdP
	FCdnuiEhqcX2SLfupAnHXQ76WD18yZEuf6MMPibCyQOpj2YAWgNpRTxsTWI4V8XUXaPyjzgU0xp
	9NAmqUeOXsHMAChjns5XBML+nk1m0SQQNtI3LBRRiLaIKA7JhuR+L7TsQsr3cZCt1gPnAuXTsAI
	UvprkVascPtD854UxI2QQO3o18fSYJwE/0Y+dFtV3myQuGv1pjOZvqOxAUKvAQzk68HG5PA5wie
	yIIMWvFE0CW4ZAmJcNImMOh6aJEIjz6SwA1s960Mpj8pI8jZXxdoW2JpE1xHsPQ0103n1SKjb1b
	jugobhBL1HTLWequ9l5Op+flne87K95Sq6jA/b4R2RbdfJ1tvRAthrl7Ggw04X+uFihsG6qecYN
	V8KnAHF1Leki53lLlOKxPQSs7P+NqfT5y284/CrN7ELmDpCeU38PjOhfhewoa5mKKgLnXVRkYW5
	FEi/CGJK8kxUA7I1Hl03XeZ97Zpix9WlSy5r4wEijysDpp3MHmF9I6M/qQb8E0CEHroRUlykVnG
	f9GwGmixulk8F+wzoKOj+3Rm3rkrjN7FeY25xE21DQLhjLXgPN9Lvwqwgx9LUIMazcsjiZUA==
X-Received: by 2002:a05:620a:178f:b0:94d:7587:2d76 with SMTP id af79cd13be357-9562ba32664mr3761460685a.43.1798492038666;
        Mon, 28 Dec 2026 13:07:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:18 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 015/423] sandbox/seunshare: name the directory for /tmp after the UID of the caller
Date: Mon, 28 Dec 2026 15:59:26 -0500
Message-ID: <20261228210648.3758819-15-stephen.smalley.work@gmail.com>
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

seunshare -t creates the directory that it mounts on /tmp of the
sandbox as root, and gives its caller access to it:

    /tmp/.sandbox-<user name>-XXXXXX

The user name comes from the name service, which may serve a name with
a "/" in it, as a directory backend can.  The name is then a path, and
the directory is created wherever that leads.  With the name

    /../../etc/user

and a directory /tmp/.sandbox-, which anyone can make, seunshare
creates /etc/user-XXXXXX, owned by root, with an ACL entry that lets the
caller write to it.

Put the UID of the caller in the name of the directory, not the user
name.

Not changed: seunshare removes the directory when the sandbox ends, and
leaves it where it is when that fails, as when the caller has put
directories more than 128 deep in it.  With this change that directory
is always one in /tmp.

Reported-by: 360AlphaLab
Fixes: 31edb319affb ("policycoreutils: sandbox: rewrite /tmp handling")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                          |   1 +
 sandbox/seunshare.c                       |   8 +-
 sandbox/tests/test_seunshare_user_name.py | 128 ++++++++++++++++++++++
 3 files changed, 136 insertions(+), 1 deletion(-)
 create mode 100644 sandbox/tests/test_seunshare_user_name.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index 56515c07fbc3..2b09f63b460e 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -46,6 +46,7 @@ install: all
 test: seunshare
 	@$(PYTHON) test_sandbox.py -v
 	@$(PYTHON) tests/test_o_path.py -v
+	@$(PYTHON) tests/test_seunshare_user_name.py -v
 	@$(PYTHON) tests/test_empty_name.py -v
 	@$(PYTHON) tests/test_seunshare_ptrace.py -v
 	@$(PYTHON) test_sandboxX.py -v
diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index 3fd06436d551..db06411a998a 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -780,7 +780,13 @@ static char *create_tmpdir(const char *src, struct stat *src_st,
 			goto err;
 	}
 
-	if (asprintf(&tmpdir, "/tmp/.sandbox-%s-XXXXXX", pwd->pw_name) == -1) {
+	/*
+	 * The directory is named after the UID of the caller.  Its name is
+	 * not used: it comes from the name service and need not be a single
+	 * path component.
+	 */
+	if (asprintf(&tmpdir, "/tmp/.sandbox-%u-XXXXXX",
+		     (unsigned int)pwd->pw_uid) == -1) {
 		fprintf(stderr, _("Out of memory\n"));
 		tmpdir = NULL;
 		goto err;
diff --git a/sandbox/tests/test_seunshare_user_name.py b/sandbox/tests/test_seunshare_user_name.py
new file mode 100644
index 000000000000..a3c2e8a47c1a
--- /dev/null
+++ b/sandbox/tests/test_seunshare_user_name.py
@@ -0,0 +1,128 @@
+"""Check where seunshare -t creates the directory that it mounts on /tmp.
+
+seunshare put the name of its caller into the name of that directory.  The
+name comes from the name service and need not be a single path component:
+with a "/" in it, the directory was created wherever the name pointed.
+
+seunshare has to be run by root, so everything here runs as uid 0 of a user
+namespace, with a mount namespace of its own, where /etc/passwd is replaced
+by one that gives uid 0 such a name.
+"""
+import os
+import pwd
+import re
+import subprocess
+import sys
+import unittest
+
+UNSHARE = ["unshare", "--user", "--map-root-user", "--mount",
+           "--pid", "--fork", "--kill-child"]
+HOME = pwd.getpwuid(0).pw_dir
+TOP = "/tmp/seunshare-test"
+TMPDIR = TOP + "/tmp"
+ELSEWHERE = TOP + "/elsewhere"
+PASSWD = TOP + "/passwd"
+RSYNC = TOP + "/rsync"
+# Once the caller has made /tmp/.sandbox-, "/tmp/.sandbox-" followed by this
+# name is a path into ELSEWHERE.
+NAME = "/../seunshare-test/elsewhere/user"
+
+
+def replace_rsync():
+    """Put a program that does nothing in the place of rsync.
+
+    seunshare calls /usr/bin/rsync, which may not be installed.  Return
+    whether the program is in place.
+    """
+    with open(RSYNC, "w") as f:
+        f.write("#!/bin/sh\nexit 0\n")
+    os.chmod(RSYNC, 0o755)
+    if os.path.exists("/usr/bin/rsync"):
+        return subprocess.call(["mount", "--bind", RSYNC,
+                                "/usr/bin/rsync"]) == 0
+    # A /usr/bin with the same programs and this one.  They have to be
+    # outside the directories that the sandbox replaces.
+    if not os.path.isdir("/mnt") or \
+       subprocess.call(["mount", "--rbind", "/usr/bin", "/mnt"]) or \
+       subprocess.call(["mount", "-t", "tmpfs", "-o", "mode=755", "tmpfs",
+                        "/usr/bin"]):
+        return False
+    for name in os.listdir("/mnt"):
+        os.symlink("/mnt/" + name, "/usr/bin/" + name)
+    with open(RSYNC) as f, open("/usr/bin/rsync", "w") as g:
+        g.write(f.read())
+    os.chmod("/usr/bin/rsync", 0o755)
+    return True
+
+
+def seunshare():
+    """Run a command in the sandbox and look at the directories meanwhile.
+
+    Return the exit status, and the entries of /tmp and of ELSEWHERE while
+    the command was running, or None if it did not run.
+    """
+    p = subprocess.Popen(["./seunshare", "-h", HOME, "-t", TMPDIR, "--",
+                          "/bin/sh", "-c", "echo ready; read line"],
+                         stdin=subprocess.PIPE, stdout=subprocess.PIPE,
+                         stderr=subprocess.PIPE, universal_newlines=True)
+    entries = None
+    if p.stdout.readline() == "ready\n":
+        entries = (sorted(os.listdir("/tmp")), os.listdir(ELSEWHERE))
+    p.communicate("\n", timeout=60)
+    return p.returncode, entries
+
+
+class SeunshareUserNameTests(unittest.TestCase):
+    @classmethod
+    def setUpClass(cls):
+        # seunshare refuses directories that its caller does not own
+        if os.stat(HOME).st_uid != 0:
+            subprocess.call(["mount", "-t", "tmpfs", "tmpfs", HOME])
+        if subprocess.call(["mount", "-t", "tmpfs", "-o", "mode=1777",
+                            "tmpfs", "/tmp"]):
+            raise unittest.SkipTest("mount does not work here")
+        os.makedirs(TMPDIR)
+        os.makedirs(ELSEWHERE)
+        if not replace_rsync():
+            raise unittest.SkipTest("mount does not work here")
+        if seunshare()[0]:
+            raise unittest.SkipTest("seunshare does not work here")
+        with open("/etc/passwd") as f:
+            entries = [line.split(":") for line in f]
+        for entry in entries:
+            if len(entry) > 2 and entry[2] == "0":
+                entry[0] = NAME
+        with open(PASSWD, "w") as f:
+            f.write("".join(":".join(entry) for entry in entries))
+        if subprocess.call(["mount", "--bind", PASSWD, "/etc/passwd"]):
+            raise unittest.SkipTest("mount does not work here")
+        if pwd.getpwuid(0).pw_name != NAME:
+            raise unittest.SkipTest("user names are not read from /etc/passwd")
+        # what the caller does to make the name a path
+        os.mkdir("/tmp/.sandbox-")
+
+    def test_directory_in_tmp(self):
+        "Verify that the directory is in /tmp, whatever the user name is"
+        status, entries = seunshare()
+        self.assertIsNotNone(entries)
+        in_tmp, elsewhere = entries
+        self.assertEqual(elsewhere, [])
+        created = [name for name in in_tmp
+                   if name not in (".sandbox-", os.path.basename(TOP))]
+        self.assertEqual(len(created), 1)
+        self.assertTrue(re.match(r"\.sandbox-0-\w{6}$", created[0]), created)
+        self.assertEqual(status, 0)
+        # and it is removed when the sandbox ends
+        self.assertEqual(sorted(os.listdir("/tmp")),
+                         [".sandbox-", os.path.basename(TOP)])
+        self.assertEqual(os.listdir(ELSEWHERE), [])
+
+
+if __name__ == "__main__":
+    if os.getpid() == 1:
+        os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
+        unittest.main()
+    elif subprocess.call(UNSHARE + ["true"]) == 0:
+        os.execvp(UNSHARE[0], UNSHARE + [sys.executable] + sys.argv)
+    else:
+        print("User namespaces are required for this test")
-- 
2.56.1

