Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437732;
	b=1Nsdta4/NX4a8Rrr8vzMGd/ezboyWQbLRqpYId1CmEo8UddPY8LRz1vp95KBupkecod3
	 9Q0Hb1R+l7Yr4FKf0nX3HirQsNaCpMrXin4oPPU4oDsb++oPxy5AcH6sMZn/fFt8EhRvN
	 ccgck3I/HcpzsIXJw1Sno5vYOUmlpS8xWdiNT7qZLqigN+PfulbYNEpowSLyIrZbXqmFf
	 Zx3xDTOEpwv7PAZrO0O6ez5nlpCwwtOuNRoVTF4qeZ4q56v7/LEEx4uxrzEEBtY97UoFO
	 VTYXOU0DhbzxqdpZU0gC6f4SpB0ZzFCRFqR0b7Q/BngQyZtvIrmGssJ5yV4VqCQI3xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=35uMe5zTk55IDVoErUXPULTRBzw7w+VuY8azWei4CR4=;
	b=l5+yC0J1x+EXn6MUdlSf+fSnOVhgyL2l7GiECnJNyB1aRpUQ8y3fIeXrWzgz37e8grnw
	 hoZZgBEcif9ybFFLxeXdJM5OOiaMpUkWJcU2nybzVvPhKkpefj11EOsBOufPDwsJxfu0G
	 ErXMY+K2cTeP7WpiMY2l+CeBFiNdFjEdH1hC6iy/dXP9AYUWAhkEFYTPA6G/UTv3eA8IW
	 Q6jNYZowVPJa5OefcEzRJx/jMKfYsejLEJpYLMH5bmJzb2fRy0zTNZ5xDS8zf0qJ7TzM2
	 elG82+DlNbBcsplMN4MGR/EBSvcfULS41wIELocenfkEmVe68F2vvk6+HgdsHU20BvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OL86hj01;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63D5606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63D5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OL86hj01
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94a7badcc59so192379885a.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437731; x=1798042531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35uMe5zTk55IDVoErUXPULTRBzw7w+VuY8azWei4CR4=;
        b=OL86hj014tWf/axApzKRvSDY5XkRNuksQZaU9/NPg5GpLlII4NMPC1jvSk79bYoUA6
         wS4bq6uHnmUiFlrQf4LXMesUss8r4BizlBOYUcUNHDtSFqJNrVIHAMpXHCJ6HeNpk9p6
         tjaE2sMd9c9xUHXVqboS3IjvyhalZEwiEn7cRVAs4/elP/FEOzG7K6JpjlxNihsK6NvV
         /SFNPjaufkpqqoaQuYgVh9aFckPgZWmheDlaSEh9pJlb/5rZirUPc+vc2VUAUu0vnYKw
         K7GdKhN5tsDKgvo8IvWKcfly5mHu8OExx4hNLfX0lWHxvEEkdQthgoUow1z+Eh69zmhc
         /Rew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437731; x=1798042531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=35uMe5zTk55IDVoErUXPULTRBzw7w+VuY8azWei4CR4=;
        b=r9q+YKZ4qzCrSyWl6F8il15iddiMLiZ22g/lCL1SSs8i69OwxZXPcI0MvO10AySiWu
         8m6i3x+1l3KnalXSCRVIhZrsNec98ETe/G1mXqjPyJv6alm7miQmZi1Gp4WRlpTszMsj
         n8Gxfc9dDPr/OCRrnd5d/uB1FiKEAgMdlWo5/otacQUozvZcMNRFj9fz6Y1nLTVdDRVD
         u4kRRPiAwVYJEf1NVMO+Z9E400lUAJ7j3nz44cKPJjJsFV44JFSWLmuKUyLiof689T7f
         27CSCT//WSdfOLvUDuzu/mTppyQjdgsnMldcgVmeFZkIqV9C3XMiqS8CSD6XAypIYOJ7
         glRw==
X-Gm-Message-State: AB4q+uFh9a+eyskbrdnwFxkzhPhTKehfo6tN46tMEziYqD8bHNHtdRWB
	/XQyvECKVPmHN9OERPf6YFwpiIaRcdvoDOXw88mSFMwHGLhuPUj8sDTpEB0Vnxl+
