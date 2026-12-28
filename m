Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492117;
	b=oMZqxOVdiRowVUX9xlsjLBdWUfKbOawc0rAtEdjlt9xlwa35ntNtr/sJQTcJ4CLRUVSx
	 fEJyJhpmkFx1ozefkOzIFvJDqY/fVvqC40CxnFPN8UfsXN0RDVdRJKoaoogAZ7RKGHaix
	 qPdfT1HRKqf+7w9v2BYrOC0hylBkslfeX5tRVpNx6OmDeQYVO9MBMpDQ+y9CW/akIbqw5
	 ijdXUVm9uChSuCrjyytGv7Wzs3kAKNv4Pq1JFtd4f8sNlzS/dRjuC1SKOLSaAmMJq3Ef8
	 n3loAvN1q9p85TdHDUTqI62ja1cRmEvDyZRztQDF6ORqEsBRB2RIDJ7kLnpGckgAHzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HBCcg6IrpzRahlsPBeGK+MQq/0GUhkiSsnaNN9ZTDms=;
	b=CYjBlz5yQBGOaUBQCKjXD/sYXOygUienfmKRoAtDFJra1tEiI3DQwXCQxsSC+7Fg4b3l
	 Z1vEeRMru86txhtqTJqZ6ORxEQr3jajF46k7eGHTbyMh6p6SIsANM+hbQQd+VDcGdZ+JD
	 sck/wTs1cWg9vBCcXBDPTgHjamRefFTMVg+NC/ceU+t+d4Z2qbFLxgQt5DMpJZQvp9OMk
	 92ijpmjVoUrRD+4xutpIJ0ygFwGyZtQfn6yyMT4wXD82J4Kej429uvPcXyKXFzz5WPMcJ
	 8Da4uHHawWw0hVmJYhYd7+vji+XjlqakXUxPhwKpMQ8FRy5VSH6NqlYLL8l21axUf8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFSrKnq7;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACE6606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACE6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFSrKnq7
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9524f0aecfdso711638785a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492116; x=1799096916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBCcg6IrpzRahlsPBeGK+MQq/0GUhkiSsnaNN9ZTDms=;
        b=QFSrKnq7H2ClGBvHFdVP/GHtIyGQXWXz3JWE3SFCvnFxnn7i4Vfjc1Eh6GFm/70/Zn
         GjuhkzxDlwG4g/6iZEEr2peg0Qs0HyHlE8GAjAcBCy5+AhzqAlqJSkZi39OICqimUUhE
         ydLo7F1yUvc6df6zi13PNf5HzzM+wK58FGyPn9qCR3poQ8nmC0N2BC4Fbu9MbbmbEhgx
         wKW5OM8RIzcQK8jOLI1MtpepmZ0Ccg6J8kpD2eqHK5y9sZ8X7B9p0smdUoB8rVbB+xyE
         T9Vj9Z+mg53r2TGBpm0n07OE9zZLDD3bgFJT+viPivb6jCS3JMHPnGE+KylNb2erpeq0
         QDTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492116; x=1799096916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBCcg6IrpzRahlsPBeGK+MQq/0GUhkiSsnaNN9ZTDms=;
        b=grsgtGe4BsRxD465EnZvyymgNzEQsw/GdQw7PWAQPgCXEyJC36BqIb3fwn3vDkah93
         J0ux51Y2z9kH44rqWDGvKNtn6MpFTYvq1BhStwS6QN4Htl+pPujkDpFkX3Ij08kz/aWs
         sR8Yz+8Hxj8U3t1iLgTzhonSQbSWHCcoy+R1XSQ48ksjbQTGwAYQguO2uENxM8TwxkhG
         PTpiD+ADoia9T3KooBfhAKIUmRF/qRu79a0ZA6b/V7Exw+80bqj+toVXBIMepTTY2vQo
         kpERmYk7M34WRxZmRT7XcwDunsuAhvr66OjNwqYEFWBjxqBFe9B2x5lPb3y+3K4m07W8
         HSNQ==
