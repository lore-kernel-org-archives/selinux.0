Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920783;
	b=Q6jNO+XNRfzfAfNktSliDFYY5Q08vCmKarcVmOvsYNvXhemsXiFtdPJzH5OSnAXm7rSJ
	 dTxIIIcGIPM26OBa6IEhaAnMeUrv7PTt9Y9OlmQA2FrvkkLE5IKO4hMY6Y/8YVzIRmDYw
	 zKbz6cQxv07yiQG2kQ8VUtkdE2ydeEZwKx2fsPN2w6MP+0c6uLaS95dznXq3xqiuW0h+h
	 R1ZMK0Hld3j90T1QBSPocvl69m41sT/Bm4uVy5L0fO5R7mFyVfNtCMPAfB07Mi7wpaN1q
	 SaRXccQWLUY+8nqYv67/GE+0RXsr41HTP2Hwt441xUcZv6GNWG5kUqY86p9BZRUk0Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g5+kw4MtogCjazjM6D6tXrgrIwk4aw4tADuhXZfrGYM=;
	b=xXaClyWrBLrPgauyGsP/gwbRdDbZ/S3Yw+NX1Z5DBu62rf/uwxsQ/fSoSoJjV/WbU3OT
	 B+YNH+rtTOKttGSWN8jPWunZ06ZHWNp70jGDjCpIbPl2UmCRYPWtLvSCpmk/djcqYhEGE
	 gbqJ2As3MDRBbEYDn4U/ZQZdeRzOTuxpmaQazijFVBnOxU9NPSTlv4Bg/zVFKIQd8s3tS
	 sfBUpspU2U0LyVgXULMj8pQ5Bz6TK+wQ4Qw3I+NFnFWMwAa4jhxGgEibmIWA741zZj+kW
	 pgKlcmkwlJbuF2At1gEH4dU+7ZKObGmrmGcQNfssKifWQFtByJzi76kvlUy8zTPCwBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsdvH5AV;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54EB606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsdvH5AV
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-53639b8903bso12703791cf.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920782; x=1797525582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5+kw4MtogCjazjM6D6tXrgrIwk4aw4tADuhXZfrGYM=;
        b=GsdvH5AV2fvY5OBWBJzjemru+6ZJvrK+D0rps6jbucnjJZewSXWmticCb7x6h57h5S
         /VLtSnVmZQH17LZ7UtsRBCTnbPk5zYnYpBOHGSKICIh2DQ3eeJ0CY02L1RWPJaWcdOYo
         qU/5hbS90aYOu6h/m2uhyViuX8Ov05gVDzINk3ZPwM67HbRrk8hJP/fzz6BUPJib8iKP
         ec4TWXVeSKn+1eT0eNyZVoDGyzXh9Z9ryBzWgT64nm3Nd1vtZ+pTwucnLju1XgI9SfpW
         Wlq7wO7XwvkR0Vhc2YgvSS4RZDxA5pdmYmDWEzV4r2PsQylNGD9zy6+P1mzxZuoEkaTA
         XUew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920782; x=1797525582;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g5+kw4MtogCjazjM6D6tXrgrIwk4aw4tADuhXZfrGYM=;
        b=wEip7MFerh05ynWGPsD9sUFTjTOyc5oX6iVOzH2rtodrqGHFmxuNHooCqUgzDHnYTm
         OS1oUoLjKY/gcqDvzFyil2DFI9RXD3k12YTZIfoD1u5+BSyCw6JtjjKwoWJgYGr8uRSh
         acKLU+pIwRlQnqps4aIwIiTom23QjjfDcZeuoqz5LN7I24FgFTC4LTl4+KNtaIg0pK7f
         Xw6LxPhxSuHUSG4a4XtGmuFZ6gWlGX2DnPa2PUELDtbi5/MFTGqqxGd9BHkEbHCTBeKo
         tyQlq7iqKhdEPe1VJ0LGZA1l81f7XPThO7KeAemK5Ls+DymSQWwwp/uMUkMIrb6LGIa6
         z4sQ==
X-Gm-Message-State: APuU4Z9Oj1PbLjS8G8EfhssZ1XC0krAPmr3N+ueoLzA6LWirB7cLu7yu
	koTs8xqO3Qm6YA2MipYV/fRcyF5dReG9TSTKZj/6wrIbgZPfiNmwzj7vg+VfstyY
X-Gm-Gg: AZFdTZf23g6pxw6cjkBVU7uotayPzWARWbSx/9wu0QULt6pqBcIVzLbJ2qQqx9OjGZN
	1SMOq2EWlVr/gP1SbbynW0a6ods80F+/TRUJCPXUHfWJO29EIQvChuVZ5XXmSHlmk5cviTkGzcx
	yrqZyuNKEdnG8XINfBVEAq7B9vyIslRSQN8Mj3YNGhjnXdo6Q1T8SmgKBZ2JjNN6Zhq7fDG8gBZ
	nzu7qkExZ5svT8i5/rBqJAig5cDIfXprCBjmV5lwQH+BITBUqzAu2XsOhQAtjfVz4HHXM+hrCdO
	286bvzilt9joWiRWA1QhZfFHiK1HK1desIwx9noFpcl3G6/u3UWJ3hMLZDQ4KT1J8XOLR9gCo2I
	su/TjIsw31fL7pBNiHDA5wDZOo8GMdadsQr9cirv8U5cekfIml20ibpkEe0FmmVXosNornkOunX
	y/CBLN7KavG897DPToWADwKyl+SmjDScvg5cXW1tafFSeKTEQX4yW4LLmeWAtmVEn7jUHRGDKYf
	SkQK2FU541Ep/uIMaMt6xt8L1u4gwuIgrfLLrSnfE2e2FpAL/vefo7L+JaH8Z/S+VqVdmGhwAUE
	JLXn+Z7cIJc2//wb7Pm1//GvYF1++IBqyV8RcGGw445j2/FP/BLhtlgbEtD/D9XSK1jEvRS7OS6
	PnGcCgTeIrPZMQ5XMeCW+doTvlQ+SWwgYTm23tWJX83ElQqM4vhYs4Jk7J+CRzZQu60RZ3nfhxK
	K5c9xGRvt4QFXn4pX4w2Y1H3IE0CtDQHws63T7k4Oie/R8
X-Received: by 2002:a05:622a:4085:b0:536:6fc4:41fe with SMTP id d75a77b69052e-55e8aa6616dmr50453621cf.29.1796920781263;
        Thu, 10 Dec 2026 08:39:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 09/35] libselinux: remove a mismatching security.sehash from a directory before selinux_restorecon relabels below it
Date: Thu, 10 Dec 2026 11:38:53 -0500
Message-ID: <20261210163920.26034-9-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

