Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933516;
	b=XKb/GyLFuzzsniMJwV2O8VN8nV+7N4mjHOMqf7+pDp5KZfG6EiGjyYv8FCv/A+SU+Gp/
	 7ZrqtyaRogjTvSYIWYjZNwR6irBddImGVOnPLvxHC1zjxCd8H0c4n3J1DCTZZJKh7RTvU
	 n5syenI2WUHFy3dNoMLUvQllbRp02SA0j1SJG05OWZbBBUpZtl+7izC129XtZHm3JQbAg
	 AeQPQLv0fB9HwwJAfS8pq+IHcTdjMpLxvFCT4Ind+fqHJogbvxr1HQhlryIv9AFTsoFen
	 e/xDj4jRKIowlTzibGTRuxmfuf+thTZlXm4eu78nMRvm69mYfl2INjdeHGraaC92vGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KZ1bL/H+BrkO3Kt4b2XdXTHiuyoN5EX451APo/C7zr8=;
	b=cyFqwTlI4Nd/WWXMfIueyzLNkpsCeAg5rbh470UEkZTZ0A9btKb9L60wUTTeJsDu6lbE
	 kH+NdXTyQxkZ8y494tNBs3qowuhWbyqWK1kaGV8HPaNAHh5fnNYgZxAxla5/0g8ChZBwW
	 PYEkwMv7NMkzYcu8xLKAzmF1uI6Gfg+p7zoWR9fd64u2tXU9XeF7FSTxjtyWYxSRQL1Io
	 eBhwL7ERae9abEBNtqsYpOclGi5h9112jc/BX3ARyLgrH5AXCci/ewHsnVrjb/D6EFtoq
	 yEI5zaG5e6W8bheJVoaWJs1JClASipFSqI2Q4czsaHMMrb0joX75v4NYnUzVjgOIhfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0c6wC9e;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A816606A33F
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A816606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0c6wC9e
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921e1922e92so2255126d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933515; x=1797538315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZ1bL/H+BrkO3Kt4b2XdXTHiuyoN5EX451APo/C7zr8=;
        b=V0c6wC9eZH1sNBrtrPlMP5Hz1zhopPKgapfq4orNA+j7SUCW0bdTEjHE8ASlrcVAkx
         A7biU0i3rRYIgISnloR1ntaLiBqgXqXOq0+gEC+VJrox2y+9b3L9LVuprAKqcilpd1u8
         UZMdSMyo6V+P1iY47nB8y2hrIRbIAF4oo5LA+DyMc1FJ7rxc8JwAcwHc52uzhrMrfhDk
         yBqZfSLiApW0+n4rBU+nasAfWd+5snedeekJWPtMaSkgv4tss43cW6md1syahtruqvKb
         N1b13wHg22antShgpCcEzBz9dRC+i8fmTz7MNSY8mf3NtwcXRbrqXNwGsar2OrzvdsSs
         JTBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933515; x=1797538315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KZ1bL/H+BrkO3Kt4b2XdXTHiuyoN5EX451APo/C7zr8=;
        b=wnhAhLF5+25yhIcHyu6GGJM9t2zGwdHMZubwiJDR5V1G++d7UCwa2vTt9B0NuUYMKV
         k/DUYfCRCRiFnpUFg7f7IqKuVC0tBafZixvEzkiKMVsIP45ouZbsiNKSZIFv0JVeBftV
         BiqF9grB3vqTohJ4gHd56tDCtiOAkKcFucO3V3bktkH7fJ3twTK3ue1K7WbE93A+1fjT
         jtmcZ/hx0xRFXdVIc55Mve3fFIy9dppPTOtAUeG0ZXARYawxWGc54pLGhjvrxKdbY2Pw
         pOOJneK8shswhx3+IS7l6G4iKO86d0hxnIEVdr7VfFXKJqsCODYR3+1pdGv34fU6GBem
         3IDQ==
