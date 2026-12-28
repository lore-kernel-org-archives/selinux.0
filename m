Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492064;
	b=3JH/9H949jsLLZYQLNhh6YXNSV36WDGOc+Q+PhfxC6Y75CjkFKRVmQCKJA1eRrQecJbV
	 JjoKEyhtqbe8DxBmc4pUW4KukqmJIxNqBt2VqxI/iQIGVYj6pl24/fjzgtTiwpz+FStiN
	 wB3KdqGn/VwTtS6pcqAIBymKO8FQzyrLSYwPOn2GbQQG7Tk3jMrZL9x80f8ANsNneMuOe
	 022P3j+oQGvdn1z4/RDVUSyggCuAC4NPmnfNRnPtsV/F4/L5Mebw0D6zlukA7RTpCjgL0
	 gMY3MbeDOakGuPy1uqpItlR+1FuMpXo9MtszHZiWTiGciZdwrlNl/eAWrbPXNJK1eNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n47mJl7dlmDagZXQJu2n+lFSsgQVhz8Mpee+vQCv4G0=;
	b=3UisYXDjl/+rt1hRN8Jb/hzMYL7IiOkliKZ2pObDUNGOhaPgFrizVah2P9oUxzrPb7We
	 tiouOWdC/CmxjByugu9/aDIkwZAUhWgg0c58m7zZf3pp2Ge1bPIKIYqVnx83rPlM1tz2j
	 nnd+x4ciSxcXacHjDSgkOJGMJkReW3UcULtPp14LLzA4/u/zyyU8LyGxJKre3cLw2pYsO
	 TWACRs93/ixniyu8PHrjwAVFrSCSQcBI7XZv8MhmeUC2B6jmjO6tHD1EddREc61ZCQz0l
	 cYkJg0Hww95wMHw9jcn/LcLZiLYwepLKD8WdpTooW0HROfDVC56kKogldM4D9VKgkQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Im+ECJH3;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1702606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1702606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Im+ECJH3
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b098d8ce5so448358785a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492063; x=1799096863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n47mJl7dlmDagZXQJu2n+lFSsgQVhz8Mpee+vQCv4G0=;
        b=Im+ECJH3rJvg6wCsUdRo0gfojKJP1/3/B37kw3fNebJgBaK81BxaQyGlOUa3mLTFys
         MCOhuKNtgrRWZkiomaNfbfgc7iPJo1ssjU7RhIJz2ZA50XmOzd/Xy2gTzQitto4x6FY8
         bmU7rMib/UZB9acufbIt7Zpcl9rSvw+uoNltyYD344UoHx/6jxOSi3TTTo8MfNBMm2Tx
         ZkyGO8ylaxfWKEr3nIoL0YmuhzuoATjqrCO5H6bMGKSiy2gJcGcqy9ZtqEb4ucY0kp6L
         5tfn/cSyJPiN//cprKMfWk2741XjCLWBgry0Iuq+bG8r87lIzOJ83Bj8cvG17bJ/qbBB
         7Z9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492063; x=1799096863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n47mJl7dlmDagZXQJu2n+lFSsgQVhz8Mpee+vQCv4G0=;
        b=DseL42kc0wU7hdh7n7xj9HElx1m7H6hlXImz7Wpi5PcJDsVorkaijntrs1YsDS5S3a
         SLEcduCVzsOAzi0hNdbqJ3TK9eoU4j8bYrQ7OnvG+Uwl26hbnzbSJMyAZi2b3/N3afcL
         MebGxkwhzmAr3EJvRPjmUnzSdwdDGFqHNTYgaZGtxORdN/BYqvnUiuWP+PWQo5g8RdAt
         q6stI4yNNnf+AR+YrtVnMZq5vQWxHu3mX5IzhQDjUGQwDh4O3y0k2oBXAPx+BrQGZok0
         zFxb8UibvqQ9rDqVlccWct7pEVL+zlPVqX2I0wfn3L90uv9Wj4suTN6RDtnlf+Kzz8qF
         7Ulw==
X-Gm-Message-State: AB4q+uFu/28V4wNa9FfFbx0iaaomeh23bPpIMuJ5TPct222IDgUBFdAW
	5S2OCWUgxp38Lupx7mNdktQK8yubD3BjnSg9PEfJV9mThUurqjFelkNFN+EKXx/M
