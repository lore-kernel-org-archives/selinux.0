Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492121;
	b=xrx539NzfbBSYtBgjUtU6Y24rFK26hjcZjq2LzCejUzyQA4YiPwOUPPqa2ulVMG7xsS6
	 rrFgypt0PFXyjKypoQD0WllLcxjuRZz3VmIPQz9HMSI7rbYgBraPhWiz9CMKVeQKKTuL1
	 aRlqbrP1LH8vU59i3Z9eIfY93aQ2p3CIV04FnpS/UGoTyrWMibW8MUvh5V04JbrOkrmCv
	 icgXuVkIJrXubVS8J+EHW3FL6s+xDQagmMj9K5plDXxUfMuk397I0kGxZlIWYagv8YUiZ
	 MHYb+WHhj8ze27B6EtXmiED2+pSRiRSDioYWoaQ0F+mmKzrSor15LHZ5S3i2QWPtSbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PTbP/Zquon/S9qA7oJL1Z9LuJGVESjFDBWumQJjtGtk=;
	b=bLRjBBppl9KGl5W9dA8aCu1JqbeW5QVhyvP2Y7b+1a3FPMES2krCd7cDu+XnvubZIgOw
	 RxaZmJmvl2uC3xLtqO9Jm7BD8DvlnbKQlJNoJZcVBIZTJu+9HiIv0G7XsAamGQ2sWwWgJ
	 Pb12PzA74rt1h6PEWIvpFPAndFJsssL2lbiG8gRvj/uB59UTa7YTrhEQN0ExktKLTOMxl
	 doM5U32rN1LGZxbys8wmY8cecZp3de4QJuN7jSvdeexzp2370/Iz2cBCKy9Qmp8UciB/E
	 OsJAGyNyt3wfMgHYqvIxxxsrnao9acQCbRq+ZiinDMrYBf1IB0tAmgh1e+Pi2n5JV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doNXmTkQ;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2125A606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2125A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doNXmTkQ
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9545d18b1bdso622584585a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492120; x=1799096920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PTbP/Zquon/S9qA7oJL1Z9LuJGVESjFDBWumQJjtGtk=;
        b=doNXmTkQ4f34/nhmJLnmSccClAS6pcvuFXXd2tp5hc3+uF7SsdN4ZdEp7EhGeTCzvl
         0Je2xaynW6C4j0TbJgb1Rmt2T9JnX5ptdejnYultfRy3FZtRStb7LQZbQCFF05CVOuQB
         E6buuXsKJWEQYVMSSzHwLwgR/wfn0QwUe62KXsbVAK8qEraDTwVAhipbtMk/tLFMr8fL
         iwfCdYiym6OqFQcG4NXIWTbCcL73D3eSRmwRGE9XV6vdmo4JHg3yAg20ODqDv/tTv+C8
         SBMvwk519AyzyBabJ7ef1Alrn4llW3VjPK3G2PR4McOd7PluH5XlKJySNzS1I7MBhIij
         y6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492120; x=1799096920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PTbP/Zquon/S9qA7oJL1Z9LuJGVESjFDBWumQJjtGtk=;
        b=nFz9IBR9r/qiUcfV9+RcfQCSXYbz+eU2rpTxJU9GaftuocA63g4+usD3ByIiRtKseh
         n5l7ZDxaXJ0rq7CBpQVVRh1OFhUZcPTMnV8mBtUvRNB0bMkkZ521i+L8vranJf/fGQA9
         C/x/Tmg680o8iRn8Fi1YYCo/qL6qXdU32PtAeu9VTGt6Sv5A63XTdF9PfCfxxHgnL1Ze
         T9L52vgdhc5SXwUYhAMoCjQpju/zvks6YAOG7OTc9YraFXkEhXhK9t8cRL6MSV15Yonm
         SgBAxFRbZn3HNlfKEZ8sNw8i4vDRfVNUq4tqCNWKml1MANwX7A7oD5PYHPliWCkxl9G2
         +U1Q==
X-Gm-Message-State: AB4q+uG2huIds3sHNwnH3yHtu/Gw69QxkfFaOV6zsv5BGuxpaZIYxljr
	jz3Nwnfv8yaAy25DF2xE4m2gdplGka/YSH2ZA645dGya3ohLAoRhf7qo+pf75s2s