X-Gm-Message-State: AB4q+uF0XuA5R6iyfTHQRuNtdHnjVs4xEgWKt8I0ZzICil9TaCFiNdf0
	cpclKZOLTcoyZZhXRlbUo9jp2hwOjALtcAPxY8YC54HIqLyENXygCK99Z/rUExiC
X-Gm-Gg: AZFdTZfmgRnktF+BSBh9i/AaXc+bVu1EFAQt01wTmFs18vV7L6FENJQrQ/AOGVgxYUq
	vtVqmpJF88Tyx5Z7oKoPxukLbS3XQ4L8VO7HtmgHJDjGwK3kSen9qIA2VE2gLhrglyw00YiLGNr
	98JiChTs+WP45z/dEry9K/Ajcg2hnnCO8Fv1/aJKI32Y1c00KmYkCy+f/y8/OGCoIk+N40T7akR
	vXbe86+ADKDag43b41axT00stwpLPWp2PFJ0V2Ia+VxpE3dQ0m8KmmXLAaLLULiqbx4LMjOiOsR
	isE5U/YC2kWaWNeF0w8Hof769+r2e0iM9WSy8L5sh8vUM0pBGlYk520DkIXsc+Jo6wIiz+vfq6L
	bk80JDM8TgiR9ZojJIdZ/qCVXUfUhvjrhxtJq7JkXZFVmgx3nlGLoWahle3zT47160uSufYTaSz
	Mu8duWFvRScVKRSOTHvTGdMjk+BQx54osX5t33L50Uoy6ka7URqgdhuLMLdBHCVt6JDVoK7H5gy
	+QZ61Y5W4Gb3Pv+PXybODseceq31TY4st22TKhnG08XFjlnDyGqrayaG/UyiGv0vtabzz8Hi9+x
	LneP59wHPyk/+8yfw++kFGxXY9tGCwJMeN5k2Vfjv+z3+548ZnIBiIxyXltB3pbnI82tTn0yNPA
	Y8IlVX4DMTvoW4d1ui/qbVBqsWUIj+u540lUGjKG56bnlJ3+/WclT1MMimg89J/ij3/fSkVh1x6
	NzGxlnzXgPtqbSoHpN2CO/PswecuKAF1g5RnZ78pe68BypYA==
X-Received: by 2002:a05:6214:1c0d:b0:921:d3ac:379e with SMTP id 6a1803df08f44-923e575d539mr3214436d6.58.1796933515068;
        Thu, 10 Dec 2026 12:11:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eaa31csm3043186d6.19.2026.12.10.12.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:11:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/3] libselinux: remove mismatching security.sehash before relabeling
Date: Thu, 10 Dec 2026 15:11:38 -0500
Message-ID: <20261210201139.28215-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201139.28215-1-stephen.smalley.work@gmail.com>
References: <20261210201139.28215-1-stephen.smalley.work@gmail.com>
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

Remove a mismatching security.sehash from a directory before
selinux_restorecon relabels below it.

Reference: ANT-2026-H5JTK74F
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c | 31 +++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index b0745e3772f5..2689579bf781 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -902,11 +902,12 @@ err:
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
@@ -914,6 +915,7 @@ static bool check_context_match_for_dir(const char *pathname,
 	uint8_t *calculated_digest = NULL;
 
 	*have_digest = false;
+	*stale_digest = false;
 
 	/* status = true if digests match, false otherwise. */
 	status = selabel_get_digests_all_partial_matches(fc_sehandle, pathname,
@@ -923,6 +925,8 @@ static bool check_context_match_for_dir(const char *pathname,
 	if (status)
 		goto free;
 
+	*stale_digest = read_digest != NULL;
+
 	/* Save digest of all matched contexts for the current directory. */
 	if (calculated_digest) {
 		assert(digest_len == SHA1_HASH_SIZE);
@@ -1476,11 +1480,12 @@ static void *selinux_restorecon_thread(void *arg)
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
@@ -1492,6 +1497,24 @@ static void *selinux_restorecon_thread(void *arg)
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

