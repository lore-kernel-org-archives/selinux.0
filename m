Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492193;
	b=L9a5FBbrNm7SQHxphoM+k1pc4AKwaF9p5Hw7I3iXjiqnBwPCfvX2AAet5ekIZHRtcrZ4
	 MPtpjl20JJ5Q+pD3xci/YnyahwuP8/qPa6yS+7+9tMc2dNbI9XRAxQMuDBF91to08nr+G
	 wjjT5+oDk28uCctXUe4L8ni94ygAH+/DCNt72Klt6zwU73nJ7uodDg1JR1MRwhQQtLQH9
	 LjYAJO/Cs4db84r7vMFD5llOIDVbmjJ7ksOrXN0NZDFsWIZv5Lzl0rZ/iKssSrKQlfbrr
	 py9nBtYdF+yyHwBD6v8R3gH6Of+pRmC+XIelLmHIIJ5agC9carRiMDIMuvJK3pUuxtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V0JIF1bcBQKN2RvRxVeHa+Xf+8DavorSmt4C0xe671Q=;
	b=KggmljPnEBJh6QbkydfXfbRN30uBA7ysSKgOnARHwHZsTYHST70sB1ordE4BrcWYsjkZ
	 doP/evXYLVBpbfRLWz8PD6iGrugNXH3IviWU97xgLyLV1NrlhIeDE3CIx1LMQlNPTJVeg
	 40ENuRj+7XkjUwQmWkVF8oy0cUYhsPwUV91VvBwTyBC4ioB2xn6N3bJ5UY2G5HBTfg3Vv
	 4eOw0Oud7M3mDCp6xJ+QrU7KEPmjcSGwmYv2kpxq4NKKuhuDl+ADJdtDLDF1m+LmqKJXZ
	 kWoIL6ERJMAquLC/TVEvwcJd3iNtqyrN4HTJq3lAXOK+adzjOV8n+9fQXWaIURizgkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsmtOyGb;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759F6606A699
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759F6606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsmtOyGb
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93a40a9a01aso762099185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492192; x=1799096992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0JIF1bcBQKN2RvRxVeHa+Xf+8DavorSmt4C0xe671Q=;
        b=gsmtOyGbb1X24n/PyIqzMHXzvO6cseVQQdqFbdlDNiQL2vG8LQ+UtqagYGyMu+XrHU
         ENRBwQG+6pXqCfTJL+P2QwBBfAevrrYawjyYgV2vElcbv6UkRL8pm5buvBEKArNwuLhq
         KRH7AOwSnUfSPAfg8VRJ1YCu5qpjVvS31OX5ETF6/2A/RD44cTu1dkM3yUIhRML+TIdz
         SWXK1U9xhcVy/nOrYesCy+E1r1LRcaoCw+2yLOI+KvuT4OZhbbr96uD7kd5V+2u4jV1O
         gRakyfYZHPMir1qdFUp+8MVF/rEHf86GQkABTskZWqF3ZJePHvmfSAaMvcGiMrJ9CYSo
         ouGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492192; x=1799096992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V0JIF1bcBQKN2RvRxVeHa+Xf+8DavorSmt4C0xe671Q=;
        b=AwFmyUtq7CobCViv2xemcKxOSjKhq2UPkhxPOXSxNX5JzdLkojsOKmd9DgjTP1jEHo
         vEmb9nYWSGkxkFDeTBCXKLoiU5l2UgBEicSwratFXou0V4iXy2DOWe0Zw71k+caFqmNA
         OAZTK5o6H9RKbLUBU44fW93+3OhrQ/w69KuFntHmM+TAPBdceUJGEC2j+jyVScGTg7Wq
         E+opqLlmuxnFg50sKECZeXUWurzgULxSj250VFNyRZXIPD3eqqE623Wv+wmVJWkMR1zp
         c+ifm8gc3YoQX8wYdQRAM2PbPotffGXoy3+XS1IiMW/Y64bU5buxfpew/3gC89fBxxq8
         TNAw==
