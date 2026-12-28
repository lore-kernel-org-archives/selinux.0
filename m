Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492122;
	b=uvT7WHVlfDVk9PIDhbUf/Bkj6Be4oZjKuevgMjBdfVDmaHw+LqyMkJ3YCaaGUWDdK6uI
	 s3ZMoJee4+cx3DrkHJk4L7Oq3nlf4C6cFBh1OSDPikCrM/+k7SdvgY56nId9unfwRJlC6
	 Bon0b2cvLutudg1Xe5b6Nd+gWtbSlvk5Y1UWmtl/sGgqkQjrvdPb1A43+tr6MrWfH20iN
	 tB+0mYip1nPBNpWpFB+XyTVy7NeFmlQb1gr9RasDO5kxoM3sTlXmrlWtF2OMVECAIQf3n
	 AH+BoFSL+zg9W12HojKt3s0/vQPecAStLDR1reozM2348BXoEz25Xha8WXVjMYw600A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dN6Y2FPEU+lPUmghUC1Ga2T6Nhv+LLN+dBIfvRV1wco=;
	b=VqJVhVNmyjQkNyoNzheTCGrxIk7vR/kaYWSTV+LBO37/C+wLYar5HTnESIkMY7QAKEl0
	 y/uo8W/Xwnh1wwzzN/ItILNC4tds6+Lly0xsXeksLh5TG5U9AJ7Wdp9oeC7LmM0p0x+cO
	 dbTL/cMTDNR2OBf+vLN1oJ5jjN+Mb1FNKNPo1U99Njyl52g52+/MV4NHIbRt9Y9zsvnCq
	 ojZUtraSPrdfMWphPSvjYyx9GPZwvA8gffRg+Cq4Mrosw0JcJ2OrPTKitIdLIK9RepcO2
	 FGLALQim+ZKI/VDyV9sfNa/0SAyznRTCuthcQk4QxaFv4Em5aIgo7fxtfjvihAwLffw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6EmCqW+;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B716606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B716606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6EmCqW+
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-951589aea94so579465585a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492121; x=1799096921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dN6Y2FPEU+lPUmghUC1Ga2T6Nhv+LLN+dBIfvRV1wco=;
        b=h6EmCqW+89N0ROEsLq5MD0oZkkPqO+BKbk7O/0rwSHEmooftyHX21kJ5OLNP+KTWUr
         gkrBui/4JD2LgNdOFQTDucSXgStsvEbiAbXVF8of4a4XSynnma8GUtrPKNm4lMOCmdei
         7vQNCIevoQ1aXyp6SxMg3jfvxS2EFmWKLxUF09JWn7ubLjCjI6n29fRLFE0/6eUK+LBJ
         IamXJohSJ1CWx1CYPMGJVjERirk7huv/dqSzwQwKy0dQFgus0RYHMKMrnNmkixdImeZC
         GUhQnlxfS0CNx0/EbWGSEGDlgyoLxTaganrYazu7zBE/KjEIJRssyKF3uOyvR7H8+BQv
         pqkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492121; x=1799096921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dN6Y2FPEU+lPUmghUC1Ga2T6Nhv+LLN+dBIfvRV1wco=;
        b=QelQx3kYVzQZ+O/q8HALtYZH3QBK2RYPZB/sAHP+kZLqGchA3bC1SXvBRK23K9AfQ2
         POb0mfdgzfGnkcTQN2EFC2qpkr94YG8EVxrZX5xzzIBQpWxHvlx5YMzjwmnxnrQ9uHmK
         BMqLymoo806Y/4vaEWb94l7mukULPBvHeZaG8v2tSeCkETvwvfRRP+zL90ZuNmtX1O/H
         8om+g4Xr/tzdNNrroAtQVobMAWe5lAT+HMFoQJE/m3fucMWKMNPMbaGKD3NO3gqTVzb6
         YzGXFZcViAnvBeDN8X5uBS1dw+Wmvq45npSUM/RDVGCNNNqaHSkfU9uNiN9hg1IOfJTC
         +vWg==
X-Gm-Message-State: AB4q+uEUge1ZxeDB/Wqky+Jnc6aeGrEtrkgnaWmv8bIJ2sHSLYY3oj1Z
	v5CkRBq+TSNJ4jpcqp1w0tcYf3l3z/u5xWTQrTFnIuy7PVkbetPegp/eTdxquWwz
