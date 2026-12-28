Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492150;
	b=H0CWXrt1miezagRj7mRPzeT+bVk85wDeRlyq3kwodyFhN7DlSRF+SsBYxvj4atNEfhdn
	 ySSa+Fkvy9Xmx//y5xCnisbUKxjF3CxwcFIW8+XIkZkCdMltIjIRRy4nSeFUXrROIAJ08
	 0AK0kZkKfPoRKIaIDY3QNg7fIcNGjojZwBqJ8FTNHOBfQvb1RcVhakL8+mpLXDxs2B3bu
	 6I2mAqSfdTfbBcd3RiVDPRBuVb11oSwHO+TqQ4UdVnip2McwKZQ1pA2RLTt6DoSE5hIEl
	 cRfE9ZoSbDeFjQL9KE+NvWJIEvM+dCpCb/uIRLZdAyPZfodgWYC53RymUn2kfVClBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zNePXPFQGhKGJCMMy6DRrsAGhVI75fxutBzxW9u6A4s=;
	b=m/+FPp49QdHY11lPWrD+UINJ0NHd2ay0q2GlVYqhiPetlQobA01CC5VxtspEg2JeesC4
	 ed6zmhj4MQvJwrtiIVoVJ8zqE8aYNgfjGFXHuD5Ip3Mg23VgHNf5hMdVaUleBt3mTZQEO
	 ZIFPdujX20fv20dIk5eDY3o2Gp6A2mQCMtH+rKDOkGL7sBSJp6q7uwkeYs6vfU/jWOhlE
	 J2OTamiHBM9egD+1mNNUoy2cCaB7YqG2Rhd5NCL3cjo2hyeBsbdWP/rXPtOjaIPAv04Iw
	 oLoadbZdi1c282VW46p8xWkxs/EluidcU2n8LO2eO20LEuU/uIAtMl+6kYXN6V4Xhow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtf5htdY;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEB6606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEB6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtf5htdY
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-953020da262so852609885a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492149; x=1799096949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNePXPFQGhKGJCMMy6DRrsAGhVI75fxutBzxW9u6A4s=;
        b=rtf5htdYLW5nMavupN7TOAM4Mu4n2trRkrEC4Zk8/85gmM4C0G4oKKpyq268MqybZ9
         xRbrhS3C+FKfZsSurA5PrN/CLZUYBN4PyASErFhXns0QqPW2GCTHOjzKjFKRpzVuTj1a
         ss8DPmuroqB9ZHDGbAk1aPxzds2xv9BKZOCvs8pfU9ZKIrfFrhhK2DsBDAfHcXQNsvVO
         nCR22/A7Ns5MWYp0OR0CnTaNlQBDeB89pZIIl6n6f6NRTNaFrzHlq6h4ufWrs5uWYSgT
         3I4PFnnLIcifAdfW72wRjDFmBZNS5KUAv4SterP00ITR4BpZTLgusxx6pK01SJPG/PJ0
         2e9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492149; x=1799096949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zNePXPFQGhKGJCMMy6DRrsAGhVI75fxutBzxW9u6A4s=;
        b=tfPJiiqdmneQNjCOwOk9QPNwsVL8ZQBg5muMxbHZwLz9z/7JsSoklsSsf83Du9q/jl
         juPFjKCmI63g4bwdYLxQ21U0Pe3n7jg247zCKxK1FX7PI9UJ9dtBFMwvuErWahLAsaOh
         N35HPX4xnKce5qSnHJ/SN46OmsHmfnvoy0kT5B9zkoXkEarZF+ygR9xbly5Rj9YU4J2u
         XkAjYF5fg6pv6AvqU2DV44TDmpARktsZa+qlh5VHz2DNTBxNFVzoyTGQCzjHQfhJiXi4
         7wSGpw+VmDBIbFJ4wGHjSy0UmGUE1WufQfCuoMd/kjOuJTXU42qGavc9fEW0yWHcVidg
         RESA==
