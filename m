Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492034;
	b=ns479gMZQeBfqkD/qCtlquBrNw42cHtsO7Xp+yIq3swJ87HnuhRFVbD1malAFYsUIaqO
	 MKtZDu2C/IMBwT9vX4dxnMwp7UkQKu+KLM1C8tooHflWq2QWkYmAGk+jmv9Ho9H6yQuw6
	 rUjhPxYRwZLOMyILNd8NBy9JCJRaDkKGNjeTLBWAa5Y02FthkmdoAOvqNXpn1FP4Vc3WJ
	 khPYG0u/BRIjP19z4Zqw0nHvdiLe5jNhsqxaWZUsWtV9kVUE8ZGZmDlU36lUk6BCc3fhO
	 IFDP0e6vDpZ3eq9dybm7BDAJR9Tr2+O4cS4NoLpu0r0IPR+TqVeOiYWpT48Y3VkwVqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W6rjV0tu7sCy/9KS28wHTmS/gtIl8l9znAfYZYptNKQ=;
	b=t2akEFOTOE7iYNHbEwvyRbf+Ie8fcY7bx1KCUef9Z5skDYDphdWUOSp6ZvOFe+KN4IeG
	 rkTjCw77TMLRR+yIyGuG3jsOYItPA53/wigj7nizMug10Z8tXUMwQA4PNkftOQsevqXgD
	 B/YtHlnH/tj7oFDkzboSCqS2OXBDIj5cPvBCK6vjbELRGYSmWOX2iVAY5rzWyoaMfG4WE
	 9GYugUiuTwVT014x5q3L5ai7CxvfcPd/ue+tiATvj43azVmbcnkhvOnq61z6aSepWw/Kg
	 lx1uPOu3oBSnATuNUlnnjA8xxK2hNstiQ93kxGJYBt3xll6j2h6QOm2aQI3Dts1gKnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pA89Vh0g;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702A0606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702A0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pA89Vh0g
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91f0274f88cso73069036d6.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492033; x=1799096833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6rjV0tu7sCy/9KS28wHTmS/gtIl8l9znAfYZYptNKQ=;
        b=pA89Vh0gAtqF2QFaU8jrb/Qf3PC1hyAikk/x4sQsIjxV6qeG9xDzcnXNdQBo6CGqjM
         OQ/BWoZHI41xmyTseNgUZC3lPBw5U8hPK++SLFzbOlPjGlM8lQGrP0MwmiHCd71QIiNa
         Jtmoy0wGcsgy3v4sDhcKiRDBfg2Dw5iKuPbARVh/LQ/Y9MGEsnxsoK/BhqsooIv2JuHQ
         r5d4DTnApz0W5dJbQBhSiigOn+wtm6G5/UDIJVB8UcysFDCqlapJNBBNyf64vez4PxE2
         Wk3GZImVbk+k545UfQA6lfD6qHxHVYbZX33jsdF4YHRWyUX1cIjnq9oAxGsttuIBgThG
         By3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492033; x=1799096833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W6rjV0tu7sCy/9KS28wHTmS/gtIl8l9znAfYZYptNKQ=;
        b=EwfNFTsjcSKXe6t4Fn7YbvgbtDR7nepaMrW6U/wgONuuEouZz5A8cwPF4Bb0PmV+3r
         SYm+81H9PeUw+j7lhVjiaviZP148HyGvZZD+Yq7M2u15UsVzWywhMZKJBBLLn4uPfFBY
         Y7/i8vWsniyndvA+O1nb40YwDtexbRiwCSh3gY+HejztnXZ56Z1AdqnwvFgIUT3Dh0m1
         p5siwSou1POLeo97/8EUHJLR62wnTfxiU0a4vvNlf5r4f2ObWERgKkq0TJyPoFMTKfMe
         j+O+XXJYDkRD06K5vz+hvgVTYQN3XoXNRSGzisylvYyY6QkAD+1bBkrxigqCaocBHCsk
         DK7A==
X-Gm-Message-State: AB4q+uFnPvL7te8NoqD0g1cnig4Mu/FVD/LYoDnj9V8RLl3W8cKt0+5Q
	8YRs8fJSwdm36BKhzEoN9m+XgcEHaA71IDuFIK59kcacrMpeR12edBXbW/Ps80oX