X-Gm-Gg: AZFdTZdK6eyu7tbQIFCu5Rq4wMSJhc1v+q9iCbBNDJ5Dm6Cj0i5UJc2mXUKl3M06NEB
	/podsi8UYsJn2qOsx7s0EF1emti0O1unJ+UPcvFz1CVXyoF4U6myXn8BvPN4YXsL+dxUzdab7HH
	cmO9Gs2fz2dHjDjzaCzxtI9fbEMW1KM3S8yxLjK6jjbPlR2A/7ePqf+uj5P7ed+ci0ikiugJL2z
	Vf6YpLkDnDTbDVhKfftskzgQO4zNz6RM0ZL2Zt9Yg2v4k6dUIrJ8iBhct7tI+MouFIZjuwJxTLc
	v77ITNc33v0ALZCZWm0pA7RD3Ex13H+/UFGSOhVS1bXnqi5GLY9nLdAjxgrZo52DbeKtoPYYKus
	j13nZXN0tQOWAEflmZIsh13ZXQgDQ76Uged+CBbOA5cCx45rqsmOIJJhKrDC6uhqHcQAAxImtkO
	bstsdSbHwueS5WVTCga+JgqezCt4a/OEhqQvkgT1o3rFr5iLeS5h84J+mZbCoQGQ0D7b2i3XAjD
	g1qpVa6jiLwR7FQ3IRLbyhP9zug/f1RZr+6TZxqI1f5QpDt8uZlPv8/DEX+VT1gVscCWS1WEkKK
	87uNEQABtAmaMQM5n285i+A95mDxoiusQw2kt+k4JBBU6sw1m69VFvaeuZcijsNSIl7jRpGkWBO
	+9mfYYt9nxN03re+sq0sQzLuUNf6XrGMNyZ3ubv/PQ2VHvg+8B7MHUhXtv+RlxsEEfpvUCdOgAf
	QJYLJtmdHjd4W9mMWoKhkaOG4OVhDaOhDLNe4VtZJhvg7MxfbXMWRDSghTKxqJU46qRz0t
X-Received: by 2002:a05:620a:a90c:b0:94c:9bd5:fbb5 with SMTP id af79cd13be357-94d49df5e69mr437098685a.80.1797437730848;
        Wed, 16 Dec 2026 08:15:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 05/34] checkpolicy: warn when exclusions next to -self are ignored
Date: Wed, 16 Dec 2026 11:14:40 -0500
Message-ID: <20261216161510.920406-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

The warning for type sets without positive types skips every rule that
uses self or -self. For a neverallow or neverallowxperm target such as

    neverallow tb { -self -ta }:file write;

the set expands to nothing, and the assertion check takes an empty set
with -self as "every type except self". -ta has no effect, and

    allow tb ta:file write;

is reported as a violation. ~{ self -ta } is handled the same way. The
check is stricter than the rule reads, but nothing says why.

Warn about these two forms as well, and move their test cases to the ones
that have to warn. A set that uses self, like { self -ta }, is still not
reported, nor is -self next to a positive type or attribute.