X-Gm-Message-State: AB4q+uFJKeVWI1Af5zwj8WQKtLN6lgyA6HLlGCztrgF6llpEZ8zQEMQS
	K9/RK4kttj14p4HamsPrtZ/locYc5z9M1G+tYyKRPXNen6IjC4fmL8ee/uYTJobO
X-Gm-Gg: AZFdTZeddM44iQXCJU5Wqmyt78p/8OLMEYByw97EXFPX20tWKq8xqZs2T6OVhDhhYmR
	a6loGyMgyspENwHMGgiFFKbGHQrj1a3V37Y+8/vY9w02HeLL8neSwLJHU+Wru94XbvNHjLqesbl
	R3vXj7QxP2YS4gw1BsRxQTvwI3MRqcaLqbzb9lWHPQ/z1a0A/RjY6iFZXLEqD1joKafGYqa65j4
	IVJbRyfe2kbetdJh4bYnWNLtNue/CX/Jl0g5mnK0s6j+Ef6FkDoYOxLPXE+ujbf+/Y2kWvLKcRz
	owdNp9vZ0e+SWKtxHANrK3zDgfkijsy0DVUkk7OwRKAwNCQMqd55Yzx1hY0ednyYJ4EO2hUdG9U
	MVMo/lLdNm9BZ9ESRZt6jCLCWrhoM3Aq50PyEpzpKzQeuymSZRs5A0XJvf+qxEBs6hkY+oe6Q48
	us0HteZvZ/wzccno2+ueffJJxInvusH9ouSvo22fbBZf7e/ZqNo6ZKPHH7oWb/HvnKHmM33hwZD
	WdJBIb96VsTBzT2TxUizpbpCPTU7822qZs3aQABU/muIRpCMelYWYe62CGOZOeXhQZPnIy1IEIc
	5+IGOdAmehQc29bWX/f7cLUDF/fSsR28fRT2TR6lhMI9V1gWlVvoG930fH1Z/PCG+OJTFt+7DXY
	xoY2R6p2jTy5Hyjy1o7Tkk1Bm5QVqJDT5rNiD6QOr+UVzKlP6zQRrnHJ3nxsLvCKBiKib/wasib
	3zvv+c0Dbbwrv8vArYZen2q6mha5+J0hJ4WXn5V4qCYj7yH1Z7aL/HCMtGbXChOXeOhVFh
X-Received: by 2002:a05:620a:690d:b0:93f:362a:a893 with SMTP id af79cd13be357-9562cca3b91mr3863366085a.50.1798492115749;
        Mon, 28 Dec 2026 13:08:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:35 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 143/423] sepolgen: see what an interface does inside a conditional block
Date: Mon, 28 Dec 2026 16:01:34 -0500
Message-ID: <20261228210648.3758819-143-stephen.smalley.work@gmail.com>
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

audit2allow -R chooses an interface by what it allows.  What an
interface allows inside optional_policy, tunable_policy, ifelse, an
if block, ifdef or ifndef is not counted, so an interface that puts
its rules or its calls of other interfaces into such a block seems
to allow less than it does, and another one is suggested.

The statements of these blocks are kept with the branch that they are
in, and walktree() did not look into such a pair.  The statements of
an ifdef were not kept in it at all: its rule collected "statements",
which adds each statement to the module and has no value.

Look at the statement of a pair in walktree(), and give ifdef a list
of statements of its own.  A file-level ifdef is now a node of the
module, and the statements in it are found as before.

Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Fixes: e12f71e82f52 ("python/sepolgen: allow any policy statement in if(n)def")
Reference: ANT-2026-GFGUD1W7
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolgen/src/sepolgen/refparser.py |  34 +++++--
 python/sepolgen/src/sepolgen/refpolicy.py |  10 +-
 python/sepolgen/tests/run-tests.py        |   1 +
 python/sepolgen/tests/test_conditional.py | 115 ++++++++++++++++++++++
 4 files changed, 151 insertions(+), 9 deletions(-)
 create mode 100644 python/sepolgen/tests/test_conditional.py

