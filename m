Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316110;
	b=QjcD+c/dMNz8DTCe2bkYMbRWhpbScBsld0fFkscC9jS6Qfi8rKEG13OzwU6cxYlkFcOF
	 qjxl+dgGLAzjw/V1Es47li+IPW2ux3vaL2hi8jr2B9itDZSHqg9SDejFvDc920Fwafx6U
	 bxDzizzD0BvWJimnNXo2RCOIZzHFgeobYROHQmlmKMty2dMzRpOK/XWMu0cMglpbK1w6f
	 gbKWlc3XHOkNZKThfckhBkNGBxA0RNKfZV/D7BLjTxwFuYPbSlhIRKDN3U2JEYjMnsAKo
	 SKSU6Vm663q/c9Kk4jCfdgFy+zlFTygEgKnTkmgoUp1Sfnmkum/WPJhGU5353inKpLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316110;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KVP2tNwS/gPFroDVwgM82Og6jcCmzR2LDkuDIijnD2Y=;
	b=Vwnfyn4zDwiaVIqvY2nr0BMCEW4xAlKtnvGe5o5Xua6cqYnX5OoMmVuQ9exaWAMHAqNQ
	 VpZ1Wmuu3EiNwGQ63Rgrms0B7U97O2pluahi3uT4U3Q3HUtsEx7bv5kqEWDGVwmGr2y7t
	 /efbxmu4kSbR6aMKQk2zitPL99mowkeQcvTv7tIz5V/lBqGmFA+34l7242VJVWaJ1ey50
	 uSO6jyE7Hgm5I2EHH5EFtVHfxQsP9GEx+lFq3qeNVP1OVkS897BfftJWsrUPu8SKu0Y9Z
	 j6gUVKoh2gm42x9XNTo4/oQXNpf/oi0rfadNZkJLQuMFmTGG4V/1H8dweHw8EDnCT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=G313FcrP;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TMtdj2Ib;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738FF606A32F
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 16:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738FF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=G313FcrP;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TMtdj2Ib
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316107;
	bh=fI9uq44kklNuT2N+KE70JuUm/lG+lj3eJohtyu9ikMA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=G313FcrP+NtlkNLhUmjsZUSkF35aDQiluH6C8Smk3JLNNJj+DjBHYBiDsTsUtbeTR
	 0ItcSOuOXHGWSMxX8xL8zHx9nhdYNq/VC04hseLc5ZWn62MGsXUVKYkjlOg74WKlfR
	 8XtSqyqYBweWX2jkUP0gYZioJ7kYJ//qxHKScav9nhBtAqEAhz5w4G5XDFUJ3/llhg
	 CkL+OU6kycsN8gngigst9Xl7rLe7qIhhLwr2bGp6nqJFWr1BKQheVuS8iu+3tyM41e
	 QKFg/9+isNOeLt/5ybFy/cnkRUtBgEDFx6vf4lp6Nt3Xr73/XAVyCTvLDOVsOqsj5K
	 ql6nJqFTewxDA==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id yh7vumXxQZi-YpcQapg7bw
  for <selinux@vger.kernel.org>;
  Thu, 03 Dec 2026 16:41:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316107; bh=fI9uq44kklNuT2N+KE70JuUm/lG+lj3eJohtyu9ikMA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=TMtdj2Ibw3nRgykBEaxL0ZkVlwcFsUZ9KLZtdOn9NUZWCsO61fqhm/v5IJ+Kz1far
	 lpMtwpEb7ICuixUpwjjghFbOsnl/AQUFefcRWCZnj8JXcDPNi+INkL5vLrvPBj32ld
	 RtUbeH7LIC+C7V2SNzO0H9I2KfzJswMtuDimjx9D4UyC1vC+xs/DUnR55nEOpMXxtB
	 rQyrbCqjdKm5HPoVSiax6DvL2fWRfBGeXqPuf9oJWsPuttPfJHeOjFH9BtDgBkWSoj
	 w1xLXQJs8TTC3TcJ9zDfAm6Rc/OatU5jXR4lOwxb855zSxOIkOJvLOYNPy7pvMI+Il
	 Yid8VB6+LrA+A==
X-Session-ID: LX1G03bHRjKfsBaLEI1r3g
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Iqb/KoMlFqJZ+HmXKAbq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id LX1G03bHRjKfsBaLEI1r3g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:41:47 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	selinux@vger.kernel.org
Subject: [PATCH] selinux: validate primary symbol count when loading policy
Date: Fri,  4 Dec 2026 01:41:47 +0900
Message-ID: <179621430413.2669974.16944159499886043558@skku.edu>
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

A policy symbol table can claim more primary names than its total number
of entries. policydb_read() accepts the inconsistent counts and
policydb_index() then allocates its value arrays from the unbounded primary
count, triggering the allocator warning for a malformed policy.

Every primary name is a symbol table entry, while aliases only increase
the entry count. Reject a primary count larger than the entry count.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer loads a malformed binary policy whose first symbol table
claims more primary names than total entries. Loading a policy through
selinuxfs requires root in the initial namespace in the tested setup.

The decoded trace is:

  WARNING in __kvmalloc_node_noprof (mm/slub.c:7151)
  policydb_read (security/selinux/ss/policydb.c:855
                 security/selinux/ss/policydb.c:3045)
  security_load_policy (security/selinux/ss/services.c:2328)
  sel_write_load (security/selinux/selinuxfs.c:557)
  vfs_write (fs/read_write.c:665)

With this patch, the malformed policy is rejected with EINVAL and the
reproducer completes without the allocator warning on fe6ff8d5d675. The
patch also builds on the current SELinux tree at 85cb16a3dcc7.

 security/selinux/ss/policydb.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policydb.c
index fe0c0792583f..40b0f7a1f7aa 100644
--- a/security/selinux/ss/policydb.c
+++ b/security/selinux/ss/policydb.c
@@ -3015,6 +3015,12 @@ int policydb_read(struct policydb *p, struct policy_file *fp)
 			goto bad;
 		nprim = le32_to_cpu(buf[0]);
 		nel = le32_to_cpu(buf[1]);
+		if (nprim > nel) {
+			pr_err("SELinux:  symbol table %u has %u primary names but only %u entries\n",
+			       i, nprim, nel);
+			rc = -EINVAL;
+			goto bad;
+		}
 
 		/* every read_f() implementation reads at least 128 bytes
 		 * for any valid entry