X-Gm-Gg: AZFdTZd1GLBR5Fv4KoAUgGHHClT5rS93NNcRFY1Fhpd5Gm07x7fM1nQ6FquZRncD0gT
	8eaCKO4HJV3sDuZpXNZPfyV0GJyFyg14JTI+vvnZJ9olf0pwT51GjxLcRZc1iRTdV9l6Qo6FUWC
	JpEVxCW2bm9WJiMcNGPSARHrA+kmIULcysoSC+2pbeH1gVHy+ESQUt7mzQKA+gpnA+gkCHFn1ta
	5/GYgjGmjt0KbaR/qBsCfWtQhQdt3rmd24x+L71nAIrABatEO5Hp7zlo2zgy9CYqqAzOi9Prn0w
	LYH2Xn6Q0yDnGzivh+/bfD3iWKcNM9rJFPlZ+5ztW6MPxULz9R2TsONBJNJCCiN+6t3pTx4ex2X
	C2XvqoxcK7tpDtfrLU9ZjQVPi0SKgKbkK6LjPyPtM7A9mPk/wbRaAeSGEdp7fyG6hjWdnmE48P4
	mBY8KT3W8S9BKVcXOv4BGSO7bLstR9OgIfbPNIZUqVLYKQX1YcVAJLntfL+yL9um84O68gRPpbe
	v97kmSBdnrbW2mXcnzrNS7fSKB3yMBu+g8ArNl1gBbGQ4WcF1oWuPMolYbPNZAyojxgkSs61pLq
	Isp/ux2iq0CTA+JdHuVPglM2bYoA9r6JAOdjrS51RqDZqo2xzvRUeZfWKCPiZF35zUaCYMqARL7
	u8a4rQKXD2rhBR68DDoTOOpMbpwsJ2lPLSqQsa7q1LejjCx8d/vA+Iav2BeWaLj1fw2jl3e0Zia
	6X1jCgWNnz1auqVyE+lcd30y/uaBUax83vxS8H5pSsKHXfYBvnsIBVDpLs/AWOnYe9dJfw
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3813187885a.4.1798492062418;
        Mon, 28 Dec 2026 13:07:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 055/423] libselinux: remove mismatching security.sehash before relabeling
Date: Mon, 28 Dec 2026 16:00:06 -0500
Message-ID: <20261228210648.3758819-55-stephen.smalley.work@gmail.com>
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

A walk of selinux_restorecon() that processes digests writes the digest
of the specfile entries that apply to a directory to security.sehash
once the whole walk has completed without error, and a later walk skips
a directory whose digest still matches. A digest that did not match was
left on the directory while the files below it were relabeled. If that
walk then failed or was interrupted, the old digest stayed, although it
no longer described the labels below, and a walk with the earlier
specfile entries, e.g. after a change of the policy is reverted, found
it matching and skipped the directory with the labels of the failed
walk.

Remove a digest that does not match from the directory before anything
below it is relabeled, unless SELINUX_RESTORECON_NOCHANGE is set, so
that a walk that fails cannot leave it behind.

The digests only save time and must never keep a file from being
relabeled. Writing and removing the attribute takes CAP_SYS_ADMIN in
the user namespace of the file system, which a caller that may relabel
the files of a directory need not have, and the removal can fail for
other reasons. Log a message then and relabel the subtree all the same:
if the walk completes, the new digest replaces the old one, and if it
does not, the old one stays, as before.

Document in selinux_restorecon(3) when a digest that does not match is
removed, and that only a walk that processes the digests does it: with
SELINUX_RESTORECON_SKIP_DIGEST, or without a digest requested from
selabel_open(3), a recursive relabel changes the labels and neither
looks at a digest that an earlier walk has left nor removes it, so that
this digest still matches the specfile entries of the earlier walk.
Say as well that a digest which could be neither removed nor written
stays and matches those entries again.  Say the same for setfiles and
restorecon without -D or -I in their manual pages, and that -D -I
brings the digests up to date.

The substitution and match-limit fixtures simulate the reads and writes
of digests: wrap fremovexattr() there as well, so that a removal
changes the simulated store instead of reaching the file system.