diff --git a/python/sepolgen/src/sepolgen/refparser.py b/python/sepolgen/src/sepolgen/refparser.py
index 01a322ca172e..9a41d6bcfd0d 100644
--- a/python/sepolgen/src/sepolgen/refparser.py
+++ b/python/sepolgen/src/sepolgen/refparser.py
@@ -325,10 +325,12 @@ def p_statements(p):
                   | statements statement
                   | empty
     '''
-    if len(p) == 2 and p[1]:
-        m.children.append(p[1])
-    elif len(p) > 2 and p[2]:
-        m.children.append(p[2])
+    # policy is already a list of statements (or None)
+    s = p[len(p) - 1]
+    if isinstance(s, list):
+        m.children.extend(s)
+    elif s:
+        m.children.append(s)
 
 def p_statement(p):
     '''statement : interface
@@ -454,10 +456,28 @@ def p_ifelse(p):
     collect(p[6], x, val=False)
     p[0] = [x]
 
+# Any statement is allowed in an ifdef, but unlike the top-level statements
+# these are not added to the module: they are returned for the ifdef.
+def p_ifdef_stmts(p):
+    '''ifdef_stmts : statement
+                   | ifdef_stmts statement
+                   | empty
+    '''
+    if len(p) == 2:
+        p[0] = []
+    else:
+        p[0] = p[1]
+    # policy is already a list of statements (or None)
+    s = p[len(p) - 1]
+    if isinstance(s, list):
+        p[0].extend(s)
+    elif s:
+        p[0].append(s)
+
 def p_ifdef(p):