X-Gm-Gg: AZFdTZefXY8xvKk4JtHN7eWIWNQDIkhNvBCU3mP8pNS9BllippHJBM3QlqYWowyILOL
	0mcg5G/D9r8UEZ4QInAjcBE7PH6WrCMwKk73rIp+Xy++asrQ702h4zs85x8f+8bbOmtzbfPiaYv
	vZmWgAC+7xDoDdpvoTld8vEZcI24JYs3qBjJq/GBufP8jVYVBDX+AWFtFa2eZpQTlQBDN/3G9sQ
	Mb9piYAEB3L/NAehGCI5Ok6Micbua5Br9zcyy5PHMRmrTyxXJ/QJ1GiswY5LXqQVnkSWcM+uyLn
	nSRMTO3eQ9XGkH+6SeoIx47lvy86YFEePuWmXjOrpj9klZV7T7OZGgdVGGE96gAMGMA/1QKXiyi
	SiMG8EAojCJvpcErIEVLDzdd/qP09s13+AHr/T5XAw7D9iCXmATCJABqNaKeM7FciWKFkMLSKvu
	PVIXld/+Js1SJ8OJSCmFWYxUmYyQGL3u4uy8WG3s6HUxM42kjYuwdZgDxkaSJf7XDkL+/NX3Vj8
	I8emPqR4g6xYUvNt0bjQzHCsGIs2T3hf9P80f0hRvCnIYib55OjWkaCDudeQ6gwwMDKtSuZ/zV8
	cpFigjBe6NY4OCg41HhNWkHiJFjoAauxK0x+6xz1z8opJpkwMFprScwpSyo3qgDB9MSdcivUMyI
	QI6IdePcMJqR2Ah4/JDME/hLrX6nYjPS68zkMN4Qgm8+jIq1c9lZvghOTt3WjxT4s4Ell8c9+OC
	IqFYc6fdgpZ0W4n14VTNrzT1i+GGOjxVKpdBcRChuhuIYheHajbaaoQ06wyKY3wiqRrfXj
X-Received: by 2002:a05:620a:2848:b0:955:3565:6e7 with SMTP id af79cd13be357-9562ac99be5mr3827939685a.36.1798492119923;
        Mon, 28 Dec 2026 13:08:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 150/423] sepolgen: write no dontaudit rule for ioctl beside a dontauditxperm rule
Date: Mon, 28 Dec 2026 16:01:41 -0500
Message-ID: <20261228210648.3758819-150-stephen.smalley.work@gmail.com>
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

For a denied ioctl command, "audit2allow -D -x" writes

    dontaudit app_t tty_device_t:chr_file ioctl;
    dontauditxperm app_t tty_device_t:chr_file ioctl 0x540b;

The first rule stops the audit of every ioctl command of app_t on the
device, and the second one changes nothing beside it.  Who loads the
module to hide the one command no longer sees a denial of any other.

An allowxperm rule needs its allow rule, a dontauditxperm rule does
not.  With -D -x, leave ioctl out of the dontaudit rule and write the
dontauditxperm rule alone; the other permissions that were denied stay
in the dontaudit rule.  When ioctl was also denied in a message
without a command, no other rule can hide that, and the dontaudit rule
for ioctl is written as before.

