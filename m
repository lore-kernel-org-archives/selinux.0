Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758077;
	b=RhOzFSCupTZwx1u/d9TYFVXtVPz+pJmaNdoEHoLXh8GVlc8yEpBcFR+t2vetOCdDonpk
	 UEob+hqLSein0Xh/YaWJdr0FaFr2eOARaijVPjAe9939ClEjA6HiZeB8CQ6yYqp1V8LRt
	 /UpW2CPH76Jonvy/pl4IpyuGtmD8r6eYuixS4b2ZBw374zBGmZd/bN2MoXCLJLfyRgY5N
	 Mnqjd924qJYn16zxioHIjTg1UVikvfuh7VZ5Wlhck7O/MkrpH64wwwnKt5bleIxqhd1tp
	 6Fob7s6m03w0cibXTMF/rWqe5BcX/wrYeR/3KAxvs5qCDjP+ikrfeEMnP4+eg3qhpUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=niHhI1rvfuPbi242pKZxVONjMogMzZAJhBOGN+4qnLg=;
	b=RbgNuWuUzFquvimnXcmwDIlRk2BQKtqFWoHkmcPS4lXVxClQQuZz3yYRjHZQKAbTDd4t
	 oUAwZzXZ2/W89iA+ZrCrvtNrbr58DeLHJy3uMGSp+EH2v1hdHZlC0WWB0v5VSbuLas/yh
	 E5UKsseLhPkl8ogh3t7rLWxLlS5yurGLSDEVw2c2NioLJO/DIcfIJ1pOn9R/fda7MAH/g
	 tel8pYoCjqylhfg/E2LGkHGsCOzJ97JNRVcKxVTKMzMhfSRlW8GXdyGarLCYjDvKe3Yj4
	 3KqOOV2wZFDqVusXgWcv9P4xADIMDgeP+ZF5OVIM7FLkQag9rI0saQXyAePOAbug4iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Lw/5d112";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA67606A336
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA67606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lw/5d112
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949dcf80821so21325585a.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758075; x=1797362875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=niHhI1rvfuPbi242pKZxVONjMogMzZAJhBOGN+4qnLg=;
        b=Lw/5d1120Yl6U4gZGu5Sa1otDiE/Asfg0CzFRuriMQm8Go/19/LYAOAiB15gv17aD/
         Kb2BeZwhjFVjKg3nl9jxL0Xh/BWlsspn9jn8+tQGzbTtMfcjV41DPqMb6/TSq5owfVxp
         F4gKDF7JXrmv5u8TObuXQ6WfP1NVQhqY5+oL65uSaaG3kleXio9EqZD9Y6ckj7rk0LiN
         oVZSA2LewjbCGyWAa5s4dFULb3qvWXINqYrp7TKueWWVX8WZCrMMdzQXhckJ8xeMQErN
         UIT929Fw9YEdWlvzXXJkZRxKEyMbEbrT5a1x6XXRvJXa+MK92wD2NnMwi80CjnZ861Ms
         VFig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758075; x=1797362875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=niHhI1rvfuPbi242pKZxVONjMogMzZAJhBOGN+4qnLg=;
        b=UoLFxrBYAAfmKLBKxwOZoYvDEd9ZKe+PaxPzhADkGQGd/H1RVIGhNjpodHsesN0oVO
         w963cVfC9fVrwHssl5CMY+DFUArSOC431+rBIyeiNxNJboV6bP9Tc3dz8mIL1RAJqIDv
         JzcXdxf3iUSi0YGavkuceZ5rnzeJNxcH8FOknQB9oPsdxfDem7eYNSD+AGGEifpSkj5f
         nXsBsxz1UtSWP3932ozd0GtS124044Chpd4ug9GhwXjaDf1B0r5Xp21x8ZFrhW6mb1oN
         OwEvTKLbOgLWZguXbZQ0OiTGfWWe3VxxxZDqzIwc7QLl+aIn6W3flR4Ye48RSds82pgK
         quMQ==
X-Gm-Message-State: APuU4Z/q6Ra0KKaa/zQBRjkKm0AOMzAqxMHzFLuIFK6kJ0hGle4fD5r9
	h8UYLIjj7ygNRL/fd+aeb8iAKkyyyftAozgMBfdiouofIWJLSqXQKbXSNZNvtQwT