checkpolicy currently also negates a type that follows -self, so
{ -self ta } is the same as { -self -ta } to it and gets the warning too.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/policy_define.c                |  6 ++++--
 checkpolicy/tests/test_negative_typeset.sh | 19 +++++++++++--------
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index 5a1990aaadf1..768debba75f7 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -1740,12 +1740,14 @@ oom:
 
 static void check_type_set(const type_set_t *set, uint32_t rule_flags)
 {
-	if (rule_flags & (RULE_SELF | RULE_NOTSELF))
+	if (rule_flags & RULE_SELF)
 		return;
 
 	if (ebitmap_is_empty(&set->types) && !ebitmap_is_empty(&set->negset) &&
 	    !(set->flags & TYPE_STAR)) {
-		if (set->flags & TYPE_COMP) {
+		if (rule_flags & RULE_NOTSELF) {
+			yywarn("type set has no positive types and matches all types except self, other exclusions are ignored");
+		} else if (set->flags & TYPE_COMP) {
 			yywarn("complemented type set has no positive types and matches all types");
 		} else {
 			yywarn("type set has no positive types and evaluates to the empty set");
diff --git a/checkpolicy/tests/test_negative_typeset.sh b/checkpolicy/tests/test_negative_typeset.sh
index ef6839c278e8..8fa4e2af900c 100644
--- a/checkpolicy/tests/test_negative_typeset.sh
+++ b/checkpolicy/tests/test_negative_typeset.sh
@@ -9,6 +9,7 @@ trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
 
 WARN_EMPTY="type set has no positive types and evaluates to the empty set"
 WARN_COMP="complemented type set has no positive types and matches all types"
+WARN_NOTSELF="type set has no positive types and matches all types except self, other exclusions are ignored"
 PASS=0
 
 write_conf() {
@@ -202,6 +203,14 @@ expect_conf_warn "neverallow complemented" 0 \
 	"neverallow ~{ -TYPE1 } self:CLASS1 ioctl;" "$WARN_COMP"
 expect_conf_warn "neverallowxperm source" 0 \
 	"neverallowxperm { -TYPE1 } self:CLASS1 ioctl 0x1;" "$WARN_EMPTY"
+expect_conf_warn "neverallow target -self with negset" 0 \
+	"neverallow TYPE1 { -self -TYPE2 }:CLASS1 ioctl;" "$WARN_NOTSELF"
+expect_conf_warn "neverallow target complemented self with negset" 0 \
+	"neverallow TYPE1 ~{ self -TYPE2 }:CLASS1 ioctl;" "$WARN_NOTSELF"
+expect_conf_warn "neverallowxperm target -self with negset" 0 \
+	"neverallowxperm TYPE1 { -self -TYPE2 }:CLASS1 ioctl 0x1;" "$WARN_NOTSELF"
+expect_conf_warn "neverallowxperm target complemented self with negset" 0 \
+	"neverallowxperm TYPE1 ~{ self -TYPE2 }:CLASS1 ioctl 0x1;" "$WARN_NOTSELF"
 expect_conf_warn "type_transition source" 0 \
 	"type_transition { -TYPE1 } TYPE2:CLASS1 TYPE1;" "$WARN_EMPTY"
 expect_conf_warn "filename type_transition source" 0 \
@@ -233,6 +242,8 @@ expect_conf_clean "neverallow -self" 0 \
 	"neverallow TYPE1 { -self }:CLASS1 ioctl;"
 expect_conf_clean "neverallow ~self" 0 \
 	"neverallow TYPE1 ~self:CLASS1 ioctl;"
+expect_conf_clean "neverallow attr -self with negset" 0 \
+	"neverallow TYPE1 { ATTR1 -self -TYPE2 }:CLASS1 ioctl;"
 expect_conf_clean "allow target self with negset" 0 \
 	"allow TYPE1 { self -TYPE2 }:CLASS1 PERM1;"
 expect_conf_clean "allow target negset with self" 0 \
@@ -241,14 +252,6 @@ expect_conf_clean "allowxperm target self with negset" 0 \
 	"allowxperm TYPE1 { self -TYPE2 }:CLASS1 ioctl 0x1;"
 expect_conf_clean "neverallow target self with negset" 0 \
 	"neverallow TYPE1 { self -TYPE2 }:CLASS1 ioctl;"
-expect_conf_clean "neverallow target -self with negset" 0 \
-	"neverallow TYPE1 { -self -TYPE2 }:CLASS1 ioctl;"
-expect_conf_clean "neverallow target complemented self with negset" 0 \
-	"neverallow TYPE1 ~{ self -TYPE2 }:CLASS1 ioctl;"
-expect_conf_clean "neverallowxperm target -self with negset" 0 \
-	"neverallowxperm TYPE1 { -self -TYPE2 }:CLASS1 ioctl 0x1;"
-expect_conf_clean "neverallowxperm target complemented self with negset" 0 \
-	"neverallowxperm TYPE1 ~{ self -TYPE2 }:CLASS1 ioctl 0x1;"
 expect_conf_clean "type_transition target self with negset" 0 \
 	"type_transition TYPE1 { self -TYPE2 }:CLASS1 TYPE1;"
 expect_conf_clean "filename type_transition target self with negset" 0 \
-- 
2.56.1

