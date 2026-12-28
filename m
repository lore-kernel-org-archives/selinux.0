Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492188;
	b=l2u3qDn4Hz7bQN+HuDRW77u1RofLPPrYpKO9Id0IQMTn4mTI+FxCYvG6UEJkJ/WC/ghk
	 hzDhGJ36Ng1qQs1DmpB00JvilwhhDXwdYGydMng2dJwY30ZZVhQL6w+ntEb+wBAmxUfUR
	 uwx70O0Fp9IXBCiWFQSvsW+0EDry023+zH3YLorT3ME+AkOMQ3FCl52ZfLJEV9tA3CfCy
	 /aFJw2Wd1UDV1sAjGSXXejdLPDqRvkEmDW1HPhILKSymjUvj27ysej+sbZ8fzGfk9wC2K
	 SvXtU+RSEHtBlR4b4f7GC9omaDrPHdJcjghXcTxVLGg6yqF+CJrBCDopDiqa38O6bJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZVTMYcx2GzyvYzg0pu+3KJezI4D1YqXtXmEO83puzNw=;
	b=IVo5u1zDp7jVVrc/cNblMGLjh8ZgfLZIOBR+uojBKGQpodylCJh7SGIFvalMSILHfx3x
	 uqjXtKI0gBQKJBGWOEIgCzkwmOKpf7zHnjszAOuXvu508K1dcBw51khCbXIvjzmtjVn2T
	 /1M23TGCyAxUx4zfoqu1/VvmQ+CLpWSQmqFzqWQVT3olVn7EzRGLiBXLZh0Veb5UaG2Mm
	 JeoBb3CE2oKxPVVivORH6Ou+jufr8nnPKSUrDWqCVigJup6iWihl8Lbw8tVhkIt9UkKSM
	 Tkz2LGiuyasSugyAIj9tw4H4XVy8Fn3WovmD3S/BgO44MeXa6Y43DywKs15MHuw0e8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVuYLG9i;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE96606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE96606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVuYLG9i
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9528b562a48so671880485a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492187; x=1799096987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVTMYcx2GzyvYzg0pu+3KJezI4D1YqXtXmEO83puzNw=;
        b=nVuYLG9iOIuJ7iPP52BDpIiiSvwlUxsQJtddK39gYgq7XZI2RKH8LiWs/4uXNz55H9
         nskpnGrlHEUP1zzgqBR8n9xxDgFqHNxVU5q1Qcl84mwUYZUvwjLvelOJ6lOLQfKDH5m5
         1E/F58MLn8njLnysgUa0PKPn2VlF9pgr0kmdqHIOwE9ADQtfcCPTIubpjRPTvusrbZ0X
         yMVZ+AszUpeGVpjrQC8YuNSB0z26Lju2VSoV2gSgHWMi4H0uxIlIQ4tLdZmH032cmTBV
         axFzwxo4h4nADL/6HTPKT8dpIrF9cvc4jQvTfJ1+w8/1OP5ooysAHF8Iey8y0KqpcItJ
         hcww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492187; x=1799096987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZVTMYcx2GzyvYzg0pu+3KJezI4D1YqXtXmEO83puzNw=;
        b=WkNyzRED7ezxdqUrvom1vijT2vx/d31RAtaJiqLqYzJbG5nxwwFlB8xSWdJLt2zXAp
         RelHGsHx8PpPmC+0XAsWR9JfiULk1F/Xs1YvzTF0WbzVOoxWsoOGsR3oALP8p8mUvz+Y
         EO+pM3rYg12BKRb5xVFjVwv8Slsqth5Cb290zS8d0kYsYs6ehkrL1tYoIAPai/0w5hjF
         5ISpo7fjMNG13D3QGLNJCRszDMTvf3d5uxYGkmLbaARGbx8qmmJ104ZQcJt896+iEOD5
         Dm7A2g/T16vsJtyEBBMGmRok63Cyo1LtR9FXl7N7cADngGlLpp1vtbgT4f3H14tcnCd5
         AzoA==
X-Gm-Message-State: AB4q+uFfoMVo8En6xYOeK5TFcjEacvHjoQkCKYjxh/f1ptvFKcQTV3V0
	Nz0D75z8RJ02y36Wuxvi1GSXJQQJpI915se31izQRLfw5Fj8JOSOEd7bLF9AjZtS
X-Gm-Gg: AZFdTZfSI348Lo9Fd4vl1ysV8Mr0WI1tOkD8eSiQMh1BOzh0zebXBRfZW55Mp3MO0bS
	dM4nsLNxGPQIl31EVoJoRvN1anc9uFFF/kar2xzGJ/y5CmQmh5YhYNOQkRoKR8qIG7pOoO+2Tiu
	ibvO9d/d4LgXpFLUJYAIRRjI5y+Rct/2KXok+GhOInR5qErgGDM0qSdvEbN/uo9x9riZLKSIGI9
	j2DzvhijCEV69DUFrkCJcvTJo2kjXgMB49lzpkc1tmBr7/oEO0y+uR0vIFDwodjUly0MSGeeba1
	3Zy+38gsgW6xh5rFmRJ7h0lDBUJi1mmlDvoSIO9eIsXv8JLphSYPR7yP27sAQ/1BTQfCPfv19eZ
	5bU6wt/SiPSHbKa8W1Mi+o2GrtkzR4dt+//qRaWbfVfF8KZNDRU2ROHIdwal4nByCTslP3JwQlA
	DvQTSQmumYNLeVH6Gy6bSrbJ5+QgNNawVSipwDYA1p4PeytaWd5Ie/2LTVQ29BAf0AvREh1nBKG
	taFb3QD+LODNIe6fH5Y+xxEfgKfnqt8pg5pGPfyyZLXBCYw1Gi7fLM//KNubXM10qE/nNlg3q3d
	xBlDTlxoZtLmObWyTlnTwWdlSA3YnBJPNB+Z3Jk9PoPOgjkN1H/f3MekrmlKF9lD7qqAZFlFJ6c
	dskDSEtnEjWWeEqAse7i6ZdtCv/haaFiHDnaQisN4BTnJ60qI8agcJmj66nvrZP5K6lDkbHD/1m
	USKLT9HrFQhbTr1mIJNEKOZ7U2casB29syic1TboUAoBObdbuSHW9Emv/z9BVAuHoU1Ih8