-    '''ifdef : IFDEF OPAREN TICK IDENTIFIER SQUOTE COMMA TICK statements SQUOTE CPAREN optional_semi
-             | IFNDEF OPAREN TICK IDENTIFIER SQUOTE COMMA TICK statements SQUOTE CPAREN optional_semi
-             | IFDEF OPAREN TICK IDENTIFIER SQUOTE COMMA TICK statements SQUOTE COMMA TICK statements SQUOTE CPAREN optional_semi
+    '''ifdef : IFDEF OPAREN TICK IDENTIFIER SQUOTE COMMA TICK ifdef_stmts SQUOTE CPAREN optional_semi
+             | IFNDEF OPAREN TICK IDENTIFIER SQUOTE COMMA TICK ifdef_stmts SQUOTE CPAREN optional_semi
+             | IFDEF OPAREN TICK IDENTIFIER SQUOTE COMMA TICK ifdef_stmts SQUOTE COMMA TICK ifdef_stmts SQUOTE CPAREN optional_semi
     '''
     x = refpolicy.IfDef(p[4])
     if p[1] == 'ifdef':
diff --git a/python/sepolgen/src/sepolgen/refpolicy.py b/python/sepolgen/src/sepolgen/refpolicy.py
index 78725397d537..8c79ce6394b8 100644
--- a/python/sepolgen/src/sepolgen/refpolicy.py
+++ b/python/sepolgen/src/sepolgen/refpolicy.py
@@ -208,8 +208,14 @@ def walktree(node, depthfirst=True, showdepth=False, type=None):
             items = []
             i = len(cur.children) - 1
             while i >= 0:
-                if type is None or isinstance(cur.children[i], type):
-                    items.append((cur.children[i], depth + 1))
+                child = cur.children[i]
+                # The children of conditional blocks (optional_policy,
+                # tunable_policy, ifdef, ...) are stored together with
+                # the branch that they are in: (branch, child).
+                if isinstance(child, tuple):
+                    child = child[1]
+                if type is None or isinstance(child, type):
+                    items.append((child, depth + 1))
                 i -= 1
 
             stack.extend(items)
diff --git a/python/sepolgen/tests/run-tests.py b/python/sepolgen/tests/run-tests.py
index b19a95e211b8..cc8dddf027be 100644
--- a/python/sepolgen/tests/run-tests.py
+++ b/python/sepolgen/tests/run-tests.py
@@ -12,6 +12,7 @@ from test_matching import *
 from test_interfaces import *
 from test_objectmodel import *
 from test_module import *
+from test_conditional import *
 
 if __name__ == "__main__":
     unittest.main()
diff --git a/python/sepolgen/tests/test_conditional.py b/python/sepolgen/tests/test_conditional.py
new file mode 100644
index 000000000000..6783315744a2
--- /dev/null
+++ b/python/sepolgen/tests/test_conditional.py
@@ -0,0 +1,115 @@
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
+import sepolgen.access as access
+import sepolgen.interfaces as interfaces
+import sepolgen.refparser as refparser
+import sepolgen.refpolicy as refpolicy
+
+ifdef_interface = """
+interface(`foo',`
+	gen_require(`
+		type usr_t;
+	')
+
+	allow $1 usr_t:file read;
+
+	ifdef(`init_systemd',`
+		gen_require(`
+			type shadow_t;
+		')
+
+		allow $1 shadow_t:file read;
+	')
+')
+"""
+
+conditional_interfaces = """
+interface(`foo',`
+	allow $1 usr_t:file read;
+
+	ifdef(`distro_redhat',`
+		allow $1 shadow_t:file read;
+		bar($1)
+	',`
+		allow $1 etc_t:file read;
+	')
+
+	ifndef(`distro_debian',`
+		allow $1 var_t:file read;
+	')
+
+	optional_policy(`
+		allow $1 tmp_t:file read;
+	')
+
+	tunable_policy(`allow_foo',`
+		allow $1 home_t:file read;
+	')
+')
+
+ifndef(`bar',`
+	interface(`bar',`
+		allow $1 bin_t:file execute;
+	')
+')
+"""
+
+def interface_access(text):
+    h = refparser.parse(text)
+    i = interfaces.InterfaceSet()
+    i.add_headers(h)
+    return dict((name, sorted(ifv.access.to_list())) for name, ifv in i.interfaces.items())
+
+class TestConditional(unittest.TestCase):
+    def test_ifdef_parsing(self):
+        # The statements of an ifdef in an interface belong to the
+        # ifdef, and with it to the interface, not to the module.
+        h = refparser.parse(ifdef_interface)
+        self.assertEqual(len(h.children), 1)
+        foo = h.children[0]
+        self.assertTrue(isinstance(foo, refpolicy.Interface))
+
+        ifdefs = [x for x in foo.children if isinstance(x, refpolicy.IfDef)]
+        self.assertEqual(len(ifdefs), 1)
+        self.assertEqual(len(ifdefs[0].children), 1)
+        branch, rule = ifdefs[0].children[0]
+        self.assertEqual(branch, True)
+        self.assertTrue(isinstance(rule, refpolicy.AVRule))
+        self.assertEqual(rule.parent, ifdefs[0])
+
+        targets = sorted(access.avrule_to_access_vectors(x)[0].tgt_type for x in foo.avrules())
+        self.assertEqual(targets, ["shadow_t", "usr_t"])
+
+    def test_ifdef_access(self):
+        # Access that an interface allows within an ifdef is access
+        # of the interface.
+        self.assertEqual(interface_access(ifdef_interface),
+                         {"foo": [["$1", "shadow_t", "file", "read"],
+                                  ["$1", "usr_t", "file", "read"]]})
+
+    def test_conditional_access(self):
+        # Both branches of ifdef, ifndef, optional_policy and
+        # tunable_policy are recorded, interface calls in them are
+        # expanded and interfaces can be defined within an ifdef.
+        self.assertEqual(interface_access(conditional_interfaces),
+                         {"foo": [["$1", "bin_t", "file", "execute"],
+                                  ["$1", "etc_t", "file", "read"],
+                                  ["$1", "home_t", "file", "read"],
+                                  ["$1", "shadow_t", "file", "read"],
+                                  ["$1", "tmp_t", "file", "read"],
+                                  ["$1", "usr_t", "file", "read"],
+                                  ["$1", "var_t", "file", "read"]],
+                          "bar": [["$1", "bin_t", "file", "execute"]]})
-- 
2.56.1

