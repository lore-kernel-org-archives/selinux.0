Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492120;
	b=1Dx/ciudwrnkz0dbuflkV1ICLsQBs8twgiAurnszL1XBnqVnW05nGU/pqX10x0gltUCf
	 TW0SlcDogr1MIQwKc0jW86+DYngOQ3hfdNCRCepBYFE1om/eHMbfRmYljs2/T0mPZ57fs
	 EE/hE1z1fpcKOWDs1SmC0sYs/5uX5GgXVx+WdZ6TEvEO9qdCoLLNuVmVYqF7RuQomA24f
	 CtwQyqHVLHF+C3dbgMIll+slt7iUp5V1ssg5SeKzHmlBXsubOjAB+WxXzluvtYvcGm7y1
	 AfzJ5iB1HJ8V23PVBEAnZ0ezEcFdbWR9XLK7gfS+1rH1ekfAJfvN5hycoYPRwFCxuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TrX10KKhOLVb743BhTtmU0z9LaJz2xlkH2fbFTpacBE=;
	b=EP+9tP4bq0qQ0wu8oMfn1ggw4c+PV8jQPj3b2JpLY0ef/S/Rvil8sisIHkElFezv5Bxx
	 Kd+SSRpZZ5F7M4pCPvw+Q5+o30EB1us1DAXKfJDNXBhKXpgv0u0J4rX8K8Ca6c2UHrBD0
	 lvl5+/M3gx/Hd4QVLuRJa0dzMTbkGjv6bkE36V36Ai4htorwDXqUeivZ4ewZUVLmIYzoD
	 BXaQOcTn7fvlGt6yuL7GQqPu048tvs6ZeqmBiX+yYj+7haE5712FxKRaNxmpUJitIV7G6
	 SiQ0BVF9u7ZBEKmuMsv9DpZEcSe94bbY2qGrc8YHhylRP4/Na3G3kR8ZDUP5elc2IhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0fHWEs+;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01D6606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01D6606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0fHWEs+
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94b0361b7cfso551648685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492119; x=1799096919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TrX10KKhOLVb743BhTtmU0z9LaJz2xlkH2fbFTpacBE=;
        b=W0fHWEs+MSRBOX9WQ+4bqMNCvhxqCpwsmgTBA9ndeFJElgP3ecVp5PZ4aVrN7rw8B7
         VHCN6R/7c6gHmQVaOO48y3sEdepVBVmhznedZgztrhUebnKKWXLpCpHzjeTtyrCc0fjq
         2FsiNQqPCYOzsq0KHFkVuO+cHEZYbD4ArsbUYwxFOUNxFieKECy4mG6ak85n2AipsLsH
         RPIXMwBjNqb8iYDtrwgWYlBEn02Wy0qBhMarvCfFLlTGksk9hZfnDatELSjP37uo5A6j
         TvLtciREG4OohpjtohATvcnVVFeI/7HEDSh7NihP2cGAzB0z9C/5S/G5U52MDwX4RIQ7
         G+pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492119; x=1799096919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TrX10KKhOLVb743BhTtmU0z9LaJz2xlkH2fbFTpacBE=;
        b=swJhlscYFOcTUXUkfVxe4h02GgrlNzbPCIWD5VQic1R4jn2sBG2NE+YUI7D5GpAe2I
         Y/+WsLPfUKT1/3jzhEdZIKy1o00o3VaHJJesbjycwJIg1lwbQGIjNeWwtGqsxyR8F0GO
         ypy65xyyKGlvUgF2hZB5X5EwGBU+PlNBtT4ADtrBWw0781NoI90CZ7sW4oKQaRnrk6LH
         xO0gHcO6jHj4XuME3CMt+/Zr8WPO9uun6JnYCcHA8flLVcTAQolrdV9wc222DOsrJNSE
         OxqBQZqSihWx7Sdab//EtKssvyjVvC8ps+GSVd9ymYLqCIwSURFPTKxDB/LQgizBfJfw
         ZE5w==
X-Gm-Message-State: AB4q+uF2wU+MklsN2I7JE+cqaxnlsFeqg0KnWvlMa+5Y7pN48rHa8LQe
	BtTt0IGE/p0NId5u57wRZMrun7gl17OwKF5chJPkJ5c5I/FzU+Jtk4wu35sPlVZW