X-Gm-Gg: AZFdTZdkzMdZl1renXp20UDMcBxyQE+AIk038qFNhAbA/sMKbuK/R9aoHt0tRXMvVvZ
	BTvRq0i3wfOeY30YhJy1crVtJhq89EVVYtPkfTI2csszJh85SEHpDg4ED/i/6XGvjqItc5ZnM9N
	5qH6qzYZ5OzGUEbwkTPaYVUvLSK1Z4O/MeGH8sxkgEoGTq8b14OQl2alUE/n4rJIn0D150MiP5h
	a8QRUxlM0+ewimmv8X779+jGuFu8Bype5BiTmBrl2QZ1NW7C5xBTBf7Gf2WWzVpw1YZYEP9f4+l
	MYGbRZKZPdnxr4MtG1ERubmHzGQExDqhBlW63dS/evkcFEnAXOF0qsQ8S9hEhfta06Q/fseDSsK
	N2+6h9gmz/O6VSSGyBjW8TJKPRYfx68l8DuLjzkIc6TpBd4a+hfrP6rGNDgkzTqnnRQopaOY/jw
	mf5yHa8xerLOHulCNL6nmu4osRdWWVguC6VndDEPI25gDL/CgXxl7TCQti8eIS7L46MMJSveOqU
	6HsRdfZrEKKwCZDzonlymIPjY7LAJGkCGvVEs31kqJaikUA75LY6943pla4kPLrN4mqnZxDTEa5
	TOYPd1gsjCW9Fx2W9t7HaXcdvYclqPwXGWMjS3v82l4HQZgVYcn/b+YQ2dikkwpZ3r/MZWsgM6J
	07z1UyfCpn/AICDoXOZmAyjHabjbMLfQ+LuC19hY4o0mvzwggLtxYzlFY4ljtQN4Qf1DGSXu5eb
	74Ge9yHsSRFVTyWkd1+WiaGypuMr/+9CI6gT4ndN+3qs0YRw==
X-Received: by 2002:a05:620a:f15:b0:94a:8e4:ef1b with SMTP id af79cd13be357-94ac2efccf1mr90931385a.78.1796758075438;
        Tue, 08 Dec 2026 11:27:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac442bb74sm150685a.23.2026.12.08.11.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:27:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/2] sepolgen: validate audit operands emitted as policy identifiers
Date: Tue,  8 Dec 2026 14:27:40 -0500
Message-ID: <20261208192740.31121-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208192740.31121-1-stephen.smalley.work@gmail.com>
References: <20261208192740.31121-1-stephen.smalley.work@gmail.com>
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

Check role and type names before emitting a role rule. Apply the same
identifier checks to access-vector operands when no policy is loaded.

Reference: ANT-2026-HY4J7JPS
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolgen/src/sepolgen/audit.py | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/python/sepolgen/src/sepolgen/audit.py b/python/sepolgen/src/sepolgen/audit.py
index 6e205b36..ab27823a 100644
--- a/python/sepolgen/src/sepolgen/audit.py
+++ b/python/sepolgen/src/sepolgen/audit.py
@@ -138,6 +138,14 @@ import selinux.audit2why as audit2why
 
 avcdict = {}
 
+# The identifier token in checkpolicy/policy_scan.l.
+_policy_identifier = re.compile(r"[A-Za-z][A-Za-z0-9_-]*(?:\.[A-Za-z0-9_-]+)*")
+
+def _check_policy_identifiers(names):
+    for name in names:
+        if not _policy_identifier.fullmatch(name):
+            raise ValueError("Invalid policy identifier: %r" % name)
+
 class AVCMessage(AuditMessage):
     """AVC message representing an access denial or granted message.
 
@@ -260,6 +268,9 @@ class AVCMessage(AuditMessage):
         else:
             self.type, self.data = audit2why.analyze(scontext, tcontext, self.tclass, self.accesses)
             if self.type == audit2why.NOPOLICY:
+                # Without a policy, analyze() has not checked these operands.
+                _check_policy_identifiers([self.scontext.type, self.tcontext.type,
+                                           self.tclass] + self.accesses)
                 self.type = audit2why.TERULE
             if self.type == audit2why.BADTCON:
                 raise ValueError("Invalid Target Context %s\n" % tcontext)
@@ -329,6 +340,10 @@ class ComputeSidMessage(AuditMessage):
             self.tclass = recs[9].split("=")[1]
         except:
             raise ValueError("Split string does not represent a valid compute sid message")
+        # The role/type combination is expected to be invalid, but its
+        # individual names must be identifiers before emitting a role rule.
+        _check_policy_identifiers((self.invalid_context.role, self.invalid_context.type))
+
     def output(self):
         return "role %s types %s;\n" % (self.role, self.type)
         
-- 
2.56.1

