Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492121;
	b=p+96WzFNtvGTV7xpzFLLVyAIQtdgxd/3DtnMRM2OacVERe+WcufZ9tnOojLXnhkHIdHg
	 UGfsYA2mEMshfJeOiQGNR0nRf+DE7E2ExzilG0vz1OwAqCq7Lyc570szD+V5CLc0Y57R2
	 7qK105WF/mHxa3dMgbZwMbR2iwKWl7+bej5Kvhv0Vsn0mr1mLo7unRzW+f2CRLrLFbKTD
	 itz5I6ctLetz+nJI8PBaaM49DtM6JsUJP1QY98PoEsfdmmu0c44hGc/3+MEDwAFQ2EVkP
	 ODG0+MX0zXWzG904+/7wKDUyP8enT0U3t/HM5nvnIJzThkP2spLyv/v7rNpAchTXsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Ic00N9ZLmLA8yCToPk2yjCVBxUgWGVMhDA8Rmg+NvI=;
	b=f7EPhtYhWrfR/P6Wvfjvifl8Fjn6i8dxKCP3tjBBm5ZLD1l6QCbh6cE/bYnjhkk7Lauk
	 eRF6X8P5GR3MBxHnPvMqDPU/RbX6iWhKFcdevzCjM0+4zLcQ8P5+QkjzU+avN2okXSmLu
	 PnPqPJ0r1/m8/72j4xy87NMpPj5y5g7sxCsQJ9zg3FzFV+0WIerabGON15+PpgQ++Ga98
	 EJmcPDwxZc53JnRZ8tbCVfGu2xE/SgtmGnbmOfhefRpPnGqvXKzGleLiKGsOlAQtFlDXT
	 dOP2H/3MF8g+HUjKbRp43HOe1MGz/fodl2MpykR9ATvCuI863tyL+09kcIOHoueT4bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="04oN/Oin";
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA44606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA44606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04oN/Oin
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-954596b8e8cso609943185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492120; x=1799096920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Ic00N9ZLmLA8yCToPk2yjCVBxUgWGVMhDA8Rmg+NvI=;
        b=04oN/OinFg3cepGTqemeX55QQwYDEZVyMGJ+XIPViMBKRXi4NKI+1IOwvsZ0/vlQuS
         8rheI08jHDpquX+G9G4VmSD6u/cDdIuF+p5u59M8VIIzk5EA3vA9RF2UShSo4U922J7D
         Jc/3up2nXyKNVjYRimdiooZdRu2Zd2cS00voAF8uVgdpKFNhni2HX72iZq13kjlFobaP
         IXoG0Smowg4fKWHotExloz10T6rjfHc/vKYFBLYKtgI4u0CdI6TvxDpnNY6SK3QfzmPE
         gxcrQ80TK1kbFZQgY9sCmLKk93KoNE+w9Kpu61Wq402wkoUKi/UEs0jZPh14hvrRLubj
         8JRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492120; x=1799096920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Ic00N9ZLmLA8yCToPk2yjCVBxUgWGVMhDA8Rmg+NvI=;
        b=uP1EMrTunTLqCao3nxQN0W38h9v8O4p+K34Q4GJ8fMHPAS9mIVv/4+TalWPR1KhTCT
         sjMVBUxvLfEsQvT6jrSdAMyxzV7GXZIlY44z1OXgFbtYZ26zdHm8/on6CSAzwhBMhyWY
         948opCkJsGnG6cP5L23D70H6DjC+QltLZPn3ObHrgVSbj1ocl9n9NaaD6ApKMTgM4U6V
         Yc6qFRwxJJ53F0nedC30pFAUckQZaWm16cp3gsXoyo2xl/EPtfNccBwbWC4qS+E2etew
         xVevQpPsaV9S+n8/PPlMxakBVSxN/qLkGaJcf5/fWwBkNAXST22Q4sffxHZ7Z+RScviI
         h2UQ==
X-Gm-Message-State: AB4q+uEaqFbsGV5iSXWEgyQnD8ZUr6QOMrCBGdPbffcJRkreKTW/0n/P
	vyQ+RgvqYHhDHupj+LgwzRLh31qmCo46pumR4jUjmDsZjIjtfEr9gDykol/4lkJF