X-Gm-Gg: AZFdTZd1gotGLTmqz75J2rASWPQXTPfi4fKfHnEl8WyUVxf0Vzf56T01uJsvZ7FMb5S
	y+F8Wj26KwsftTK8D+iKVQtuqyhla+f7PETpeUM/RXPf7CtxrEdSzaWWluuOmHzqg1wX6lDMmnw
	beTuBZLmO5zofjkeS2NRgklUgwuKue36WZXoJi1GiQHCft4jqSnOxb7Tl1fimyqRlKrJDffho8W
	Tdxtzo6yURDxLLd0HAwmdihhDeX6t8SSTQ+gjXT+BSsCnC43T/CVhWSPpChKMGGucskTFDwTl75
	OFUjkTT+l+V3q0mE6Td8t7OI+No3w3v1JtZ2+v39c0iZ2+VCxpIgIwWogH4cFOCBaiPO1/u13R7
	R4bFidtZgcpGRmK2Vf94+cuSUWVqLvetgZZUtfzvVtb5xOilMt2H91MqoNncHn4HnDkcE4sP10X
	XmuD8tys+4ri+6tJDjxN8/pNzjuNuBkLs9hYv/aMuO+EzHg6ZCQr+fgbp/gZIWOMUQslOwIYHb0
	YlwKAtRBWlI9fqSh0+QOw6gGSfDuRAaTLbgWXLbdUb+NiGdCWLA/SQuwDZEnz4GBXasLsTEgTpy
	EhbkIJ0fiRmBIuRmj9rcabBeQR5+Es4GjffhJuO1LwF/fI2xLtHNdCzr5IzDvVUXjSmVNHMUEwT
	y3ZUl5s3wWrDdJ+CY6p1I1WUOUXOeC+Iijnij3/qC5LQqpVIRj5ttkkrIQLJT9SWcc0JJRaVE6s
	vD+WU1k0FiC23KJorvfeT6Kkc0j1PZzmIW0KNVWEpMKw2RK5Uc6dohEGs9I8QK5JK/ynHt
X-Received: by 2002:a05:620a:31a7:b0:95b:d226:2ad3 with SMTP id af79cd13be357-95bd2262c28mr2190530185a.38.1798492033218;
        Mon, 28 Dec 2026 13:07:13 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:12 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 006/423] sepolgen: refuse names that turn off m4 comments
Date: Mon, 28 Dec 2026 15:59:17 -0500
Message-ID: <20261228210648.3758819-6-stephen.smalley.work@gmail.com>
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

A reference policy module goes through m4 before checkmodule reads it,
with audit2allow -R -M or with the policy development Makefile.  The
comments that sepolgen writes into the module quote the log: comm, exe
and path with -v or -e, the levels of a denial that a constraint
causes.  They are inert only as long as m4 skips comments.

_check_policy_identifiers() accepts what checkpolicy takes for an
identifier, but m4 ends a word at "-" and at ".".  It reads the role
user_r-changecom, taken from a forged compute_sid record in syslog, as
user_r, "-" and its builtin changecom, which without arguments turns
comments off.  m4 then expands the rest of the module, comments
included, and runs an esyscmd() from a forged comm= field as the user
who builds the module.  Two lines written with logger were enough.

Refuse a name that has changecom as an m4 word.  It is the only builtin
that m4 expands without arguments and that affects comments; the others
were tried in its place and none has the comment text expanded.

Check the permissions of a denial whether or not a policy is loaded,
too.  audit2why.analyze() reads each of them up to the first null
character, so that it took "read\0esyscmd(...)" for read, and the whole
string was then written to the module as policy text.

Fixes: 6cda33fee9a6 ("sepolgen: validate audit operands emitted as policy identifiers")
Reference: ANT-2026-0REQ3EH1
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolgen/src/sepolgen/audit.py | 12 ++++++++-
 python/sepolgen/tests/test_audit.py   | 37 +++++++++++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/python/sepolgen/src/sepolgen/audit.py b/python/sepolgen/src/sepolgen/audit.py
index ab27823a154c..b7e280037278 100644
--- a/python/sepolgen/src/sepolgen/audit.py
+++ b/python/sepolgen/src/sepolgen/audit.py
@@ -141,10 +141,18 @@ avcdict = {}
 # The identifier token in checkpolicy/policy_scan.l.
 _policy_identifier = re.compile(r"[A-Za-z][A-Za-z0-9_-]*(?:\.[A-Za-z0-9_-]+)*")
 