X-Gm-Message-State: AB4q+uGodMzU+mw+XVO4oO4hPH/dwlM8d9rv3pscbHaWWDm2xUNcR6X/
	7Ee5dxWJ0ZwxRgmfo1qBDbeWX/kEudBeaw+lSn9fIqgCA0MYTYWpMG2MzAdJFmCM
X-Gm-Gg: AZFdTZeUGY3sEnSc8RmP627CqXR2U+IVM8km2ndcPAGqepOBzCXPrY6rAZ8TyUvVcDf
	r98O28JPhEBpjv9vMexP42jNdYNkAHgmNdfIADthcGaa5inTkDqhvcJ0YUmdK2abqdfJcrS5TzW
	W0HphaB4RIqNAgp39BlwKmC3Pt/BbfL/NaSHd3uEjWqmoKsVq3eXq7yKSNZfRi7XPzsdTioEGha
	cJaF4GLqPFhU6eL/a+9FeC2QV9wXOpEeuwpWlIQA4Y3niWW5OlzSAaDmIoKEjWBDtuB3fiTLIqW
	sCVtNkZEuW7VJcC7RcR/xpMvEXwL4LtdGk5t2O+QSX7P+lm1wItKR2n+Hd7TOtVDfbgk13YgqvC
	5tAEz5YtF2+UiVAOz1eDWjbl4KKdKw2hBZGmKXYWlM9cnEHw0zx0oJjPZOZt1qe5MUGNl0vpNGS
	tqLwPd52AYjfxeRckaMi4rjz9Zg6BVLRSEaSF07dwl7dOJ1iA4UoWzCL95WhF+XH2k/QJJKvn3e
	a2urlPRRMfl7gUtxJaNf/V0YP0oetEWojEGLXcTjPfq/zaYSiJxIH6YXai8t21MvdUE1hLHLs6P
	1aapBvxAEMH6QsvIwIMdsBFlaPyEW2991SrKHL22x6qfbQYePy4nhm/8Kk9qb+VKeN544OOhOs/
	xhvjeP9ksh3jyPxHnSmnyiSN6Q0ObwqNSGq7epxKazPSjtYYxPPBuL/0jUeskEvjaKkqX4GrVoO
	zwc8iZELvXje1UYuhNDjuIz3hkcgk1sT8gQDT2HHHA/cw4emg/JmnxRU3dxmy0GVaTcUAycRu6b
	xu/x3p1fgm+68jqBA==
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr3800820785a.9.1798492192345;
        Mon, 28 Dec 2026 13:09:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 275/423] python/sepolicy: generate: give a single high port a type of its own
Date: Mon, 28 Dec 2026 16:03:46 -0500
Message-ID: <20261228210648.3758819-275-stephen.smalley.work@gmail.com>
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

For a port below 1024 that has no type of its own in the policy,
sepolicy generate and selinux-polgengui declare a port type in the new
module and put the command that assigns it into the setup script:

    semanage port -a -t ledger_port_t -p tcp 777

For such a port from 1024 on, they write a rule for the type that
labels all the ports of the range that have no other type:

    allow ledger_t unreserved_port_t:tcp_socket name_bind;

and no semanage line.  The same holds for the ports of ephemeral_port_t,
for the ports to connect to, and for udp.

get_all_ports() leaves port_t, reserved_port_t and hi_reserved_port_t
out of the table in which find_port() looks up the type that a port
has, and these two types are not on its list.  Add them.

Not changed: a port with a type of its own, such as 8080, uses that
type, and the choice of all unreserved ports grants the same as before.

Reference: ANT-2026-K673ZHSA
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/Makefile                     |   1 +
 python/sepolicy/sepolicy/generate.py         |   4 +-
 python/sepolicy/tests/test_generate_ports.py | 114 +++++++++++++++++++
 3 files changed, 118 insertions(+), 1 deletion(-)
 create mode 100644 python/sepolicy/tests/test_generate_ports.py