X-Gm-Gg: AZFdTZfXsmBsDZLTcvx43hNGYoO+vvFK9pduJo5+o3AZ50iQqKdP8PcxlDDZhDbGTy6
	tIeyC8PFqz2GhcVffdHpqv3twmwl1zt/xgmS9o9PPhjASvIsWuSm3Y9KiWfOuFdwwPse9cP1Xc5
	82RR7tPulpoVxkBDpN0QkQnDZtaP1Kat5cyYCwsYjGSQ+2142BrXajBtlWgT0g8HiVBhI3N2WhK
	QQX2SjZZTlHOJzvlAY20t27LvprjQCSbawBoC3tSNsY19QVi4N00/rxbrb+IV0xHpGoJrUIuy2J
	D/oyeKl1v6rciN2IAklcuZc35p6Ozk2u4OhuDxdWyd5ylqpTWjTfIaD6GMRnIDEA0mORkVmCLQ8
	p/2QIb2+koK2kR+8Keob7DJGxbxDD7KhPDjyPSx2U1Bc4NURLGFk+r+/JCGjcaGJSuAQBqcBD/B
	vRDfokQs/LcBUIf3yJUGtF94J+DI+ceenbZD2aGNNjHRFZl3L4CngwJTgU2638RLfl4ynpw5LTu
	qG11RAjBqQcu9H/iPFt9JwuIQXY0+EfXTOHzdkoqai53jbV3hKkiclRD4OTsTEpdXAWxzPXRbBU
	5pF8EUzT6bf2UmFFsikC4XcXyiBp5GPvoajk4ZctsvDOcdtdtnfrY67GIaX4d+4y0Z5wGKDZRHv
	Z/4XOVKiv/b7Si5WglHNGpm2QWttwzUKKyLMApiKKeQpOZag7SYBgdVKhxHqaQwYB7lUjhposJc
	xjpgpXLIZ7uOtjKDhipDjNH5XRmdQpKN7h24MMlK1dUVoV2D8Mc6fz2MuZ7cZ3ikMMGIAe
X-Received: by 2002:a05:620a:4502:b0:964:2580:500 with SMTP id af79cd13be357-964258009ffmr804079885a.79.1798492121025;
        Mon, 28 Dec 2026 13:08:41 -0800 (PST)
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
Subject: [PATCH 152/423] sepolgen: write the allowxperm rules beside an interface call
Date: Mon, 28 Dec 2026 16:01:43 -0500
Message-ID: <20261228210648.3758819-152-stephen.smalley.work@gmail.com>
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

With -R, audit2allow -x prints the module that -R alone prints for
every access that an interface allows:

    -x       allow app_t tty_device_t:chr_file { ioctl open read write };
             allowxperm app_t tty_device_t:chr_file ioctl 0x5401;
    -x -R    term_use_unallocated_ttys(app_t)

Without an allowxperm rule for the types and class, the second module
allows every ioctl command, not only the one that was denied.

The extended permission rules are only made for the access that
matched no interface; the interface call is made from the types and
the class alone.  Write them for the access that an interface call
replaced as well.

Fixes: 42b4a44b748c ("python: add xperms support to audit2allow")
Reference: ANT-2026-INUDC2EN
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolgen/src/sepolgen/policygen.py     |  9 ++
 python/sepolgen/tests/run-tests.py            |  1 +
 .../sepolgen/tests/test_policygen_xperms.py   | 91 +++++++++++++++++++
 3 files changed, 101 insertions(+)
 create mode 100644 python/sepolgen/tests/test_policygen_xperms.py

diff --git a/python/sepolgen/src/sepolgen/policygen.py b/python/sepolgen/src/sepolgen/policygen.py
index 74c79382a171..b004e74035e2 100644
--- a/python/sepolgen/src/sepolgen/policygen.py
+++ b/python/sepolgen/src/sepolgen/policygen.py
@@ -319,6 +319,15 @@ class PolicyGenerator:
             if self.xperms and av.xperms:
                 self.__add_ext_av_rules(av, xperm_ops, comment)
 
+        # An interface call allows every extended permission of the
+        # access that it replaced, so the extended permission rules
+        # are needed for the access that matched an interface as well.
+        if self.xperms and raw_allow is not av_set:
+            raw = set(id(av) for av in raw_allow)
+            for av in av_set:
+                if av.xperms and id(av) not in raw:
+                    self.__add_ext_av_rules(av)
+
     def add_role_types(self, role_type_set):
         for role_type in role_type_set:
             self.module.children.append(role_type)