Add test_restorecon_stale_digest. It relabels a directory with one set
of specifications, then with another while the relabel of a file fails,
then with the first again: the last run has to relabel the file, and
skipped it without this change. It also checks that a run with
SELINUX_RESTORECON_NOCHANGE removes nothing, that a run that ignores
digests removes a digest that does not match as well, that the tree is
relabeled, without an error, if the digest cannot be removed, and that
a run with SELINUX_RESTORECON_SKIP_DIGEST relabels and neither reads
nor removes a digest.

Reference: ANT-2026-H5JTK74F
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/selinux_restorecon.3      |  36 +-
 libselinux/src/selinux_restorecon.c           |  39 ++-
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |  10 +-
 libselinux/tests/test_match_limit.c           |  16 +
 .../tests/test_restorecon_stale_digest.c      | 316 ++++++++++++++++++
 .../tests/test_substitution_restorecon.c      |  18 +
 policycoreutils/setfiles/restorecon.8         |  17 +
 policycoreutils/setfiles/setfiles.8           |  17 +
 9 files changed, 462 insertions(+), 8 deletions(-)
 create mode 100644 libselinux/tests/test_restorecon_stale_digest.c

diff --git a/libselinux/man/man3/selinux_restorecon.3 b/libselinux/man/man3/selinux_restorecon.3
index 5070993a32f3..11e6b47b61a8 100644
--- a/libselinux/man/man3/selinux_restorecon.3
+++ b/libselinux/man/man3/selinux_restorecon.3
@@ -312,11 +312,43 @@ flag (provided
 .B SELINUX_RESTORECON_NOCHANGE
 is not set).
 .IP "4." 4
+A digest that does not match the specfile entries is removed from its
+directory before anything below the directory is relabeled, unless
+.B SELINUX_RESTORECON_NOCHANGE
+is set, and the new one is written once the relabeling has been completed
+successfully. Where the digest was removed, a walk that fails or is
+interrupted thus leaves no digest behind that could match an earlier set of
+specfile entries again.
+The digests only save time: a digest that matches has the walk skip its
+directory, and one that does not match never keeps a file from being
+relabeled. If it cannot be removed, a message is logged and the files are
+relabeled all the same. Writing and removing
+.IR security.sehash
+requires the
+.B CAP_SYS_ADMIN
+capability in the user namespace that the file system was mounted in, which a
+caller that may relabel the files need not have. For such a caller the digest
+stays as it is, whether the walk completes or not: it matches again once the
+specfile entries are changed back to the ones that it was made from, and a
+walk that processes the digests then skips the files below, which have the
+labels of the walk in between.
+.sp
+Only a walk that processes the digests does this. With
+.B SELINUX_RESTORECON_SKIP_DIGEST
+set, or when no digest was requested with
+.BR selabel_open (3),
+the labels are changed and a digest that an earlier walk has left is neither
+looked at nor removed: it no longer describes the labels below its directory,
+and still matches the specfile entries of that earlier walk. Use
+.B SELINUX_RESTORECON_IGNORE_DIGEST
+for a walk that has to check all the labels and to bring the digests up to
+date.
+.IP "5." 4
 .B /sys
 and in-memory filesystems do not support the
 .IR security.sehash
 extended attribute and are automatically excluded from any relabeling checks.
-.IP "5." 4
+.IP "6." 4
 By default
 .B stderr
 is used to log output messages and errors. This may be changed by calling
@@ -325,7 +357,7 @@ with the
 .B SELINUX_CB_LOG
 .I type
 option.
-.IP "6." 4
+.IP "7." 4
 Up to and including libselinux 3.11 a directory cycle was fatal:
 .BR selinux_restorecon ()
 logged an error, stopped the file tree walk and returned \-1 with
diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 1ff3da77f7e1..2a72e5ac4235 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -929,11 +929,12 @@ err:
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
@@ -941,6 +942,7 @@ static bool check_context_match_for_dir(const char *pathname,
 	uint8_t *calculated_digest = NULL;
 
 	*have_digest = false;
+	*stale_digest = false;
 
 	/* status = true if digests match, false otherwise. */
 	status = selabel_get_digests_all_partial_matches(fc_sehandle, pathname,
@@ -950,6 +952,8 @@ static bool check_context_match_for_dir(const char *pathname,
 	if (status)
 		goto free;
 
+	*stale_digest = read_digest != NULL;
+
 	/* Save digest of all matched contexts for the current directory. */
 	if (calculated_digest) {
 		assert(digest_len == SHA1_HASH_SIZE);
@@ -1504,11 +1508,12 @@ static void *selinux_restorecon_thread(void *arg)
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
@@ -1520,6 +1525,32 @@ static void *selinux_restorecon_thread(void *arg)
 				continue;
 			}
 
+			/*
+			 * A saved digest that does not match stops describing
+			 * the labels below as soon as one of them is changed,
+			 * and the new digest is only written if the whole walk
+			 * completes without error. Remove it before relabeling
+			 * so that a failed or interrupted walk cannot leave it
+			 * behind to match an earlier specification again.
+			 *
+			 * The digest only saves time and never keeps a file
+			 * from being relabeled. A caller that may relabel
+			 * the files need not have CAP_SYS_ADMIN, which
+			 * removing the digest takes. Say so and relabel them
+			 * all the same: the digest then stays, as it does in
+			 * a walk that does not process digests at all, which
+			 * never gets here.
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
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 6c69b9f5dbbe..4820fa144ab4 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -1,6 +1,7 @@
 test-restorecon-digest
 /test-restorecon-errors
 /test-restorecon-errno
+/test-restorecon-stale-digest
 /test-restorecon-exclude
 /test-restorecon-xdev
 /test-label-init-oom
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 45a513aa4e7d..8df01086e5d4 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -28,6 +28,7 @@ test-context-level: test_context_level.c ../src/libselinux.a
 
 test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-restorecon-openat2 test-mutex-init-missing
 	./test-restorecon-digest
+	./test-restorecon-stale-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
 	./test-restorecon-exclude
@@ -70,6 +71,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 clean:
 	rm -f test-context-level
 	rm -f test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs
+	rm -f test-restorecon-stale-digest
 	rm -f test-label-fallback
 	rm -f test-optional-files
 	rm -f test-default-lookup-error
@@ -105,6 +107,10 @@ test-label-init-oom: test_label_init_oom.c ../src/libselinux.a
 test-label-merge: test_label_merge.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -I../src -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ -Wl,--wrap=reallocarray $(PCRE_LDLIBS) -ldl -pthread
 
+test: test-restorecon-stale-digest
+test-restorecon-stale-digest: test_restorecon_stale_digest.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-label-fallback
 test-label-fallback: test_label_fallback.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
@@ -120,7 +126,7 @@ test-default-lookup-error: test_default_lookup_error.c ../src/selinux_config.c .
 test-substitution-hash: test_substitution_hash.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -pthread
 test-substitution-restorecon: test_substitution_restorecon.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -pthread
 
 test-readable-fallback: test_readable_fallback.c ../src/selinux_config.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ test_readable_fallback.c ../src/libselinux.a $(PCRE_LDLIBS) -pthread
@@ -150,7 +156,7 @@ test-policy-root-boundary: test_policy_root_boundary.c ../src/selinux_config.c .
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libselinux.a $(PCRE_LDLIBS) -ldl -pthread
 
 test-match-limit: test_match_limit.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=pcre2_match_8,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=pcre2_match_8,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
 
 test-avc-lock-failure: test_avc_lock_failure.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=free,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_match_limit.c b/libselinux/tests/test_match_limit.c
index aa7465f5079f..341f5a707621 100644
--- a/libselinux/tests/test_match_limit.c
+++ b/libselinux/tests/test_match_limit.c
@@ -7,6 +7,7 @@
 #include <selinux/label.h>
 #include <selinux/restorecon.h>
 #include <selinux/selinux.h>
+#include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
@@ -20,6 +21,7 @@ static char recorded[128];
 static char root[] = "/tmp/selinux-match-limit-XXXXXX";
 static char fc[256];
 static unsigned char cached[20];
+static bool cache_present = true;
 static long filesystem;
 static unsigned digest_writes;
 
@@ -27,6 +29,7 @@ int __wrap_fstatfs(int fd, struct statfs *buf);
 int __wrap_fstatfs64(int fd, struct statfs64 *buf);
 int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
 		     int flags);
+int __wrap_fremovexattr(int fd, const char *name);
 ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
 			size_t size);
 int __wrap_pcre2_match_8(const pcre2_code *code, PCRE2_SPTR subject,
@@ -70,10 +73,22 @@ ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
 {
 	(void)path;
 	assert(!strcmp(name, "security.sehash") && size >= sizeof(cached));
+	if (!cache_present) {
+		errno = ENODATA;
+		return -1;
+	}
 	memcpy(value, cached, sizeof(cached));
 	return sizeof(cached);
 }
 
+int __wrap_fremovexattr(int fd, const char *name)
+{
+	(void)fd;
+	assert(!strcmp(name, "security.sehash") && cache_present);
+	cache_present = false;
+	return 0;
+}
+
 int __real_pcre2_match_8(const pcre2_code *, PCRE2_SPTR, PCRE2_SIZE, PCRE2_SIZE,
 			 uint32_t, pcre2_match_data *, pcre2_match_context *);
 int __wrap_pcre2_match_8(const pcre2_code *code, PCRE2_SPTR subject,
@@ -294,6 +309,7 @@ static void recursive(void)
 			selinux_restorecon_set_sehandle(h);
 			injected = PCRE2_ERROR_MATCHLIMIT;
 			writes = digest_writes = 0;
+			cache_present = true;
 			int rc = selinux_restorecon_parallel(
 				dir,
 				SELINUX_RESTORECON_RECURSE |
diff --git a/libselinux/tests/test_restorecon_stale_digest.c b/libselinux/tests/test_restorecon_stale_digest.c
new file mode 100644
index 000000000000..d3c7a620fc24
--- /dev/null
+++ b/libselinux/tests/test_restorecon_stale_digest.c
@@ -0,0 +1,316 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * A directory carries the digest of the specifications that its tree was
+ * last relabeled with. A relabel with other specifications that fails must
+ * not leave that digest behind: a later run with the earlier specifications
+ * would find it matching and skip a tree that is only partly relabeled.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/vfs.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+
+#define DIGEST_SIZE 20
+#define FLAGS                                                            \
+	(SELINUX_RESTORECON_RECURSE | SELINUX_RESTORECON_IGNORE_MOUNTS | \
+	 SELINUX_RESTORECON_SET_SPECFILE_CTX)
+
+/* the digest of the one directory of the test, and the label of its file */
+static unsigned char digest[DIGEST_SIZE];
+static bool stored;
+static char label[128];
+
+static bool fail_relabel;
+static int fail_get, fail_set, fail_remove;
+static unsigned int attempts, reads, writes, removals;
+
+int __wrap_getfilecon_raw(const char *path, char **context);
+int __wrap_setfilecon_raw(const char *path, const char *context);
+ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
+			size_t size);
+int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
+		     int flags);
+int __wrap_fremovexattr(int fd, const char *name);
+int __real_fstatfs(int fd, struct statfs *buf);
+int __wrap_fstatfs(int fd, struct statfs *buf);
+int __real_fstatfs64(int fd, struct statfs64 *buf);
+int __wrap_fstatfs64(int fd, struct statfs64 *buf);
+
+/* Digests are not kept on tmpfs: have the temporary directory pass as ext4. */
+int __wrap_fstatfs(int fd, struct statfs *buf)
+{
+	int rc = __real_fstatfs(fd, buf);
+	if (!rc)
+		buf->f_type = 0xef53;
+	return rc;
+}
+
+int __wrap_fstatfs64(int fd, struct statfs64 *buf)
+{
+	int rc = __real_fstatfs64(fd, buf);
+	if (!rc)
+		buf->f_type = 0xef53;
+	return rc;
+}
+
+int __wrap_getfilecon_raw(const char *path, char **context)
+{
+	(void)path;
+	*context = NULL;
+	errno = ENODATA;
+	return -1;
+}
+
+int __wrap_setfilecon_raw(const char *path, const char *context)
+{
+	struct stat st;
+
+	assert(stat(path, &st) == 0);
+	if (!S_ISREG(st.st_mode))
+		return 0;
+	attempts++;
+	if (fail_relabel) {
+		errno = EACCES;
+		return -1;
+	}
+	assert(strlen(context) < sizeof(label));
+	strcpy(label, context);
+	return 0;
+}
+
+ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
+			size_t size)
+{
+	(void)path;
+	assert(!strcmp(name, "security.sehash"));
+	reads++;
+	if (fail_get) {
+		errno = fail_get;
+		return -1;
+	}
+	if (!stored) {
+		errno = ENODATA;
+		return -1;
+	}
+	assert(size >= sizeof(digest));
+	memcpy(value, digest, sizeof(digest));
+	return sizeof(digest);
+}
+
+int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
+		     int flags)
+{
+	(void)fd;
+	(void)flags;
+	assert(!strcmp(name, "security.sehash"));
+	assert(size == sizeof(digest));
+	if (fail_set) {
+		errno = fail_set;
+		return -1;
+	}
+	memcpy(digest, value, size);
+	stored = true;
+	writes++;
+	return 0;
+}
+
+int __wrap_fremovexattr(int fd, const char *name)
+{
+	(void)fd;
+	assert(!strcmp(name, "security.sehash"));
+	removals++;
+	if (fail_remove) {
+		errno = fail_remove;
+		return -1;
+	}
+	if (!stored) {
+		errno = ENODATA;
+		return -1;
+	}
+	stored = false;
+	return 0;
+}
+
+static char root[] = "/tmp/restorecon-stale-digest-XXXXXX";
+static unsigned int checks, failed;
+
+/* Relabel the directory with the specifications of the file. */
+static int relabel(const char *fc, unsigned int extra)
+{
+	struct selinux_opt options[] = { { SELABEL_OPT_PATH, fc },
+					 { SELABEL_OPT_DIGEST, (char *)1 } };
+	struct selabel_handle *handle;
+	int rc, saved_errno;
+
+	handle = selabel_open(SELABEL_CTX_FILE, options, 2);
+	assert(handle);
+	selinux_restorecon_set_sehandle(handle);
+	errno = 0;
+	rc = selinux_restorecon(root, FLAGS | extra);
+	saved_errno = errno;
+	/* closes the handle */
+	selinux_restorecon_set_sehandle(NULL);
+	errno = saved_errno;
+	return rc;
+}
+
+static void check(bool ok, const char *what)
+{
+	checks++;
+	if (!ok)
+		failed++;
+	printf("%s %u - %s\n", ok ? "ok" : "FAIL", checks, what);
+}
+
+static void write_specs(const char *fc, const char *type)
+{
+	FILE *fp = fopen(fc, "w");
+
+	assert(fp);
+	assert(fprintf(fp, "%s(/.*)? system_u:object_r:%s:s0\n", root, type) >
+	       0);
+	assert(fclose(fp) == 0);
+}
+
+int main(void)
+{
+	char file[128], fc_first[128], fc_second[128];
+	unsigned char first[DIGEST_SIZE];
+	unsigned int before;
+	int fd, rc;
+
+	alarm(15);
+	assert(mkdtemp(root));
+	assert(snprintf(file, sizeof(file), "%s/child", root) > 0);
+	assert(snprintf(fc_first, sizeof(fc_first), "%s.first", root) > 0);
+	assert(snprintf(fc_second, sizeof(fc_second), "%s.second", root) > 0);
+	fd = open(file, O_CREAT | O_EXCL | O_WRONLY, 0600);
+	assert(fd >= 0 && close(fd) == 0);
+	write_specs(fc_first, "first_t");
+	write_specs(fc_second, "second_t");
+
+	/* a relabel that completes leaves its digest, and the next is skipped */
+	rc = relabel(fc_first, 0);
+	check(rc == 0 && stored && writes == 1 && strstr(label, "first_t"),
+	      "a completed relabel stores a digest");
+	memcpy(first, digest, sizeof(first));
+	before = attempts;
+	rc = relabel(fc_first, 0);
+	check(rc == 0 && attempts == before && !removals,
+	      "a matching digest skips the directory and is kept");
+
+	/* nothing is removed where nothing is changed */
+	rc = relabel(fc_second, SELINUX_RESTORECON_NOCHANGE);
+	check(rc == 0 && stored && !removals &&
+		      !memcmp(digest, first, sizeof(first)),
+	      "a run that changes nothing keeps a digest that does not match");
+
+	/* a relabel with other specifications fails part way */
+	fail_relabel = true;
+	rc = relabel(fc_second, 0);
+	check(rc < 0 && errno == EACCES, "the relabel fails");
+	check(removals == 1 && !stored,
+	      "a failed relabel leaves no digest of the earlier specifications");
+	fail_relabel = false;
+	before = attempts;
+	rc = relabel(fc_first, 0);
+	check(rc == 0 && attempts == before + 1 && strstr(label, "first_t"),
+	      "the earlier specifications are applied again, not skipped");
+	check(stored && !memcmp(digest, first, sizeof(first)),
+	      "and their digest is stored again");
+
+	/* the same for a run that does not look at the digest (-I) */
+	fail_relabel = true;
+	rc = relabel(fc_second, SELINUX_RESTORECON_IGNORE_DIGEST);
+	check(rc < 0 && !stored,
+	      "a failed relabel that ignores digests leaves none either");
+	fail_relabel = false;
+
+	rc = relabel(fc_first, 0);
+	assert(rc == 0 && stored);
+
+	/* the digest cannot be removed: the files are relabeled all the same */
+	before = attempts;
+	fail_remove = EPERM;
+	rc = relabel(fc_second, SELINUX_RESTORECON_COUNT_ERRORS);
+	check(rc == 0 && attempts == before + 1 && strstr(label, "second_t"),
+	      "the files are relabeled if the digest cannot be removed");
+	check(selinux_restorecon_get_skipped_errors() == 0,
+	      "and that is not counted as an error");
+	check(stored && memcmp(digest, first, sizeof(first)),
+	      "the completed relabel replaces the digest");
+
+	/* it only stays if the relabel fails as well */
+	rc = relabel(fc_first, 0);
+	assert(rc == 0 && stored && !memcmp(digest, first, sizeof(first)));
+	before = attempts;
+	fail_relabel = true;
+	rc = relabel(fc_second, 0);
+	check(rc < 0 && errno == EACCES && attempts == before + 1,
+	      "the relabel is tried and its failure is the one reported");
+	check(stored && !memcmp(digest, first, sizeof(first)),
+	      "the digest that could not be removed is still there");
+	fail_relabel = false;
+	fail_remove = 0;
+
+	/* a relabel that does not process digests leaves one where it is */
+	before = removals;
+	reads = 0;
+	rc = relabel(fc_second, SELINUX_RESTORECON_SKIP_DIGEST);
+	check(rc == 0 && strstr(label, "second_t"),
+	      "a relabel without digests changes the labels");
+	check(!reads && removals == before && stored &&
+		      !memcmp(digest, first, sizeof(first)),
+	      "and neither reads nor removes the digest of an earlier run");
+
+	/* a relabel that completes stores the digest of the new specifications */
+	rc = relabel(fc_second, 0);
+	check(rc == 0 && stored && memcmp(digest, first, sizeof(first)) &&
+		      strstr(label, "second_t"),
+	      "a completed relabel stores the digest of the new specifications");
+
+	/* the digest cannot be read: the files are relabeled all the same */
+	before = attempts;
+	fail_get = EACCES;
+	rc = relabel(fc_second, SELINUX_RESTORECON_COUNT_ERRORS);
+	check(rc == 0 && attempts == before + 1,
+	      "the directory is not skipped if its digest cannot be read");
+	rc = relabel(fc_first, SELINUX_RESTORECON_COUNT_ERRORS);
+	check(rc == 0 && attempts == before + 2 && strstr(label, "first_t"),
+	      "the files are relabeled if the digest cannot be read");
+	check(selinux_restorecon_get_skipped_errors() == 0,
+	      "and that is not counted as an error");
+	fail_get = 0;
+	check(stored && !memcmp(digest, first, sizeof(first)),
+	      "the completed relabel stores its digest");
+
+	/* the digest cannot be written: the files are relabeled all the same */
+	before = attempts;
+	fail_set = ENOSPC;
+	rc = relabel(fc_second, SELINUX_RESTORECON_COUNT_ERRORS);
+	check(rc == 0 && attempts == before + 1 && strstr(label, "second_t"),
+	      "the files are relabeled if the digest cannot be written");
+	check(selinux_restorecon_get_skipped_errors() == 0,
+	      "and that is not counted as an error");
+	check(!stored, "no digest is left that does not match the labels");
+	fail_set = 0;
+	rc = relabel(fc_second, 0);
+	check(rc == 0 && attempts == before + 2 && stored,
+	      "the next relabel is not skipped, and stores the digest");
+
+	assert(unlink(file) == 0);
+	assert(rmdir(root) == 0);
+	assert(unlink(fc_first) == 0);
+	assert(unlink(fc_second) == 0);
+	return failed ? 1 : 0;
+}
diff --git a/libselinux/tests/test_substitution_restorecon.c b/libselinux/tests/test_substitution_restorecon.c
index 2f9406db9755..685d90e982e6 100644
--- a/libselinux/tests/test_substitution_restorecon.c
+++ b/libselinux/tests/test_substitution_restorecon.c
@@ -33,6 +33,7 @@ ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
 			size_t size);
 int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
 		     int flags);