X-Gm-Message-State: AB4q+uHQ8wVmjisySzV+SlB6x44Ot1uSVq1Doi4TIA3h5qHRQkWIzNuM
	fedRu4Ot7MzxXkduFv+uMC1IE0UonXQsbyHAXGJmNFOpCBoPfRxIVRX23OUXreQO
X-Gm-Gg: AZFdTZeb49HlIBfYyqv5bC9DuyPny7DEe0SzvQJXVwuq5HaqYeDm2pDdX1Rq9ebsNAa
	WTjrCGyk2bbrz9zyjhRaAZhSssQNSLbqe/YALDLAkji5grE2N4CbT/8uPuaWzeGdd2l/9pE/XXo
	20nyXjY5zjOLJVC8oWI7CyXSh74MejLL1OSv/LW1TdqbelLeAPdronlogKI9VQiwutzVMbWrbnN
	QxMsESQ9+wKXEmTQn6MuR8JJbV6xh9mWXvjiAP/OfIjPuGWZz4B14HnZxk276kj5LDQzbvb9bza
	mwp4EFKYC5F+2eFA3P4/wjqwNTlOa9fkHunbxDcmpcn+VIYQC7q0lNni0Om1bGlxJD3BNFPYeOj
	90TddDPSWCShurYzZ4q2w6QHU1fuCSVvjcmq7XR1v2nNOPoyOL1SxJZQsZeS7FYzr67D2hes95E
	uBYi2DRImHWgepOKecoKmYtTgDivfKhj8Z1lLqhZdmD889bXfhN/RPH7aoLsnSsRuCL1CCczXX/
	tH9cUtdU7E6SIiclbqkISr58Ghavf1X2PIen44Cym0fB5WzcBrETTISbhmk2RXTJVHxoXlKGRMr
	jWcieyDYx0dpyo0dLiPjzXZ7/x6yyobBoscymWlefwoWOWxm1/y8YjBVv2fYOsJCmU5F7zB67XB
	sKGTV/rUALE/+ARSILWK/czmntVg3mqeEnZkjcFCpkEvrO7I1Y/tExjDGcEtJnlVJXkGBOkzHyg
	QUruDH/efsrSLTAX5gL/fvqWS0ixTL6h5YK9g4QrweWy2N4XWO8IBAG8uJIEtpKrHBkBKz
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr3755260085a.1.1798492149123;
        Mon, 28 Dec 2026 13:09:09 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:08 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 200/423] python: sepolgen-ifgen: read the access of type attributes again
Date: Mon, 28 Dec 2026 16:02:31 -0500
Message-ID: <20261228210648.3758819-200-stephen.smalley.work@gmail.com>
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

