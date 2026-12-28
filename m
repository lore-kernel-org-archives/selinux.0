Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492197;
	b=1H5jtP4nQTtk5HJmCmvZuSYwuU6S3arwc3b+6q18X3EL4G4k5flcl3MyVrJLPrLXgkNq
	 6wkFlYh2pjqdR4zFuiDinzde+3fsJF361AKF2xnmth3EXuLpoFPNgSWj1HodaGQKtuCWs
	 w5Ly+8i5+LKStJ9L8ZGEWrAwfwdnnRQ7i8bog9tW0dyLxBNmadKYJqAwM96FeCFXxggtz
	 dl988UNNXVQTlHaHYkU05aU4ys1I153dtOLeNhkyfesAAy92XWOYHWQf9BS4ta+8NJMyC
	 Flvp0n0nv/5aqNVsrdMnNzULByalM0dRLomqM1EIl+ZEJYi8CeUaBd7EoRsRb90EySg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Rrqmk/JzG6FzOxxt3Q3vT5tzwyz17+2ZJBy9iLQ/aE=;
	b=NiPfQkOx6lOsKK+HwMKgISp74YQzJM/EcUuSR46pNggqEeIsAbRiRwBbBobVupXjvGDd
	 FnEncf7i0NsxjnGR+gb2+Xt3xWY53lRz8w0/1XfE972/fvG+y8I4bsOHWqZZ5Xo7dw2ny
	 gAyGOZJP2wQb0NB5I/qIm5VcYq44noYBK57cn7dv5h/89PwTxg2vnnONkI3tVUjeo3mtR
	 Wk2k+s5hr/LdGscf3E62utFrdpPnVSZNzuw4Kcwm6tSWPhqztUvvtOlUFNcRC8xdKhfyl
	 nuU08PGI8tvrBLcd7FsePxcSgcULx2qRKUP3VTh8em2UAHeBsevyBAY2XYHXWoPpqlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPbinicf;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DAD606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DAD606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPbinicf
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-953962ef897so554699685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492196; x=1799096996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Rrqmk/JzG6FzOxxt3Q3vT5tzwyz17+2ZJBy9iLQ/aE=;
        b=bPbinicfD92EiPUyG2gjrrUZdAVKT6HjlGvZvvG6q/OPhJgO3cTjM4H4n7+FIiaXXJ
         3N7HN0XVAMPCAleCsiTTajd7JkxZG5RBzHCV4bjuSL7Y+rmPpTX7er+tfjiC/1d0Euck
         S249z2Ma/WkyJ1A4Z89Z0aQjp3K/vdIsycL1TCu+iYX2dBXu8FPgES/TF+655uVGr4/N
         TLaoMXHnDUQHTbJYDKZMcoAnfRp78yWGuPHAAbA0cyxeTKPige8dl5HXY1b5FK7tuhY/
         IkRqlZdwE0waRMfoHlKlFKstTPWPc2IE1cqmwZsrLYiYenPNpKmtCpjEGtI7dKwo8HYF
         G9pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492196; x=1799096996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Rrqmk/JzG6FzOxxt3Q3vT5tzwyz17+2ZJBy9iLQ/aE=;
        b=SLWXpLVIYCTS+KZnvf0msCXmJOZ9pY8wWCgJIpruHEE2ba7yAxrrxqKRx2IFkvafe/
         BGdd2xawHoFG9CtzQ+tdvGFdTVz4v1MLxgEQY65mbDuZBHqZZyFyuLpvnn/DbywDAN0w
         8mWaNaFNHHz2ymohe7J4h924xKZr04Qd3Q59CkJ/yN/yZcW/QFb9zEi/xmKQHizhPMRm
         LtPfE/w0CHCDnzcigzsG74U+YzmhANiUE802VSnQ1fyl5qBl71LaciNS8n1fXQiuN+zu
         7EN+N19bdgFaju2HHhTY3KxRY/1OJY3RV81kdl57g2ZyTgFlcFYX0p/jvfETxGHdI6Av
         LAxQ==
X-Gm-Message-State: AB4q+uEBDWB2F4+Z2yivmLtzvilYhKwrcDLWKnrPkk15PJDJcSAG3gbB
	Ame4BI00EwLBpDeeybHaoj7Oyb2U1IaybWaZ0vmF6kSI4AU8bloRQ7V46BrGM4Au
X-Gm-Gg: AZFdTZeW0Yo9eqMenPYIaJJqiQPdA1e505Zj9Flp0cy2yj/BCYFSqdn7VSGxM+jt3GJ
	zQYPSzG0K2ldM3Sf43QWGX2OAEKKi65oxOZrC5rrWU5k4ZVpSZDYmu1QfwX6TxihsMFMo8QMTQi
	h8a8qeJXsB4hcCdrNfLCqIWNT6+Pn8Drncv79EGwjzEXWVQpMXgE/UW3UpnCIc6h6Lw0TZlxfNJ
	xgCbFeZ9Bdm972zF2Rw0PbY+pi4Xk9QcZCsHSyBNGARqNPCZBr8Vza1rB37yr0k4/guVfnszpO3
	L/RIQSlay8Mj1RbGvLCGjtDPC97pDqq0RFhtnDzVHBQMiZfWY1nIuofEOsOKr0bvHkvFEQBU3EI
	k8ChCf0ic8HEIdeNFPzcjLsQNEUblnOjtzqmTHbuIzC64mvorMgb3KN94TkAzfF9zMBfZ2GQqt0
	bDXsnzMJ9XoCH0fIz/vncZqGCZcQ0GScW9P9D3ntmG0sy1gjj6iohYVukbBmJH1LOMMSxR6RJXV
	nRGLHWgGqkp3umnuzZ9aHBoWVUtZMJrmmH78afD7g4k9b/PoX1ylnIMfSsR/WV1K/NeUKEoRs6Z
	g5VjOH1xLTme6DqQmWkD1aH1bQA42l/gGIm8k1MzriTew7YpWKvowPknUxM/5JqAhcwvOIwExyA
	8kxzDBR0dhQZUD175iuHYdaHi/3/95FtD2cwYvAFGQuszk4pgq/ZxtVGkakBfbcLpCdBRZcrLRA
	ysvYNxa7LismkeyaCTsJVA3126pqyunViVzJw27u6xP69ltPYMjvpQX4bO4QQyTSrC28KO