Since Linux 5.11 (commit 44141f58e143, "selinux: allow dontauditx and
auditallowx rules to take effect without allowx") a dontauditxperm
rule has an effect by itself.  Before that it needs an allowxperm rule
for the same source type, target type and class in the policy, without
which the denial is still logged.  Say so in a comment at the rule
and in the manual page.

A dontauditxperm rule can now be the only rule of the module for its
types and class, so collect the requirements of the module from the
extended permission rules as well.

Not changed: the rules that are written without -x, and the allow
rules.

Reference: ANT-2026-VWOCKW28
Fixes: 42b4a44b748c ("python: add xperms support to audit2allow")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/audit2allow/audit2allow.1           |   8 +-
 python/sepolgen/src/sepolgen/access.py     |   4 +
 python/sepolgen/src/sepolgen/audit.py      |   3 +
 python/sepolgen/src/sepolgen/policygen.py  |  40 +++++++-
 python/sepolgen/tests/test_audit_xperms.py | 103 +++++++++++++++++++++
 5 files changed, 153 insertions(+), 5 deletions(-)

diff --git a/python/audit2allow/audit2allow.1 b/python/audit2allow/audit2allow.1
index 8cd937001d83..3256174fc9d6 100644
--- a/python/audit2allow/audit2allow.1
+++ b/python/audit2allow/audit2allow.1
@@ -107,7 +107,13 @@ This attempts to match denials against interfaces and may be inaccurate.
 Only process messages with a type that matches this regex
 .TP
 .B "\-x" | "\-\-xperms"
-Generate extended permission access vector rules
+Generate extended permission access vector rules.
+With
+.BR \-D ,
+a denied ioctl command only gets a dontauditxperm rule: a dontaudit rule
+for ioctl would stop the audit of every command.
+Before Linux 5.11, a dontauditxperm rule only has an effect when the policy
+has an allowxperm rule for the same source type, target type and class.
 .TP
 .B "\-w" | "\-\-why"
 Translates SELinux audit messages into a description of why the access was denied
diff --git a/python/sepolgen/src/sepolgen/access.py b/python/sepolgen/src/sepolgen/access.py
index 791b9e85bbba..be21751d31af 100644
--- a/python/sepolgen/src/sepolgen/access.py
+++ b/python/sepolgen/src/sepolgen/access.py
@@ -79,6 +79,7 @@ class AccessVector(util.Comparison):
      .perms - The permissions allowed to the object class. [IdSet]
      .audit_msgs - The audit messages that generated this access vector [List of strings]
      .xperms - Extended permissions attached to the AV. [Dictionary {operation: xperm set}]
+     .no_xperms - Operations that were also denied without an extended permission. [Set of strings]
     """
     def __init__(self, init_list=None):
         if init_list:
@@ -93,6 +94,7 @@ class AccessVector(util.Comparison):
         self.type = audit2why.TERULE
         self.data = []
         self.xperms = {}
+        self.no_xperms = set()
         # when implementing __eq__ also __hash__ is needed on py2
         # if object is muttable __hash__ should be None
         self.__hash__ = None
@@ -143,6 +145,8 @@ class AccessVector(util.Comparison):
                 self.xperms[op] = refpolicy.XpermSet()
             self.xperms[op].extend(av.xperms[op])
 
+        self.no_xperms.update(av.no_xperms)
+
     def __str__(self):
         return self.to_string()
 
diff --git a/python/sepolgen/src/sepolgen/audit.py b/python/sepolgen/src/sepolgen/audit.py
index f29206e65982..267a891edafa 100644
--- a/python/sepolgen/src/sepolgen/audit.py
+++ b/python/sepolgen/src/sepolgen/audit.py
@@ -565,6 +565,9 @@ class AuditParser:
                     xperm_set = refpolicy.XpermSet()
                     xperm_set.add(avc.ioctlcmd)
                     av.xperms["ioctl"] = xperm_set
+                elif "ioctl" in avc.accesses:
+                    # ioctl was denied and the command is not known
+                    av.no_xperms.add("ioctl")
 
                 av_set.add_av(av, audit_msg=avc)
 
diff --git a/python/sepolgen/src/sepolgen/policygen.py b/python/sepolgen/src/sepolgen/policygen.py
index 78350ab26e34..74c79382a171 100644
--- a/python/sepolgen/src/sepolgen/policygen.py
+++ b/python/sepolgen/src/sepolgen/policygen.py
@@ -186,8 +186,12 @@ class PolicyGenerator:
         """Return the generated module"""
         return self.module
 
-    def __add_av_rule(self, av):
+    def __add_av_rule(self, av, xperm_ops=()):
         """Add access vector rule.
+
+        The permissions in xperm_ops are left to the extended permission
+        rules. When no other permission is denied, no rule is added and
+        its comment is returned for the extended permission rule.
         """
         rule = refpolicy.AVRule(av)
 
@@ -257,10 +261,19 @@ class PolicyGenerator:
                 # goes without the hint.
                 pass
 
+        rule.perms.difference_update(xperm_ops)
+        if not rule.perms:
+            return rule.comment
+
         self.module.children.append(rule)
+        return ""
 
-    def __add_ext_av_rules(self, av):
+    def __add_ext_av_rules(self, av, xperm_ops=(), comment=""):
         """Add extended permission access vector rules.
+
+        The operations in xperm_ops have no access vector rule: the first
+        of their rules gets the comment of that rule, and each of them a
+        note on the kernels where it has no effect by itself.
         """
         for op in av.xperms.keys():
             extrule = refpolicy.AVExtRule(av, op)
@@ -268,6 +281,10 @@ class PolicyGenerator:
             if self.dontaudit:
                 extrule.rule_type = extrule.DONTAUDITXPERM
 
+            if op in xperm_ops:
+                extrule.comment = comment + "\n%s!!!! Before Linux 5.11 this rule only has an effect when the policy has an allowxperm rule for the same source type, target type and class." % self.comment_start
+                comment = ""
+
             self.module.children.append(extrule)
 
     def add_access(self, av_set):
@@ -291,9 +308,16 @@ class PolicyGenerator:
 
         # Generate the raw allow rules from the filtered list
         for av in raw_allow:
-            self.__add_av_rule(av)
+            xperm_ops = ()
+            if self.dontaudit and self.xperms:
+                # A dontaudit rule for ioctl would stop the audit of every
+                # ioctl command, and a dontauditxperm rule beside it would
+                # change nothing. Only write the dontauditxperm rule, unless
+                # ioctl was also denied without a command.
+                xperm_ops = [op for op in av.xperms if op not in av.no_xperms]
+            comment = self.__add_av_rule(av, xperm_ops)
             if self.xperms and av.xperms:
-                self.__add_ext_av_rules(av)
+                self.__add_ext_av_rules(av, xperm_ops, comment)
 
     def add_role_types(self, role_type_set):
         for role_type in role_type_set:
@@ -456,6 +480,14 @@ def gen_requires(module):
             for obj in avrule.obj_classes:
                 r.add_obj_class(obj, avrule.perms)
 
+        # An extended permission rule can be the only rule for a
+        # target type and class.
+        for avextrule in node.avextrules():
+            r.types.update(avextrule.src_types)
+            r.types.update(avextrule.tgt_types)
+            for obj in avextrule.obj_classes:
+                r.add_obj_class(obj, [avextrule.operation])
+
         for ifcall in node.interface_calls():
             for arg in ifcall.args:
                 # FIXME - handle non-type arguments when we
diff --git a/python/sepolgen/tests/test_audit_xperms.py b/python/sepolgen/tests/test_audit_xperms.py
index 31c94d65c43c..cace5abc4ef3 100644
--- a/python/sepolgen/tests/test_audit_xperms.py
+++ b/python/sepolgen/tests/test_audit_xperms.py
@@ -27,6 +27,13 @@ type=AVC msg=audit(1516626657.910:4461): avc:  denied  { ioctl } for  pid=4310 c
 xperms_none = """type=AVC msg=audit(1516626657.910:4461): avc:  denied  { ioctl } for  pid=4310 comm="test" path="/root/test" ino=8619937 scontext=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 tcontext=unconfined_u:object_r:test_file_t:s0 tclass=file permissive=0
 """
 
+xperms_and_read = """type=AVC msg=audit(1516626657.910:4461): avc:  denied  { ioctl } for  pid=4310 comm="test" path="/root/test" ino=8619937 ioctlcmd=0x42 scontext=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 tcontext=unconfined_u:object_r:test_file_t:s0 tclass=file permissive=0
+type=AVC msg=audit(1516626657.910:4462): avc:  denied  { read } for  pid=4310 comm="test" path="/root/test" ino=8619937 scontext=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 tcontext=unconfined_u:object_r:test_file_t:s0 tclass=file permissive=0
+"""
+xperms_and_none = """type=AVC msg=audit(1516626657.910:4461): avc:  denied  { ioctl } for  pid=4310 comm="test" path="/root/test" ino=8619937 ioctlcmd=0x42 scontext=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 tcontext=unconfined_u:object_r:test_file_t:s0 tclass=file permissive=0
+type=AVC msg=audit(1516626657.910:4462): avc:  denied  { ioctl } for  pid=4310 comm="test" path="/root/test" ino=8619937 scontext=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023 tcontext=unconfined_u:object_r:test_file_t:s0 tclass=file permissive=0
+"""
+
 class TestAuditParserXpermsZero(unittest.TestCase):
     def test_parse_ioctlcmd_zero(self):
         """ Test that the ioctlcmd field is parsed when its value is 0. """
@@ -89,3 +96,99 @@ class TestGenerationXpermsZero(unittest.TestCase):
         self.assertIsInstance(av_ext_rule, sepolgen.refpolicy.AVExtRule)
         self.assertEqual(av_ext_rule.to_string(),
             "allowxperm unconfined_t test_file_t:file ioctl 0x0;")
+
+class TestGenerationDontauditXperms(unittest.TestCase):
+    """ A dontaudit rule for ioctl stops the audit of every ioctl command,
+        whatever dontauditxperm rule stands beside it. """
+
+    def generate(self, log, dontaudit=True, xperms=True, cil=False):
+        a = sepolgen.audit.AuditParser()
+        a.parse_string(log)
+
+        g = sepolgen.policygen.PolicyGenerator()
+        g.set_gen_dontaudit(dontaudit)
+        g.set_gen_xperms(xperms)
+        g.set_gen_cil(cil)
+        g.add_access(a.to_access())
+        return g.module.children
+
+    def test_command_only(self):
+        """ Test that only the extended permission rule is generated for
+            a denied ioctl command. """
+        rules = self.generate(xperms_zero_mixed)
+
+        self.assertEqual(len(rules), 1)
+        self.assertIsInstance(rules[0], sepolgen.refpolicy.AVExtRule)
+        self.assertEqual(rules[0].to_string(),
+            "dontauditxperm unconfined_t test_file_t:file ioctl { 0x0 0x42 };")
+        self.assertEqual(str(rules[0]).count("\n#!!!! Before Linux 5.11 "), 1)
+
+    def test_command_only_requires(self):
+        """ Test that the types and the class of a rule that stands
+            alone are required. """
+        a = sepolgen.audit.AuditParser()
+        a.parse_string(xperms_zero_mixed)
+
+        g = sepolgen.policygen.PolicyGenerator()
+        g.set_gen_dontaudit(True)
+        g.set_gen_xperms(True)
+        g.set_gen_requires(True)
+        g.add_access(a.to_access())
+
+        r = list(g.get_module().requires())[0]
+        self.assertEqual(r.types, {"unconfined_t", "test_file_t"})
+        self.assertEqual(r.obj_classes, {"file": {"ioctl"}})
+
+    def test_command_and_other_permission(self):
+        """ Test that the other denied permissions are in a dontaudit
+            rule without ioctl. """
+        rules = self.generate(xperms_and_read)
+
+        self.assertEqual([r.to_string() for r in rules],
+            ["dontaudit unconfined_t test_file_t:file read;",
+             "dontauditxperm unconfined_t test_file_t:file ioctl 0x42;"])
+        self.assertNotIn("5.11", str(rules[0]))
+        self.assertIn("\n#!!!! Before Linux 5.11 ", str(rules[1]))
+
+    def test_command_and_no_command(self):
+        """ Test that the dontaudit rule has ioctl when it was also denied
+            without a command, which no other rule can express. """
+        rules = self.generate(xperms_and_none)
+
+        self.assertEqual([r.to_string() for r in rules],
+            ["dontaudit unconfined_t test_file_t:file ioctl;",
+             "dontauditxperm unconfined_t test_file_t:file ioctl 0x42;"])
+        self.assertNotIn("5.11", str(rules[0]) + str(rules[1]))
+
+    def test_no_command(self):
+        rules = self.generate(xperms_none)
+
+        self.assertEqual([r.to_string() for r in rules],
+            ["dontaudit unconfined_t test_file_t:file ioctl;"])
+
+    def test_without_xperms(self):
+        """ Test that the rule is for ioctl when no extended permission
+            rules were asked for. """
+        rules = self.generate(xperms_zero_mixed, xperms=False)
+
+        self.assertEqual([r.to_string() for r in rules],
+            ["dontaudit unconfined_t test_file_t:file ioctl;"])
+
+    def test_allow(self):
+        """ Test that an allowxperm rule comes with its allow rule,
+            without which it allows nothing. """
+        rules = self.generate(xperms_and_read, dontaudit=False)
+
+        self.assertEqual([r.to_string() for r in rules],
+            ["allow unconfined_t test_file_t:file { ioctl read };",
+             "allowxperm unconfined_t test_file_t:file ioctl 0x42;"])
+        self.assertNotIn("5.11", str(rules[0]) + str(rules[1]))
+
+    def test_cil(self):
+        rules = self.generate(xperms_zero, cil=True)
+
+        self.assertEqual(len(rules), 1)
+        rules[0].set_gen_cil(True)
+        self.assertEqual(rules[0].to_string(),
+            "(dontauditx unconfined_t test_file_t (ioctl file (0x0)))")
+        self.assertIn("\n;!!!! Before Linux 5.11 ", str(rules[0]))
-- 
2.56.1