diff --git a/python/sepolicy/Makefile b/python/sepolicy/Makefile
index dda7e229c48e..38d426c5f54c 100644
--- a/python/sepolicy/Makefile
+++ b/python/sepolicy/Makefile
@@ -29,6 +29,7 @@ test:
 	@$(PYTHON) tests/test_generate_symbols.py -v
 	@$(PYTHON) tests/test_gui_customized.py -v
 	@$(PYTHON) tests/test_gui_update.py -v
+	@$(PYTHON) tests/test_generate_ports.py -v
 	@$(PYTHON) tests/test_generate_spec.py -v
 	@$(PYTHON) tests/test_gui_file_equiv.py -v
 	@$(PYTHON) tests/test_gui_file_chooser.py -v
diff --git a/python/sepolicy/sepolicy/generate.py b/python/sepolicy/sepolicy/generate.py
index ebdc42fc76ae..1e96b17b2788 100644
--- a/python/sepolicy/sepolicy/generate.py
+++ b/python/sepolicy/sepolicy/generate.py
@@ -102,7 +102,9 @@ def get_all_ports():
     for p in sepolicy.info(sepolicy.PORT):
         if p['type'] == "reserved_port_t" or \
                 p['type'] == "port_t" or \
-                p['type'] == "hi_reserved_port_t":
+                p['type'] == "hi_reserved_port_t" or \
+                p['type'] == "unreserved_port_t" or \
+                p['type'] == "ephemeral_port_t":
             continue
         dict[(p['low'], p['high'], p['protocol'])] = (p['type'], p.get('range'))
     return dict