X-Gm-Gg: AZFdTZePZzpWY96fQyjJzZNpaXqY51S/lydBO0eVumMC90igb13SlXbkvJFfD/f63O3
	FM3Fr3h1kK5KnOqzgheke4oo8izeC3oNqe02TlXActMhNlxcx2sCxsAXa0h5isqM3kmm7MmC52L
	o1K2m21s/SehFgJvnndle3VzCdFMI+G2X8vCymHME56tMWpmHXlTQM5ytc9j5KJ38M60+wCaGP/
	KnrQhqrPwoNoISLzlDHwzIittjJCEQ3JRqHYGa3KavdufZVbGC9ZejAxm1wMyl8PDTiZrTLE9jx
	UurNdYIkIJ/K2mOPbzaN2bsO+glpmHYdlO5V3SJE3sQFMNEYVnrSXa36UXsvt0rUYXIu24andzK
	unADn7pZg7Jco5W2O51XyvluqW/hOnCkqA0Fi5pY1E6KOWZ0ioo0m7hctZf/a489Nqx0kLC8kuJ
	Hzn8GDqDlLav3xdpZpFqT8d3BcOqPA0pHP7QgLuSdkS+GOGpdrNELIP6wt48rqBNZI3vAfp8nca
	BlhsQOjBtSo7/du2MDUNpBH8+bNCkjS+plHZG/bhiyBh/McrY6oPt+J+oO6ZoOFIfBKuVyXyVkR
	eiHbsbVH9mPoxendktzptvqZVhKxZBmjG0c/mFwLAFSwi/pvqR6VfpTIeUrhcfCUqY/E9ydCAhm
	pWtr2IaFbv5ess8MzUugK7iR3KE8Vxk28JuhbSqlpR6jRp0sOWmJRO2ztgGodjhK/EA+QU/aBLS
	/uGWUBpi8/GUJUjQNA4QAf2v3hmPMZ2+WAI8zy3lFTPSzyGd733NwxgndYB3OwBYwP8CNN
X-Received: by 2002:a05:620a:1714:b0:94e:54ca:277d with SMTP id af79cd13be357-9562a6c5babmr4020771685a.16.1798492118821;
        Mon, 28 Dec 2026 13:08:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 148/423] sepolgen: write the extended permission rule for ioctl command 0
Date: Mon, 28 Dec 2026 16:01:39 -0500
Message-ID: <20261228210648.3758819-148-stephen.smalley.work@gmail.com>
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

For a denial of the ioctl command 0,

    avc:  denied  { ioctl } for ... ioctlcmd=0x0 ...

audit2allow -x writes the rule

    allow unconfined_t test_file_t:file ioctl;

without an allowxperm rule, as for a denial that has no ioctlcmd
field: the rule allows every ioctl command, where the same denial with
another command gives a rule for that command only.  Together with
denials of other commands, command 0 is left out of the allowxperm
rule.

The parsed command is tested for being true, and 0 is not.  Test
whether the message had the field.

Reference: ANT-2026-I3NS0MJT
Fixes: 42b4a44b748c ("python: add xperms support to audit2allow")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolgen/src/sepolgen/audit.py      |  2 +-
 python/sepolgen/tests/run-tests.py         |  1 +
 python/sepolgen/tests/test_audit_xperms.py | 91 ++++++++++++++++++++++
 3 files changed, 93 insertions(+), 1 deletion(-)
 create mode 100644 python/sepolgen/tests/test_audit_xperms.py

diff --git a/python/sepolgen/src/sepolgen/audit.py b/python/sepolgen/src/sepolgen/audit.py
index b7e280037278..f29206e65982 100644
--- a/python/sepolgen/src/sepolgen/audit.py
+++ b/python/sepolgen/src/sepolgen/audit.py
@@ -561,7 +561,7 @@ class AuditParser:
                 av.data = avc.data
                 av.type = avc.type
 
-                if avc.ioctlcmd:
+                if avc.ioctlcmd is not None:
                     xperm_set = refpolicy.XpermSet()
                     xperm_set.add(avc.ioctlcmd)
                     av.xperms["ioctl"] = xperm_set
diff --git a/python/sepolgen/tests/run-tests.py b/python/sepolgen/tests/run-tests.py
index cc8dddf027be..88a3835f294e 100644
--- a/python/sepolgen/tests/run-tests.py
+++ b/python/sepolgen/tests/run-tests.py
@@ -4,6 +4,7 @@ import sys
 sys.path.insert(0, "../src/.")
 from test_access import *
 from test_audit import *
+from test_audit_xperms import *
 from test_refpolicy import *
 from test_refparser import *
 from test_policygen import *