+int __wrap_fremovexattr(int fd, const char *name);
 
 int __real_fstatfs(int fd, struct statfs *buf);
 int __wrap_fstatfs(int fd, struct statfs *buf)
@@ -88,6 +89,23 @@ ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
 	errno = ENODATA;
 	return -1;
 }
+int __wrap_fremovexattr(int fd, const char *name)
+{
+	struct stat sb;
+	assert(!strcmp(name, "security.sehash"));
+	assert(fstat(fd, &sb) == 0);
+	assert(pthread_mutex_lock(&lock) == 0);
+	for (unsigned i = 0; i < nentries; i++) {
+		if (entries[i].ino == sb.st_ino) {
+			entries[i] = entries[--nentries];
+			assert(pthread_mutex_unlock(&lock) == 0);
+			return 0;
+		}
+	}
+	assert(pthread_mutex_unlock(&lock) == 0);
+	errno = ENODATA;
+	return -1;
+}
 int __wrap_fsetxattr(int fd, const char *name, const void *value, size_t size,
 		     int flags)
 {
diff --git a/policycoreutils/setfiles/restorecon.8 b/policycoreutils/setfiles/restorecon.8
index 989a6e7a68d9..caa532bc41a7 100644
--- a/policycoreutils/setfiles/restorecon.8
+++ b/policycoreutils/setfiles/restorecon.8
@@ -275,6 +275,23 @@ parameters. See
 .BR selinux_restorecon (3)
 for further details.
 .sp
+The digests only save time: a digest that matches has the directory skipped,
+and one that does not match never keeps a file from being relabeled, also
+where it cannot be removed. They
+are stored and removed only by a process with the
+.B CAP_SYS_ADMIN
+capability: without it,
+.B \-D
+reports that it could not and relabels the files as required. Without
+.B \-D
+or
+.BR \-I ,
+they are neither checked nor updated: the files are relabeled as required,
+and a digest that an earlier run has left stays as it is, although it no
+longer describes the labels. Use
+.B \-D \-I
+to check all the labels and to bring the digests up to date.
+.sp
 The
 .B \-I
 option will ignore the SHA1 digest from each directory specified in
diff --git a/policycoreutils/setfiles/setfiles.8 b/policycoreutils/setfiles/setfiles.8
index 197930d7a642..71ab1841a896 100644
--- a/policycoreutils/setfiles/setfiles.8
+++ b/policycoreutils/setfiles/setfiles.8
@@ -358,6 +358,23 @@ parameters. See
 .BR selinux_restorecon (3)
 for further details.
 .sp
+The digests only save time: a digest that matches has the directory skipped,
+and one that does not match never keeps a file from being relabeled, also
+where it cannot be removed. They
+are stored and removed only by a process with the
+.B CAP_SYS_ADMIN
+capability: without it,
+.B \-D
+reports that it could not and relabels the files as required. Without
+.B \-D
+or
+.BR \-I ,
+they are neither checked nor updated: the files are relabeled as required,
+and a digest that an earlier run has left stays as it is, although it no
+longer describes the labels. Use
+.B \-D \-I
+to check all the labels and to bring the digests up to date.
+.sp
 The
 .B \-I
 option will ignore the SHA1 digest from each directory specified in
-- 
2.56.1