+# A word as m4 reads it: unlike checkpolicy, it ends a word at "-" and ".".
+_m4_word = re.compile(r"[A-Za-z_][A-Za-z0-9_]*")
+
 def _check_policy_identifiers(names):
     for name in names:
         if not _policy_identifier.fullmatch(name):
             raise ValueError("Invalid policy identifier: %r" % name)
+        # m4 reads a reference policy module before checkmodule does, and
+        # changecom without arguments makes it expand the comments, which
+        # quote the log.
+        if "changecom" in _m4_word.findall(name):
+            raise ValueError("Policy identifier turns off m4 comments: %r" % name)
 
 class AVCMessage(AuditMessage):
     """AVC message representing an access denial or granted message.
@@ -266,11 +274,13 @@ class AVCMessage(AuditMessage):
         if (scontext, tcontext, self.tclass, access_tuple) in avcdict.keys():
             self.type, self.data = avcdict[(scontext, tcontext, self.tclass, access_tuple)]
         else:
+            # analyze() reads a permission up to its first null character only.
+            _check_policy_identifiers(self.accesses)
             self.type, self.data = audit2why.analyze(scontext, tcontext, self.tclass, self.accesses)
             if self.type == audit2why.NOPOLICY:
                 # Without a policy, analyze() has not checked these operands.
                 _check_policy_identifiers([self.scontext.type, self.tcontext.type,
-                                           self.tclass] + self.accesses)
+                                           self.tclass])
                 self.type = audit2why.TERULE
             if self.type == audit2why.BADTCON:
                 raise ValueError("Invalid Target Context %s\n" % tcontext)
diff --git a/python/sepolgen/tests/test_audit.py b/python/sepolgen/tests/test_audit.py
index b659bf3ba3f6..75a57cab046d 100644
--- a/python/sepolgen/tests/test_audit.py
+++ b/python/sepolgen/tests/test_audit.py
@@ -169,6 +169,43 @@ class TestAVCMessage(unittest.TestCase):
 
         self.assertEqual(avc.denial, True)
 
+class TestPolicyIdentifiers(unittest.TestCase):
+    sid = "Nov 14 10:00:00 host eve: %s for scontext=a:b:c tcontext=a:b:c tclass=process security_compute_sid:"
+
+    def compute_sid(self, context):
+        a = sepolgen.audit.AuditParser()
+        a.parse_string(self.sid % context)
+        return [(m.invalid_context.role, m.invalid_context.type) for m in a.compute_sid_msgs]
+
+    def test_compute_sid(self):
+        self.assertEqual(self.compute_sid("user_u:user_r:user_t"), [("user_r", "user_t")])
+        self.assertEqual(self.compute_sid("user_u:net-divert.subj:changecom_t"),
+                         [("net-divert.subj", "changecom_t")])
+
+    def test_compute_sid_not_identifier(self):
+        self.assertEqual(self.compute_sid("user_u:esyscmd(id):user_t"), [])
+        self.assertEqual(self.compute_sid("user_u:user_r:user_t;"), [])
+
+    def test_compute_sid_changecom(self):
+        """m4 takes changecom for a word of its own in each of these names"""
+        for name in ("changecom", "user_r-changecom", "changecom-user_r",
+                     "a.changecom", "a-changecom.b", "a.b-changecom-c"):
+            self.assertEqual(self.compute_sid("user_u:%s:user_t" % name), [])
+            self.assertEqual(self.compute_sid("user_u:user_r:%s" % name), [])
+
+    def avc(self, perms):
+        a = sepolgen.audit.AuditParser()
+        a.parse_string("avc: denied { %s } for pid=812 comm=\"cat\" "
+                       "scontext=user_u:user_r:user_t:s0 "
+                       "tcontext=system_u:object_r:etc_t:s0 tclass=file" % perms)
+        return [m.accesses for m in a.avc_msgs]
+
+    def test_permissions(self):
+        self.assertEqual(self.avc("read"), [["read"]])
+        self.assertEqual(self.avc("read\0esyscmd(id)"), [])
+        self.assertEqual(self.avc("read write-changecom"), [])
+
+
 class TestPathMessage(unittest.TestCase):
     def test_from_split_string(self):
         path = sepolgen.audit.PathMessage(path1)
-- 
2.56.1