diff --git a/python/sepolicy/tests/test_generate_ports.py b/python/sepolicy/tests/test_generate_ports.py
new file mode 100644
index 000000000000..12ec8ec91977
--- /dev/null
+++ b/python/sepolicy/tests/test_generate_ports.py
@@ -0,0 +1,114 @@
+"""Check which type sepolicy generate uses for a port.
+
+A port that the policy gives a type of its own keeps that type.  Any other
+port gets a type of the new module and a line in the setup script that
+assigns it, whatever range the port is in.
+"""
+import os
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
+sepolicy.get_all_roles = lambda: ["system_r"]
+sepolicy.get_methods = list
+sepolicy.PORT = None
+sepolicy.info = lambda *args: iter(PORTCONS)
+sys.modules["sepolicy"] = sepolicy
+
+from sepolicy import generate  # noqa: E402
+
+# The five types that only label "every port in this range that has no type
+# of its own", together with two ports that do have a type of their own.
+PORTCONS = [
+    {'type': "http_cache_port_t", 'low': 8080, 'high': 8080, 'protocol': "tcp", 'range': "s0"},
+    {'type': "dns_port_t", 'low': 53, 'high': 53, 'protocol': "udp", 'range': "s0"},
+    {'type': "reserved_port_t", 'low': 1, 'high': 511, 'protocol': "tcp", 'range': "s0"},
+    {'type': "reserved_port_t", 'low': 1, 'high': 511, 'protocol': "udp", 'range': "s0"},
+    {'type': "hi_reserved_port_t", 'low': 512, 'high': 1023, 'protocol': "tcp", 'range': "s0"},
+    {'type': "hi_reserved_port_t", 'low': 512, 'high': 1023, 'protocol': "udp", 'range': "s0"},
+    {'type': "unreserved_port_t", 'low': 1024, 'high': 32767, 'protocol': "tcp", 'range': "s0"},
+    {'type': "unreserved_port_t", 'low': 1024, 'high': 32767, 'protocol': "udp", 'range': "s0"},
+    {'type': "ephemeral_port_t", 'low': 32768, 'high': 60999, 'protocol': "tcp", 'range': "s0"},
+    {'type': "ephemeral_port_t", 'low': 32768, 'high': 60999, 'protocol': "udp", 'range': "s0"},
+    {'type': "unreserved_port_t", 'low': 61000, 'high': 65535, 'protocol': "tcp", 'range': "s0"},
+    {'type': "unreserved_port_t", 'low': 61000, 'high': 65535, 'protocol': "udp", 'range': "s0"},
+]
+
+GENERIC_PORT_TYPES = ["port_t", "reserved_port_t", "hi_reserved_port_t",
+                      "unreserved_port_t", "ephemeral_port_t"]
+
+# One port out of each range that is only covered by a generic type
+UNASSIGNED_PORTS = [80, 777, 12345, 40000, 65000]
+
+
+class GeneratePortsTests(unittest.TestCase):
+
+    def daemon(self):
+        return generate.policy("ledger", generate.DAEMON)
+
+    def test_get_all_ports_skips_generic_types(self):
+        "Verify get_all_ports leaves out the types that only label a range"
+        ports = generate.get_all_ports()
+        for port_type, mls_range in ports.values():
+            self.assertNotIn(port_type, GENERIC_PORT_TYPES)
+        self.assertEqual(ports[(8080, 8080, "tcp")], ("http_cache_port_t", "s0"))
+        self.assertEqual(ports[(53, 53, "udp")], ("dns_port_t", "s0"))
+
+    def test_find_port(self):
+        "Verify find_port only returns a type that was assigned to the port"
+        pol = self.daemon()
+        for port in UNASSIGNED_PORTS:
+            self.assertIsNone(pol.find_port(port, "tcp"), "tcp port %d" % port)
+            self.assertIsNone(pol.find_port(port, "udp"), "udp port %d" % port)
+        self.assertEqual(pol.find_port(8080, "tcp"), ("http_cache_port_t", "s0"))
+        self.assertEqual(pol.find_port(53, "udp"), ("dns_port_t", "s0"))
+
+    def test_in_tcp_unassigned_port(self):
+        "Verify an unassigned inbound tcp port gets a type of its own"
+        for port in UNASSIGNED_PORTS:
+            pol = self.daemon()
+            pol.set_in_tcp(False, False, False, str(port))
+            pol.generate_network_types()
+            self.assertTrue(pol.need_tcp_type, "port %d" % port)
+            self.assertEqual(pol.found_tcp_ports, [], "port %d" % port)
+            self.assertIn("semanage port -a -t ledger_port_t -p tcp %d\n" % port, pol.generate_sh())
+
+    def test_out_tcp_unassigned_port(self):
+        "Verify an unassigned outbound tcp port gets a type of its own"
+        for port in UNASSIGNED_PORTS:
+            pol = self.daemon()
+            pol.set_out_tcp(False, str(port))
+            pol.generate_network_types()
+            self.assertTrue(pol.need_tcp_type, "port %d" % port)
+            self.assertEqual(pol.found_tcp_ports, [], "port %d" % port)
+            self.assertIn("semanage port -a -t ledger_port_t -p tcp %d\n" % port, pol.generate_sh())
+
+    def test_in_udp_unassigned_port(self):
+        "Verify an unassigned inbound udp port gets a type of its own"
+        for port in UNASSIGNED_PORTS:
+            pol = self.daemon()
+            pol.set_in_udp(False, False, False, str(port))
+            pol.generate_network_types()
+            self.assertTrue(pol.need_udp_type, "port %d" % port)
+            self.assertEqual(pol.found_udp_ports, [], "port %d" % port)
+            self.assertIn("semanage port -a -t ledger_port_t -p udp %d\n" % port, pol.generate_sh())
+
+    def test_in_tcp_assigned_port(self):
+        "Verify a port with a type of its own keeps using that type"
+        pol = self.daemon()
+        pol.set_in_tcp(False, False, False, "8080")
+        pol.generate_network_types()
+        self.assertFalse(pol.need_tcp_type)
+        self.assertEqual(len(pol.found_tcp_ports), 1)
+        self.assertIn("allow ledger_t http_cache_port_t:tcp_socket name_bind;", pol.found_tcp_ports[0])
+        self.assertNotIn("semanage port", pol.generate_sh())
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