With Python 3, sepolgen-ifgen writes no access that an interface grants
by adding its argument to a type attribute.  The interface_info file is
the same as with --no_attrs, there is no message, and the exit status
is 0.  For

    interface(`test_attr_domain',`
        gen_require(`
            attribute test_attr;
        ')
        typeattribute $1 test_attr;
    ')

and a policy that allows test_attr to read var_t files, the entry is

    [InterfaceVector test_attr_domain ]

and audit2allow -R never suggests the interface.

get_attrs() reads what sepolgen-ifgen-attr-helper writes through a
temporary file that is open in binary mode, and AttributeSet.from_file()
compares the first character of each line with "[", which no element of
a bytes object equals.  Open the file in text mode.

With the attributes read, from_interface() adds a shallow copy of each
access vector of the attribute to the interface.  The copy shares the
set of permissions with the attribute, so that a permission which is
added to the vector of one interface later, as for a call of another
interface, shows up in every interface that uses the attribute.  Give
the copy a set of its own.

Reference: ANT-2026-LBAYCYG3
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/audit2allow/Makefile                |  1 +
 python/audit2allow/sepolgen-ifgen          |  2 +-
 python/audit2allow/test_dummy_policy.cil   |  6 ++
 python/audit2allow/test_sepolgen_ifgen.py  | 50 +++++++++++++++++
 python/sepolgen/src/sepolgen/interfaces.py |  2 +
 python/sepolgen/tests/run-tests.py         |  1 +
 python/sepolgen/tests/test_attributes.py   | 64 ++++++++++++++++++++++
 7 files changed, 125 insertions(+), 1 deletion(-)
 create mode 100644 python/audit2allow/test_sepolgen_ifgen.py
 create mode 100644 python/sepolgen/tests/test_attributes.py

diff --git a/python/audit2allow/Makefile b/python/audit2allow/Makefile
index a3986d77eae4..7f7fedcb9879 100644
--- a/python/audit2allow/Makefile
+++ b/python/audit2allow/Makefile
@@ -29,6 +29,7 @@ audit2why:
 test: all test_dummy_policy
 	@$(PYTHON) test_audit2allow.py -v
 	@$(PYTHON) tests/test_policy_hint.py -v
+	@$(PYTHON) test_sepolgen_ifgen.py -v
 
 test_dummy_policy: test_dummy_policy.cil
 	$(SECILC) -o $@ -f /dev/null $<
diff --git a/python/audit2allow/sepolgen-ifgen b/python/audit2allow/sepolgen-ifgen
index f2cc0c32f2b0..98616abb2117 100644
--- a/python/audit2allow/sepolgen-ifgen
+++ b/python/audit2allow/sepolgen-ifgen
@@ -66,7 +66,7 @@ def parse_options():
 
 def get_attrs(policy_path, attr_helper):
     try:
-        outfile = tempfile.NamedTemporaryFile()
+        outfile = tempfile.NamedTemporaryFile(mode="w+")
     except IOError as e:
         sys.stderr.write("could not open attribute output file\n")
         return None
diff --git a/python/audit2allow/test_dummy_policy.cil b/python/audit2allow/test_dummy_policy.cil
index 795fedc3e746..e62c80bd1e2a 100644
--- a/python/audit2allow/test_dummy_policy.cil
+++ b/python/audit2allow/test_dummy_policy.cil
@@ -73,3 +73,9 @@
 
 ; The policy compiler requires at least one rule
 (allow kernel_t default_t (file (open read write)))
+
+; Define an attribute with access of its own for the sepolgen-ifgen test
+(typeattribute test_attr)
+(typeattributeset test_attr (ftpd_t httpd_t))
+(expandtypeattribute (test_attr) false)
+(allow test_attr var_t (file (getattr read)))
diff --git a/python/audit2allow/test_sepolgen_ifgen.py b/python/audit2allow/test_sepolgen_ifgen.py
new file mode 100644
index 000000000000..412053e8e7a9
--- /dev/null
+++ b/python/audit2allow/test_sepolgen_ifgen.py
@@ -0,0 +1,50 @@
+import unittest
+import os
+import os.path
+import shutil
+import sys
+from tempfile import mkdtemp
+from subprocess import Popen, PIPE
+
+# test_dummy_policy.cil allows the attribute test_attr to read var_t files
+test_interface = """## <summary>Test module.</summary>
+
+interface(`test_attr_domain',`
+    gen_require(`
+        attribute test_attr;
+    ')
+
+    typeattribute $1 test_attr;
+')
+"""
+
+
+class SepolgenIfgenTests(unittest.TestCase):
+
+    def test_attribute_access(self):
+        "Verify sepolgen-ifgen records the access granted through a type attribute"
+        temp_directory = mkdtemp(suffix='sepolgen_ifgen_test')
+        self.addCleanup(shutil.rmtree, temp_directory)
+        headers = os.path.join(temp_directory, 'include')
+        os.mkdir(headers)
+        with open(os.path.join(headers, 'obj_perm_sets.spt'), 'w') as f:
+            f.write("define(`read_file_perms',`{ getattr open read }')\n")
+        with open(os.path.join(headers, 'test.if'), 'w') as f:
+            f.write(test_interface)
+        output_file = os.path.join(temp_directory, 'interface_info')
+        p = Popen([
+            sys.executable, './sepolgen-ifgen', '-p', 'test_dummy_policy', '-o', output_file,
+            '--attr-helper', './sepolgen-ifgen-attr-helper', '-i', headers
+            ], stdout=PIPE)
+        out, err = p.communicate()
+        if err:
+            print(out, err)
+        self.assertEqual(p.returncode, 0)
+        with open(output_file) as f:
+            interface_info = f.read()
+        self.assertIn('[InterfaceVector test_attr_domain $1:source ]\n'
+                      '$1,var_t,file,getattr,read\n', interface_info)
+
+
+if __name__ == "__main__":
+    unittest.main()
diff --git a/python/sepolgen/src/sepolgen/interfaces.py b/python/sepolgen/src/sepolgen/interfaces.py
index eadf3a3cd6b1..5535f6f91e01 100644
--- a/python/sepolgen/src/sepolgen/interfaces.py
+++ b/python/sepolgen/src/sepolgen/interfaces.py
@@ -277,6 +277,8 @@ class InterfaceVector:
                     attr_vec = attributes.attributes[attr]
                     for a in attr_vec.access:
                         av = copy.copy(a)
+                        # Do not share the permission set with the attribute
+                        av.perms = refpolicy.IdSet(a.perms)
                         if av.src_type == attr_vec.name:
                             av.src_type = typeattribute.type
                         if av.tgt_type == attr_vec.name:
diff --git a/python/sepolgen/tests/run-tests.py b/python/sepolgen/tests/run-tests.py
index 6d92e4cc8c06..a87ea7965f9c 100644
--- a/python/sepolgen/tests/run-tests.py
+++ b/python/sepolgen/tests/run-tests.py
@@ -12,6 +12,7 @@ from test_policygen_hint import *
 from test_policygen_xperms import *
 from test_matching import *
 from test_interfaces import *
+from test_attributes import *
 from test_objectmodel import *
 from test_module import *
 from test_shared_perms import *
diff --git a/python/sepolgen/tests/test_attributes.py b/python/sepolgen/tests/test_attributes.py
new file mode 100644
index 000000000000..d20aefae219e
--- /dev/null
+++ b/python/sepolgen/tests/test_attributes.py
@@ -0,0 +1,64 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+import io
+import unittest
+import sepolgen.interfaces as interfaces
+import sepolgen.refparser as refparser
+
+# In the format written by sepolgen-ifgen-attr-helper
+attribute_info = """[Attribute attr]
+attr,bar_t,file,read
+"""
+
+attribute_interfaces = """
+interface(`foo',`
+    gen_require(`
+        attribute attr;
+    ')
+    typeattribute $1 attr;
+    bar($1)
+')
+
+interface(`bar',`
+    gen_require(`
+        type bar_t;
+    ')
+    allow $1 bar_t:file write;
+')
+
+interface(`baz',`
+    gen_require(`
+        attribute attr;
+    ')
+    typeattribute $1 attr;
+')
+"""
+
+def access_list(avs):
+    return sorted(av.to_list() for av in avs)
+
+class TestAttributeSet(unittest.TestCase):
+    def test_from_file(self):
+        attrs = interfaces.AttributeSet()
+        attrs.from_file(io.StringIO(attribute_info))
+
+        self.assertEqual(list(attrs.attributes), ["attr"])
+        self.assertEqual(access_list(attrs.attributes["attr"].access),
+                         [["attr", "bar_t", "file", "read"]])
+
+    def test_typeattribute(self):
+        attrs = interfaces.AttributeSet()
+        attrs.from_file(io.StringIO(attribute_info))
+
+        h = refparser.parse(attribute_interfaces)
+        i = interfaces.InterfaceSet()
+        i.add_headers(h, attributes=attrs)
+
+        # The access of the attribute is part of the interface ...
+        self.assertEqual(access_list(i.interfaces["foo"].access),
+                         [["$1", "bar_t", "file", "read", "write"]])
+        # ... and what the interface adds to it stays in that interface
+        self.assertEqual(access_list(i.interfaces["baz"].access),
+                         [["$1", "bar_t", "file", "read"]])
+        self.assertEqual(access_list(attrs.attributes["attr"].access),
+                         [["attr", "bar_t", "file", "read"]])
-- 
2.56.1