X-Gm-Gg: AZFdTZemUF30WYRcGZkeb0ZlcfgvGWrQ98XsyKdXbmuOMgbFWcIb5dSSuxXNnSL5krC
	WhNLSrvcCYe5VLRpcfOmlYjU1lKDldzJFKzk19nydCV5NIbbQdt6otZDg/gQ5iD12d64VuNaQvG
	/G99eIM6+d2DkBF6e/SiTFZXzX9O8Jrbj86AeqKTKHCYha/0MkdPENrGcbVmdOETmPvZlA1AcHP
	nRivJ1IluwHN8ShkTLRsr1NpC8l+81FyHrkR7FxoOIcVC4t4Dk+OLnEZZJCH5xuZnCK9KMrZ52b
	CsmjnF0gdz2XH2O8oz+UCfa3KPkIw89//Slplu29lXuyLDAW84FerPFE7hDBVX4HmqJj2d4ohAU
	QPwUacFK14+sh0MpLDpj5bVA1nzsd3fqNMnhn2cS2fhbglZ5WnFC//RVxWzHmG4c7NQBkErmIfZ
	Kwto6+KpLBTv/dlLcVkI/7PSzcyim5iuKjasTEFc3jV0OJbX3IriFDHhsSDIbPB/SjSQE9LMJem
	4PGiIp/ORXxec9NsOzsUux9QilKrADUqeI0QisU/25ThruitxcA5bbZzTQ7H/9B8qqCGAc3MwcI
	SyXsvytfkvdvuDNW7clube4ogDtlMRUW4DKZ6blrIPNrM1eqBmnrQZgFURNgd2LZQ6FRgZY9opg
	u5URm3/ZQ2UZbTzfUjVftm8soo+5R3r/1hKuL7cIeccOJQ+RTe+Pvu6gUEgblbYXxkw/jIzUwYk
	uVxCs+yjiZ/6+Nf1FL4a2AKkDIjAUv5Eb9+K2sahugnUuhaRzpg2SlmV30+Mm25AaNMFWy
X-Received: by 2002:a05:620a:408c:b0:949:7bf4:3b47 with SMTP id af79cd13be357-9562c0042c5mr3884854785a.27.1798492120506;
        Mon, 28 Dec 2026 13:08:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 151/423] sepolgen: do not share the permissions of a stored access vector
Date: Mon, 28 Dec 2026 16:01:42 -0500
Message-ID: <20261228210648.3758819-151-stephen.smalley.work@gmail.com>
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

sepolgen-ifgen records permissions that an interface does not give
when the interface passes a list of types to one macro and gives one
of them more with another:

    read_files_pattern($1, { app_conf_t app_spool_t }, ...)
    write_files_pattern($1, app_spool_t, app_spool_t)

The write permission is recorded for app_conf_t as well, and
audit2allow -R then suggests the interface for a denied write to
app_conf_t, which it does not allow.

The access vectors for the types of the list are made with one
permission set, and AccessVectorSet.add_av() stores the first vector
for a type and class as it is.  A later addition for one of the types
is merged into that set and so reaches the others.

Copy the permissions when a vector is first stored.

Fixes: 42b4a44b748c ("python: add xperms support to audit2allow")
Reference: ANT-2026-H8CS0X5E
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolgen/src/sepolgen/access.py     |   3 +
 python/sepolgen/tests/run-tests.py         |   1 +
 python/sepolgen/tests/test_shared_perms.py | 124 +++++++++++++++++++++
 3 files changed, 128 insertions(+)
 create mode 100644 python/sepolgen/tests/test_shared_perms.py

diff --git a/python/sepolgen/src/sepolgen/access.py b/python/sepolgen/src/sepolgen/access.py
index be21751d31af..cdb68cf70d4c 100644
--- a/python/sepolgen/src/sepolgen/access.py
+++ b/python/sepolgen/src/sepolgen/access.py
@@ -294,6 +294,9 @@ class AccessVectorSet:
         if (av.obj_class, av.type) in cls:
             cls[av.obj_class, av.type].merge(av)
         else:
+            # Later additions are merged into this access vector, so it
+            # must not share its permissions with the caller.
+            av.perms = refpolicy.IdSet(av.perms)
             cls[av.obj_class, av.type] = av
 
         if audit_msg:
diff --git a/python/sepolgen/tests/run-tests.py b/python/sepolgen/tests/run-tests.py
index 88a3835f294e..908a7893f14e 100644
--- a/python/sepolgen/tests/run-tests.py
+++ b/python/sepolgen/tests/run-tests.py
@@ -13,6 +13,7 @@ from test_matching import *
 from test_interfaces import *
 from test_objectmodel import *
 from test_module import *
+from test_shared_perms import *
 from test_conditional import *
 
 if __name__ == "__main__":