X-Received: by 2002:a05:620a:4809:b0:93e:942f:b8b1 with SMTP id af79cd13be357-9562c5d0e9cmr3931454685a.64.1798492187381;
        Mon, 28 Dec 2026 13:09:47 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:47 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 267/423] sepolgen: comment every violated constraint in the generated policy
Date: Mon, 28 Dec 2026 16:03:38 -0500
Message-ID: <20261228210648.3758819-267-stephen.smalley.work@gmail.com>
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

For a denial that a constraint causes, audit2allow writes the
constraint as a comment above the rule.  The text that it gets for
this has one line for each constraint that the access violates, and
only the first of them is made a comment:

    #Constraint rule:
    #	mlsconstrain file { write } ((h1 domby h2 -Fail-) ); Constraint DENIED
    mlsconstrain file { read } ((h1 dom h2 -Fail-) ); Constraint DENIED

so a module for an access that violates two constraints does not
compile.  Put the comment sign before each line.

Fixes: cde05f3b6115 ("Have sepolgen return additional constraint information")
Reference: ANT-2026-BXZDFG27
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolgen/src/sepolgen/policygen.py     |  4 +-
 python/sepolgen/tests/run-tests.py            |  1 +
 .../tests/test_policygen_constraint.py        | 42 +++++++++++++++++++
 3 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 python/sepolgen/tests/test_policygen_constraint.py

diff --git a/python/sepolgen/src/sepolgen/policygen.py b/python/sepolgen/src/sepolgen/policygen.py
index b004e74035e2..080e28ce7ab9 100644
--- a/python/sepolgen/src/sepolgen/policygen.py
+++ b/python/sepolgen/src/sepolgen/policygen.py
@@ -221,7 +221,9 @@ class PolicyGenerator:
         if av.type == audit2why.CONSTRAINT:
             rule.comment += "\n%s!!!! This avc is a constraint violation.  You would need to modify the attributes of either the source or target types to allow this access." % self.comment_start
             rule.comment += "\n%sConstraint rule: " % self.comment_start
-            rule.comment += "\n%s\t" % self.comment_start + av.data[0]
+            # There is a line for each violated constraint: comment them all
+            for line in av.data[0].splitlines():
+                rule.comment += "\n%s\t%s" % (self.comment_start, line)
             for reason in av.data[1:]:
                 rule.comment += "\n%s" % self.comment_start
                 rule.comment += "\tPossible cause is the source %s and target %s are different." % reason
diff --git a/python/sepolgen/tests/run-tests.py b/python/sepolgen/tests/run-tests.py
index a87ea7965f9c..018a2ceba1da 100644
--- a/python/sepolgen/tests/run-tests.py
+++ b/python/sepolgen/tests/run-tests.py
@@ -9,6 +9,7 @@ from test_refpolicy import *
 from test_refparser import *
 from test_policygen import *
 from test_policygen_hint import *
+from test_policygen_constraint import *
 from test_policygen_xperms import *
 from test_matching import *
 from test_interfaces import *
diff --git a/python/sepolgen/tests/test_policygen_constraint.py b/python/sepolgen/tests/test_policygen_constraint.py
new file mode 100644
index 000000000000..f60f84e8bbba
--- /dev/null
+++ b/python/sepolgen/tests/test_policygen_constraint.py
@@ -0,0 +1,42 @@
+import unittest
+import selinux.audit2why as audit2why
+import sepolgen.policygen as policygen
+import sepolgen.access as access
+
+# A constraint denial is explained with a line, newline included, per violated constraint
+constraints = [
+    "mlsconstrain file { write } ((h1 domby h2 -Fail-) ); Constraint DENIED",
+    "mlsconstrain file { read } ((h1 dom h2 -Fail-) ); Constraint DENIED",
+    "constrain file { create } ((u1 == u2 -Fail-) ); Constraint DENIED",
+]
+
+class TestPolicyGeneratorConstraint(unittest.TestCase):
+    def check_commented(self, gen_cil, comment_start):
+        for count in range(1, len(constraints) + 1):
+            av = access.AccessVector(["test_src_t", "test_tgt_t", "file", "read"])
+            av.type = audit2why.CONSTRAINT
+            av.data = ["".join(c + "\n" for c in constraints[:count]),
+                       ("level (s0:c0)", "level (s0:c1)")]
+            avs = access.AccessVectorSet()
+            avs.add_av(av)
+
+            g = policygen.PolicyGenerator()
+            g.set_gen_cil(gen_cil)
+            g.add_access(avs)
+
+            self.assertEqual(len(g.module.children), 1)
+            lines = g.module.children[0].comment.split("\n")
+            for line in lines:
+                if line:
+                    self.assertTrue(line.startswith(comment_start), line)
+            for c in constraints[:count]:
+                self.assertIn(comment_start + "\t" + c, lines)
+
+    def test_constraints_commented(self):
+        """ Test that every violated constraint is printed as a comment. """
+        self.check_commented(False, "#")
+
+    def test_constraints_commented_cil(self):
+        """ Test that every violated constraint is printed as a CIL
+            comment. """
+        self.check_commented(True, ";")
-- 
2.56.1

