Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826389;
	b=CFz2GUCK6h1Q7jZm35qrauhj8/iH6a6e2C3CxNyTYfoHQdymNibE3R51+pRwjP1y1MMa
	 r9JQ4oYrecriZ96w1eZpbqeJiD8VIjASS1Zh/VcylYsBrk3sNjUcT/udj6oTa9jqLg4eV
	 BLmAKaHrC8dDYFID2c0jvECw94yRYTAGi82TySHC/pX964l8Q4qEnPWf1zGHGIiowEXip
	 ylEf9JiUQngOxvPe81GcqGhUuyrMS5LUzAxubI3JgppRopSJReq3T2qDAujWeamXKWGJe
	 J0IJoe1IiJhB1NPcN+0UClhNeMiacuCTBP3xG1f5XCwc+nsh8Z2M5/sVgrW3emE+QwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3yFid8Dd7UynzXET8Q67/5RJvaOjO1yoB4plE6jtJ9s=;
	b=AwQ2ML0KgS6lQ4C2ofeNW3flBMe1F51UpW7kPBD0heUBuifzookdUQ/J5nbtL+La2Ihj
	 xoTQh/aX2erHz81QZ57LCZ1kv6YIV2Pspl84e5e/IIY7+7xAk1qhu8qMFDepSAz7n4NdA
	 fsRQCmzR2Fz98ulnquzxqS4XXiX3bnUyADrL9Bj40jgvj6WiUXw9TROfPmXKnr0Dw6pP0
	 LJ0FU/RESx/YM04TtFmX1/+fKJwHAHzQpuKxH9yQLn4CrmkShC92tE8kPq1eWcr0Wrj8i
	 aAYdxiHbz/MA4KMJ/FPsr48JfJnuDOGEm4QcLn37Lr49g2W9tYUTTNJ/jwREGfTnEjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=loi8r5Sx;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA1B606A338
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA1B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=loi8r5Sx
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921365696d9so8301896d6.1
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826388; x=1797431188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yFid8Dd7UynzXET8Q67/5RJvaOjO1yoB4plE6jtJ9s=;
        b=loi8r5SxAMQo4rTv1kn+hdDgd/25b4Yjz38O0Xylt7TWznZKXsFt9NwICp2o/mzAsc
         PLeSQ8g3hRFZdDKNry3mY5fHSukUsPkTa2aYWdvfkJWqr1ZXVMaODdSbF0wm4dzEzM6l
         IRC4s3vxlEryankprqwh1WAHMAJccZ5CnxM7Ggloa1AEAo/GUmWEpVzOnYztUN7M8IQD
         KorNHpWQXYfITL2IErDBLPzbIrbvmL5bxYB7n53KAeGhqhgQsXP5K74Y+93Ci8I08atT
         c2/N2NiHeSbP/KcR8UkIlNk+JefZO6TRtLq9aRevh7CXJzj7jiH8AMgcfXbo9KWvaWW3
         KjAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826388; x=1797431188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3yFid8Dd7UynzXET8Q67/5RJvaOjO1yoB4plE6jtJ9s=;
        b=Uc0LN3blISXDgCq/pjWQOWVIAY7l1AxQW3BxaRZg+Wv1EZk/ApzpvFl3CxTGQIiSIS
         q7dDC5ty3cP462XNfEPy+oC9KSCvwIeN/I8uXdY2j2Are5RGNj/3XUXfHOhS9KURuhnM
         f+wp5Q0X1XKscE+kV2N3bdBw6CVjcfWcIXmLStIyUzCeCrPgVhlXlx/nW18DnTlkRgHc
         s2pgW7rN60iNUfdjxLhyNlcZmC14Yc+2OMo8r5e7IMo37bjDaSTAlQTjbbm8jcf6WMPg
         RiF7GZlzXCQX7Q60L3f7r5CR682dWHKGkZva8pC6MBHuFaJFCBUTv9c2NPi1ZcGptgDb
         sZKQ==
X-Gm-Message-State: APuU4Z/K+Nd+bvqsdIOU3ztOc5ek1OKaLxkJnDnbWd+6nfsnz97v2t/l
	RtYz6HB+IvEaTsLPo/Olrc9AMN1i1OEfkeYQSAwjnoCmtojzIL3VukbX43uu/ETK