diff --git a/python/sepolgen/tests/test_audit_xperms.py b/python/sepolgen/tests/test_audit_xperms.py
new file mode 100644
index 000000000000..31c94d65c43c
--- /dev/null
+++ b/python/sepolgen/tests/test_audit_xperms.py
@@ -0,0 +1,91 @@
+# This program is free software; you can redistribute it and/or
+# modify it under the terms of the GNU General Public License as
+# published by the Free Software Foundation; version 2 only
+#
+# This program is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY; without even the implied warranty of
+# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+# GNU General Public License for more details.
+#
+# You should have received a copy of the GNU General Public License
+# along with this program; if not, write to the Free Software
+# Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA
+#
+
+import unittest
+import sepolgen.audit
+import sepolgen.policygen
+import sepolgen.refpolicy
+
+# ioctl() request 0 is a valid command number, it must not be handled as
+# if the AVC message had no ioctlcmd field
+xperms_zero = """type=AVC msg=audit(1516626657.910:4461): avc:  denied  { ioctl } for  pid=4310 comm="test" path="/root/test" ino=8619937 ioctlcmd=0x0 scontext=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 tcontext=unconfined_u:object_r:test_file_t:s0 tclass=file permissive=0
+"""
+xperms_zero_mixed = """type=AVC msg=audit(1516626657.910:4461): avc:  denied  { ioctl } for  pid=4310 comm="test" path="/root/test" ino=8619937 ioctlcmd=0x0 scontext=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 tcontext=unconfined_u:object_r:test_file_t:s0 tclass=file permissive=0
+type=AVC msg=audit(1516626657.910:4461): avc:  denied  { ioctl } for  pid=4310 comm="test" path="/root/test" ino=8619937 ioctlcmd=0x42 scontext=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 tcontext=unconfined_u:object_r:test_file_t:s0 tclass=file permissive=0
+"""
+xperms_none = """type=AVC msg=audit(1516626657.910:4461): avc:  denied  { ioctl } for  pid=4310 comm="test" path="/root/test" ino=8619937 scontext=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 tcontext=unconfined_u:object_r:test_file_t:s0 tclass=file permissive=0
+"""
+
+class TestAuditParserXpermsZero(unittest.TestCase):
+    def test_parse_ioctlcmd_zero(self):
+        """ Test that the ioctlcmd field is parsed when its value is 0. """
+        a = sepolgen.audit.AuditParser()
+        a.parse_string(xperms_zero)
+        self.assertEqual(len(a.avc_msgs), 1)
+        self.assertEqual(a.avc_msgs[0].ioctlcmd, 0)
+
+    def test_to_access_ioctlcmd_zero(self):
+        """ Test that the ioctl command 0 is stored in the extended
+            permissions of the generated access vector. """
+        a = sepolgen.audit.AuditParser()
+        a.parse_string(xperms_zero)
+        av_set = a.to_access()
+
+        self.assertEqual(len(av_set), 1)
+        av_list = list(av_set)
+        self.assertEqual(list(av_list[0].xperms), ["ioctl"])
+        self.assertEqual(av_list[0].xperms["ioctl"].ranges, [(0,0)])
+
+    def test_to_access_ioctlcmd_zero_mixed(self):
+        """ Test that the ioctl command 0 is merged with the other denied
+            ioctl commands. """
+        a = sepolgen.audit.AuditParser()
+        a.parse_string(xperms_zero_mixed)
+        av_set = a.to_access()
+
+        self.assertEqual(len(av_set), 1)
+        av_list = list(av_set)
+        self.assertEqual(list(av_list[0].xperms), ["ioctl"])
+        self.assertEqual(av_list[0].xperms["ioctl"].ranges, [(0,0), (66,66)])
+
+    def test_to_access_without_ioctlcmd(self):
+        """ Test that no extended permissions are generated from an AVC
+            message without the ioctlcmd field. """
+        a = sepolgen.audit.AuditParser()
+        a.parse_string(xperms_none)
+        av_set = a.to_access()
+
+        self.assertEqual(len(av_set), 1)
+        av_list = list(av_set)
+        self.assertEqual(av_list[0].xperms, {})
+
+class TestGenerationXpermsZero(unittest.TestCase):
+    def test_ext_av_rule_ioctlcmd_zero(self):
+        """ Test that the allow rule generated from a denial of the ioctl
+            command 0 comes with its extended permission AV rule. """
+        a = sepolgen.audit.AuditParser()
+        a.parse_string(xperms_zero)
+
+        g = sepolgen.policygen.PolicyGenerator()
+        g.set_gen_xperms(True)
+        g.add_access(a.to_access())
+
+        self.assertEqual(len(g.module.children), 2)
+        av_rule, av_ext_rule = g.module.children
+        self.assertIsInstance(av_rule, sepolgen.refpolicy.AVRule)
+        self.assertEqual(av_rule.to_string(),
+            "allow unconfined_t test_file_t:file ioctl;")
+        self.assertIsInstance(av_ext_rule, sepolgen.refpolicy.AVExtRule)
+        self.assertEqual(av_ext_rule.to_string(),
+            "allowxperm unconfined_t test_file_t:file ioctl 0x0;")
-- 
2.56.1