diff --git a/python/sepolgen/tests/test_shared_perms.py b/python/sepolgen/tests/test_shared_perms.py
new file mode 100644
index 000000000000..1ff1618b6051
--- /dev/null
+++ b/python/sepolgen/tests/test_shared_perms.py
@@ -0,0 +1,124 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Regression tests: an AccessVectorSet merges later additions into the
+# access vectors it stores, so a stored access vector must never share
+# its permission set with the caller or with another access vector.
+
+import unittest
+import sepolgen.access as access
+import sepolgen.interfaces as interfaces
+import sepolgen.refparser as refparser
+import sepolgen.refpolicy as refpolicy
+
+set_arg_example = """
+interface(`read_pattern',`
+	allow $1 $2:file read;
+')
+
+interface(`write_pattern',`
+	allow $1 $2:file write;
+')
+
+interface(`client',`
+	gen_require(`
+		type conf_t, spool_t;
+	')
+	read_pattern($1, { conf_t spool_t })
+	write_pattern($1, spool_t)
+')
+
+interface(`client_no_set',`
+	gen_require(`
+		type conf_t, spool_t;
+	')
+	read_pattern($1, conf_t)
+	read_pattern($1, spool_t)
+	write_pattern($1, spool_t)
+')
+"""
+
+attribute_example = """
+interface(`write_bar',`
+	gen_require(`
+		type bar_t;
+	')
+	allow $1 bar_t:file write;
+')
+
+interface(`attr_only',`
+	gen_require(`
+		attribute foo_attr;
+	')
+	typeattribute $1 foo_attr;
+')
+
+interface(`attr_write',`
+	gen_require(`
+		attribute foo_attr;
+	')
+	typeattribute $1 foo_attr;
+	write_bar($1)
+')
+"""
+
+class TestAccessVectorSetSharedPerms(unittest.TestCase):
+    def test_add(self):
+        """Permissions passed to add() are not shared between access vectors"""
+        perms = refpolicy.IdSet(["read"])
+        avs = access.AccessVectorSet()
+        avs.add("$1", "conf_t", "file", perms)
+        avs.add("$1", "spool_t", "file", perms)
+        avs.add("$1", "spool_t", "file", refpolicy.IdSet(["write"]))
+
+        self.assertEqual(sorted(avs.to_list()),
+                         [["$1", "conf_t", "file", "read"],
+                          ["$1", "spool_t", "file", "read", "write"]])
+        self.assertEqual(perms, refpolicy.IdSet(["read"]))
+
+    def test_add_av(self):
+        """Permissions of an access vector passed to add_av() are not shared"""
+        perms = refpolicy.IdSet(["read"])
+        avs = access.AccessVectorSet()
+        for tgt_type in ("conf_t", "spool_t"):
+            av = access.AccessVector()
+            av.src_type = "$1"
+            av.tgt_type = tgt_type
+            av.obj_class = "file"
+            av.perms = perms
+            avs.add_av(av)
+        avs.add_av(access.AccessVector(["$1", "spool_t", "file", "write"]))
+
+        self.assertEqual(sorted(avs.to_list()),
+                         [["$1", "conf_t", "file", "read"],
+                          ["$1", "spool_t", "file", "read", "write"]])
+        self.assertEqual(perms, refpolicy.IdSet(["read"]))
+
+class TestInterfaceSetSharedPerms(unittest.TestCase):
+    def test_expansion_set_arg(self):
+        """Access added for one type of a set argument stays with that type"""
+        h = refparser.parse(set_arg_example)
+        i = interfaces.InterfaceSet()
+        i.add_headers(h)
+
+        expected = [["$1", "conf_t", "file", "read"],
+                    ["$1", "spool_t", "file", "read", "write"]]
+        self.assertEqual(sorted(i.interfaces["client_no_set"].access.to_list()),
+                         expected)
+        self.assertEqual(sorted(i.interfaces["client"].access.to_list()),
+                         expected)
+
+    def test_expansion_attribute(self):
+        """Access added to an interface stays out of the attributes it uses"""
+        attrs = interfaces.AttributeSet()
+        attrs.from_file(["[Attribute foo_attr]\n",
+                         "foo_attr,bar_t,file,read\n"])
+        h = refparser.parse(attribute_example)
+        i = interfaces.InterfaceSet()
+        i.add_headers(h, attributes=attrs)
+
+        self.assertEqual(i.interfaces["attr_write"].access.to_list(),
+                         [["$1", "bar_t", "file", "read", "write"]])
+        self.assertEqual(i.interfaces["attr_only"].access.to_list(),
+                         [["$1", "bar_t", "file", "read"]])
+        self.assertEqual(attrs.attributes["foo_attr"].access.to_list(),
+                         [["foo_attr", "bar_t", "file", "read"]])
-- 
2.56.1