diff --git a/python/sepolgen/tests/run-tests.py b/python/sepolgen/tests/run-tests.py
index 908a7893f14e..6d92e4cc8c06 100644
--- a/python/sepolgen/tests/run-tests.py
+++ b/python/sepolgen/tests/run-tests.py
@@ -9,6 +9,7 @@ from test_refpolicy import *
 from test_refparser import *
 from test_policygen import *
 from test_policygen_hint import *
+from test_policygen_xperms import *
 from test_matching import *
 from test_interfaces import *
 from test_objectmodel import *
diff --git a/python/sepolgen/tests/test_policygen_xperms.py b/python/sepolgen/tests/test_policygen_xperms.py
new file mode 100644
index 000000000000..5a8480f07133
--- /dev/null
+++ b/python/sepolgen/tests/test_policygen_xperms.py
@@ -0,0 +1,91 @@
+# see file 'COPYING' for use and warranty information
+#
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
+import sepolgen.policygen as policygen
+import sepolgen.access as access
+import sepolgen.interfaces as interfaces
+import sepolgen.refparser as refparser
+import sepolgen.refpolicy as refpolicy
+
+test_interface = """
+interface(`test_rw_files',`
+	gen_require(`
+		type test_tgt_t;
+	')
+
+	allow $1 test_tgt_t:file { ioctl read write };
+')
+"""
+
+class TestPolicyGeneratorXperms(unittest.TestCase):
+    """ Test generating of extended permission AV rules together
+        with reference policy interface calls. """
+    def setUp(self):
+        ifs = interfaces.InterfaceSet()
+        ifs.add_headers(refparser.parse(test_interface))
+
+        self.g = policygen.PolicyGenerator()
+        self.g.set_gen_refpol(ifs)
+
+        # matches test_rw_files
+        av1 = access.AccessVector(["test_src_t", "test_tgt_t", "file", "ioctl", "read"])
+        av1.xperms['ioctl'] = refpolicy.XpermSet()
+        av1.xperms['ioctl'].add(42)
+
+        # matches no interface
+        av2 = access.AccessVector(["test_src_t", "test_other_t", "file", "ioctl"])
+        av2.xperms['ioctl'] = refpolicy.XpermSet()
+        av2.xperms['ioctl'].add(1234)
+
+        self.avs = access.AccessVectorSet()
+        self.avs.add_av(av1)
+        self.avs.add_av(av2)
+
+    def test_ext_av_rules_ifcall(self):
+        """ Test that extended permission AV rules are generated for
+            access that is allowed with an interface call. """
+        self.g.set_gen_xperms(True)
+        self.g.add_access(self.avs)
+        m = self.g.get_module()
+
+        self.assertEqual([x.to_string() for x in m.interface_calls()],
+                         ["test_rw_files(test_src_t)"])
+        self.assertEqual([x.to_string() for x in m.avrules()],
+                         ["allow test_src_t test_other_t:file ioctl;"])
+        self.assertEqual(sorted(x.to_string() for x in m.avextrules()),
+                         ["allowxperm test_src_t test_other_t:file ioctl 0x4d2;",
+                          "allowxperm test_src_t test_tgt_t:file ioctl 0x2a;"])
+
+        # the rules need their types and the class to be required
+        r = list(m.requires())[0]
+        self.assertEqual(r.types, {"test_src_t", "test_tgt_t", "test_other_t"})
+        self.assertEqual(r.obj_classes, {"file": {"ioctl"}})
+
+    def test_no_ext_av_rules_ifcall(self):
+        """ Test that extended permission AV rules are not generated
+            next to an interface call by default. """
+        self.g.add_access(self.avs)
+        m = self.g.get_module()
+
+        self.assertEqual([x.to_string() for x in m.interface_calls()],
+                         ["test_rw_files(test_src_t)"])
+        self.assertEqual([x.to_string() for x in m.avrules()],
+                         ["allow test_src_t test_other_t:file ioctl;"])
+        self.assertEqual(list(m.avextrules()), [])
+
+        r = list(m.requires())[0]
+        self.assertEqual(r.types, {"test_src_t", "test_other_t"})
-- 
2.56.1