X-Gm-Gg: AZFdTZeoViGmHgaiKJOyy++pzqZL4NaqCkDWPPmhOTvQTIZoMqQQC1km/u+QsmE+xDD
	z2eX0me6f5PjSfRE7ghQ1u4WRMZ1Pe2eOdVIGLGFgvtxNl54VE3KVqsgR+rlVpH1G2LCayAp1Ld
	OhGCPVUjkJ8YtEuzsMYU4vJdTjbJJLr+fxoCS04jg0xlDKKkSyGRfw207roPLR4G60CrWiBpCsq
	KBfHsTmlTDK1uhFSvded5HCaayhsxfBG51uv5g+MDpw8JHGsKzHuQ1feYjUW4uXBAbg2rlLNWYe
	INTwRMn6gpoJ0Y05UMl16BylCh/kZs1ikGHFGuO0ufAcMRCzFxF5MyjOP5ENqIxTZDQbSkTT9Kp
	9PU8AkELgwtc+tVRbMagY4EH11jDAA45wrk+Jj090Bk4JWiiZ1tu8EZ8cd5uPtjcgOYqvvB1/+1
	HtV7EMW/udWDEJMfO29STyA+hVHg9xRRBvqmZdhw0HC+Fvj1j6biUm8RBwarIOYt5ekbDUxxW1b
	9T0LNScMCDlg2xWF8KP6YJSmQvnOVv254LiqYqB3MTom/ubNotOd6Q1w4jT7L+b8Z5mMuafWcQT
	Mf66Rj8mcMSxNq0MKJFnu02wDEKD0KM3G/SRHXui+1C+26cPVsyLYzp62fknj+iCWZzOUWLQ5N3
	KLWPwaA/myeDRaNJVgGaKmnoXw5QQR2kOP/4wKzPB1e1xESFeL5JweZDLXEy1w2JEEZumWSwknj
	0wk2D3U/Fm1gWj0HB9z9Osqv3kTMf3TPNTn12MY3LH1lEJfQ==
X-Received: by 2002:a05:620a:4147:b0:949:5c62:e775 with SMTP id af79cd13be357-94ac2ef8769mr495876285a.15.1796826388285;
        Wed, 09 Dec 2026 06:26:28 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 04/13] libselinux: remove a mismatching security.sehash from a directory before selinux_restorecon relabels below it
Date: Wed,  9 Dec 2026 09:26:02 -0500
Message-ID: <20261209142611.127630-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
References: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-H5JTK74F
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c | 31 +++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 0cb4c878..d7799fe9 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -914,11 +914,12 @@ err:
  * Returns true if the digest of all partial matched contexts is the same as
  * the one saved by setxattr. Otherwise returns false and sets @have_digest
  * to indicate if @digest_out was set to the digest to apply after
- * relabeling this directory.
+ * relabeling this directory, and @stale_digest to indicate if the directory
+ * carries a saved digest that does not match.
  */
 static bool check_context_match_for_dir(const char *pathname,
 					uint8_t digest_out[SHA1_HASH_SIZE],
-					bool *have_digest)
+					bool *have_digest, bool *stale_digest)
 {
 	bool status;
 	size_t digest_len = 0;
@@ -926,6 +927,7 @@ static bool check_context_match_for_dir(const char *pathname,
 	uint8_t *calculated_digest = NULL;
 
 	*have_digest = false;
+	*stale_digest = false;
 
 	/* status = true if digests match, false otherwise. */
 	status = selabel_get_digests_all_partial_matches(fc_sehandle, pathname,
@@ -935,6 +937,8 @@ static bool check_context_match_for_dir(const char *pathname,
 	if (status)
 		goto free;
 
+	*stale_digest = read_digest != NULL;
+
 	/* Save digest of all matched contexts for the current directory. */
 	if (calculated_digest) {
 		assert(digest_len == SHA1_HASH_SIZE);
@@ -1488,11 +1492,12 @@ static void *selinux_restorecon_thread(void *arg)
 			}
 
 			uint8_t digest[SHA1_HASH_SIZE];
-			bool have_digest = false;
+			bool have_digest = false, stale_digest = false;
 
 			if (descend && state->setrestorecondigest &&
 			    check_context_match_for_dir(ent_path, digest,
-							&have_digest) &&
+							&have_digest,
+							&stale_digest) &&
 			    !state->ignore_digest) {
 				selinux_log(
 					SELINUX_INFO,
@@ -1504,6 +1509,24 @@ static void *selinux_restorecon_thread(void *arg)
 				continue;
 			}
 
+			/*
+			 * A saved digest that does not match stops describing
+			 * the labels below as soon as one of them is changed,
+			 * and the new digest is only written if the whole walk
+			 * completes without error. Remove it before relabeling
+			 * so that a failed or interrupted walk cannot leave it
+			 * behind to match an earlier specification again.
+			 */
+			if (stale_digest && !state->flags.nochange &&
+			    fremovexattr(rd_fd,
+					 RESTORECON_PARTIAL_MATCH_DIGEST) < 0 &&
+			    errno != ENODATA) {
+				selinux_log(
+					SELINUX_ERROR,
+					"Could not remove digest on %s: %m\n",
+					ent_path);
+			}
+
 			if (descend) {
 				if (walk_push(state, rd_fd, ent_sb.st_dev,
 					      ent_sb.st_ino, ent_pathlen) < 0) {
-- 
2.56.1