X-Received: by 2002:a05:620a:a501:b0:94c:9869:262e with SMTP id af79cd13be357-9562bc24616mr2899577285a.79.1798492196173;
        Mon, 28 Dec 2026 13:09:56 -0800 (PST)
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
Subject: [PATCH 282/423] sepolicy: generate: give the X login roles the default contexts with xdm
Date: Mon, 28 Dec 2026 16:03:53 -0500
Message-ID: <20261228210648.3758819-282-stephen.smalley.work@gmail.com>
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

sepolicy generate and selinux-polgengui write a script that installs
the default contexts of the new login user as contexts/users/NAME_u.
For a desktop login role (--desktop_user) that file has no entry for
system_r:xdm_t, the one that a display manager needs to find a context
for the user.  For a minimal terminal login role (--term_user) it has
that entry.

generate_user_sh() picks the template without the xdm_t entry for
LUSER, the desktop login role, where TUSER, the terminal login role,
is meant.  It has done so since the generator was added.

Test for TUSER, so that the terminal role gets the file without xdm_t
and the X, desktop and administrator roles get the one with it.

Reference: ANT-2026-AL4X3NK6
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                      |  1 +
 python/sepolicy/sepolicy/generate.py          |  2 +-
 .../sepolicy/tests/test_generate_user_sh.py   | 45 +++++++++++++++++++
 3 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 python/sepolicy/tests/test_generate_user_sh.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index d84963748627..196a9761c6f4 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -32,6 +32,7 @@ test:
 	@$(PYTHON) tests/test_generate_ports.py -v
 	@$(PYTHON) tests/test_generate_spec.py -v
 	@$(PYTHON) tests/test_communicate.py -v
+	@$(PYTHON) tests/test_generate_user_sh.py -v
 	@$(PYTHON) tests/test_gui_file_equiv.py -v
 	@$(PYTHON) tests/test_gui_file_chooser.py -v
 	@$(PYTHON) tests/test_gui_format_update.py -v
diff --git a/python/sepolicy/sepolicy/generate.py b/python/sepolicy/sepolicy/generate.py
index 1e96b17b2788..5e728b031bf3 100644
--- a/python/sepolicy/sepolicy/generate.py
+++ b/python/sepolicy/sepolicy/generate.py
@@ -1150,7 +1150,7 @@ allow %s_t %s_t:%s_socket name_%s;
                 tmp = re.sub("TEMPLATETYPE", self.name, script.admin_trans)
                 newsh += re.sub("USER", u, tmp)
 
-        if self.type == LUSER:
+        if self.type == TUSER:
             newsh += re.sub("TEMPLATETYPE", self.name, script.min_login_user_default_context)
         else:
             newsh += re.sub("TEMPLATETYPE", self.name, script.x_login_user_default_context)
diff --git a/python/sepolicy/tests/test_generate_user_sh.py b/python/sepolicy/tests/test_generate_user_sh.py
new file mode 100644
index 000000000000..627f87ca45b8
--- /dev/null
+++ b/python/sepolicy/tests/test_generate_user_sh.py
@@ -0,0 +1,45 @@
+"""Check which contexts/users/NAME_u file sepolicy generate installs for a login role."""
+import os
+import sys
+import unittest
+from unittest import mock
+
+# Test the sepolicy package of this tree, not an installed one
+# Leave no __pycache__ directory behind in the sepolicy package
+sys.dont_write_bytecode = True
+sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
+
+try:
+    from sepolicy import generate
+    skip_reason = None
+except ImportError as e:
+    generate = None
+    skip_reason = "sepolicy can not be imported: %s" % e
+
+
+@unittest.skipIf(skip_reason, skip_reason)
+class GenerateUserShTests(unittest.TestCase):
+
+    def user_sh(self, type):
+        # The default contexts do not depend on the installed policy
+        with mock.patch.object(generate, "get_all_roles", return_value=[]), \
+             mock.patch.object(generate, "get_all_ports", return_value={}):
+            return generate.policy("testrole", type).generate_user_sh()
+
+    def test_terminal_user_default_context(self):
+        "Verify a terminal login role gets no default context for the display manager"
+        sh = self.user_sh(generate.TUSER)
+        self.assertIn("system_r:sshd_t", sh)
+        self.assertIn("system_r:local_login_t", sh)
+        self.assertNotIn("system_r:xdm_t", sh)
+
+    def test_x_user_default_context(self):
+        "Verify X and desktop login roles get a default context for the display manager"
+        for type in (generate.XUSER, generate.LUSER, generate.AUSER):
+            sh = self.user_sh(type)
+            self.assertIn("system_r:sshd_t", sh, generate.poltype[type])
+            self.assertIn("system_r:xdm_t", sh, generate.poltype[type])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

