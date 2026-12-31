Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742558;
	b=E6+/KEJv6tiVynpY4PP9zzl/9Dxvc1q30DP9SWOraVztunzPO6JNFol9iIUF1aqLDlH6
	 k9a9L6sgPow1dHlJTZy19tXOZBL49THLdekYGLWxfho6mf3+UvK8jqOgF/GVoTfXok/gF
	 qnsAd00KO+73VPKDyVm9iQEtG5HPeUlmj027RXJ3w6m0W7pp07HwZ21KhOZK0b8sh6uRn
	 GNr0hNshHO9hlyFWm001tVH6ckEOtL/QnxgoBSxV7/e50UBPPQPMkSG1yK83uawn1uAFA
	 kZz06QAHfmWmHVghkfthtb73AzG12VopFsLawremwkqNr+41z0Ytpmy+NZK9hGSnGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mh/CWB4TUkgNQP0DGs5PRfJamfDB69+NHlOzEeKjKTU=;
	b=KOEACLGg7bl7ajYr/ZpnD6I84kf1wbW63Amj2dhmLjv+4FOdKgKyolyErcxwexkK/bf0
	 67SXH0QHBnFGQnqpt1kYhHzpvgnAHpZVdvlwHMWJfIE4CgiMk/AgUu2tCidjD2kzk92Ef
	 3Non/LZAoPsImh/FMtfeN2DiOjoEXS8MflOKhYO6IfdQKovl3QEbTfdP3bFdjEALsRjQT
	 ioT2eE2cPxzOuPMIo95xXyXLJMwL2GU2PYfdJmZUP7mp1MAyJHRc9Rv0rN9Udzg+6ZJSc
	 lNi7EW0yJlnqoZ1th8ZqDY1ilFY/J8vNtfByN4QDQC5k2txKH62xOd0rSgUIJV/9jzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jx+0Mdac;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07110606A31F
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07110606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jx+0Mdac
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-95302c86c24so1039770785a.0
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742557; x=1799347357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mh/CWB4TUkgNQP0DGs5PRfJamfDB69+NHlOzEeKjKTU=;
        b=Jx+0MdacHaahkyvCZqpbPioYEdr3Yi5VXUzQtn+nu0wXpOds0hzMdul4h0w+uCmRfs
         X65cwzjbQDdvCaKQ3djFBZm9KwZoig/u+Q2jX0o/nXW1ISF/VFeNcIBaHE+9VfEmA+lF
         bPHw2/v3tn1+DLNuFaZiqfRE5nA/mrabe5T2zVm7+AdswEBV5dERxcvCnmUzoPdKi5oD
         zpnzQteEyVtBm1opdfpDluqXIEBwGyxlq4HVrkW8T0lHiRfGdyEBbq4TdPbxR/rIB3mC
         v0h5jQzL8Ab0QXI/kG/PNNz5uKHB3PvLy7gmVEK51sA57u/MlQOCKM0l4bJkm0nuxpuC
         LVxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742557; x=1799347357;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mh/CWB4TUkgNQP0DGs5PRfJamfDB69+NHlOzEeKjKTU=;
        b=bKN9v1pSFFxOW9cUsmKD0WZ5xTq/5cu04YwsDy3cfacUDeRytIoYPRxt0+eYCxHtic
         aTSGenFyvqxqfJ/pLjj1McGvdMUShQl3Ifl4EubLItYZa2rwqe/LZVIHr/86Md7S3e0n
         mQ9B98KIXMuur2adXusdD035opLsCyYIu4nbbiq0js4VWbWPQINtcT3wwS3d7jx2k+59
         sNIYidr66sSVugDoj9gWwX7ZLu2sVWQOXoOCLdBouRqA8pH0nlZB+9TfiPk1I5wXlaka
         8Lzep7Xy+C/iR3uh8Bz2ENtSVwX5XTK11SLPREQZTs7y+um5bdux8brs/NwgaylKAgbb
         14iQ==
X-Gm-Message-State: AB4q+uHI5SiQbtdi505gh0XmEeRcVXxJzxPX47oS9s+Ceg8g8n7YCGyo
	73X/sF1AXbyA7DQr+URiUBhikUGSua66hq55p8r4+bw+UTtaRRz7iAQbCOq2MUj8
X-Gm-Gg: AZFdTZeM1z+ZwNwTmGu9K9egrX24LIiEMtV+wREUQdYPvkpycsfsW3LnVj7Qh9E2nEX
	zJfrSCTBZDRDlrG63llluwUD43erqCkywPt1Y1EzpEfxqo+CFAv1EVyemZyOlRdOH6ZQDSkpFlE
	tE0r84M/5VcX04Qji8zyUbglUfzCIq2LMe9pBz03eRS361ROambV7u4ipCeBv6Q6TpNV5fe5QUa
	Wa/Tz/ES83wTelqKFTWMeFhw2oO3GIHG8F2oxEo/qGJsiUDSQ7KgxxknW/FQUImUdH/Gyh+V6Cc
	f4KwEbgXYs6JWs1CpZNpzG2GlKC+xo84ccnSAdsShHed5pmHtjQiHrZSsaDK+3ijMvPtg/jLxKf
	i5TxwB79dQ4CMbFEXtIgnYCfXL1MywDkbp2p3O1dR/e6U1vMaJ7V8wZYAFBZrf2twh5V/NLLVHj
	l7GwYlMwYPYIYK5nebHWieGuUaYshq/gq1RLY8pyT6IJxjkxv8Dtc/vdXH50BQvsLL4vcbiwT5u
	QtUpkgKicPoRjFEWABgtfr9APIU7nNB69BSY6k2zGV0amD7xlto0S53alYTT8NYxx+uQo3bJ+7u
	t6H+Pg6wefownZE1BkbvqkoMx0vkgDxGDZwQmd/ewQFB55c40eyjBY+fyUZaRhfsQbHw8+eEKP1
	sCnZ9nvccm0tHwOmg79/rk2HLZisTA4ivLoSrlkZ5Qhf/+BGXXIsKiUFSa6uIwI1cnrPEqGa5QD
	LekxKjqmrMekAllaPxD2sgIsg0ChLAnB+EagJ5maUUOh8klVNu+EzWPWjPybWn49ZCkWYc
X-Received: by 2002:a05:620a:c41:b0:952:c6c7:7309 with SMTP id af79cd13be357-9562cda2218mr5617480385a.61.1798742557043;
        Thu, 31 Dec 2026 10:42:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm2836238385a.18.2026.12.31.10.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/9] mcstrans: make the cache test work with link time optimization
Date: Thu, 31 Dec 2026 13:42:14 -0500
Message-ID: <20261231184223.539356-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

test-trans-cache-canonical counts the calls of mls_level_to_string()
with the linker's --wrap option.  The function is defined in mls_level.c
and called from mcstrans.c, and both are compiled into the test.  When
CFLAGS holds -flto, the compiler resolves that call while it optimizes
the program, the wrapper is never called, and the test fails:

  test-trans-cache-canonical: test_trans_cache_canonical.c:109:
  expect_untrans: Assertion `level_formats > before' failed.

Compile the parts of the test into objects without link time
optimization, so that the linker sees the call and wraps it.  The test
is still linked with the given flags: adding -fno-lto to the link as
well leaves the references to libsepol.a unresolved when that library
was built with -flto.

Fixes: dd0d4ac324a4 ("mcstrans: cache only canonical translated levels from client requests")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 mcstrans/tests/Makefile | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/mcstrans/tests/Makefile b/mcstrans/tests/Makefile
index d4157cba8030..6ae3c0036bd8 100644
--- a/mcstrans/tests/Makefile
+++ b/mcstrans/tests/Makefile
@@ -64,10 +64,24 @@ test: test-domains-range
 test-domains-range: test_domains_range.c ../src/mcstrans.c ../src/mls_level.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(PCRE_CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(S0_MODIFIERS_WRAPS)) -lselinux $(PCRE_LDLIBS) $(LDLIBS_LIBSEPOLA)
 
+# mls_level_to_string() is wrapped.  mls_level.c, which defines it, and
+# mcstrans.c, which calls it, are both parts of the test, and with link time
+# optimization the linker does not get to wrap such a call: compile the
+# parts without it.  The link keeps the given flags, as libsepol.a may hold
+# objects that need them.
 TRANS_CACHE_WRAPS = is_selinux_mls_enabled selinux_translations_path mls_level_to_string
+TRANS_CACHE_OBJS = trans-cache-test.o trans-cache-mcstrans.o trans-cache-mls_level.o
+TRANS_CACHE_COMPILE = $(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(PCRE_CFLAGS) -fno-lto -c -o $@ $<
+trans-cache-test.o: test_trans_cache_canonical.c
+	$(TRANS_CACHE_COMPILE)
+trans-cache-mcstrans.o: ../src/mcstrans.c
+	$(TRANS_CACHE_COMPILE)
+trans-cache-mls_level.o: ../src/mls_level.c
+	$(TRANS_CACHE_COMPILE)
+
 test: test-trans-cache-canonical
-test-trans-cache-canonical: test_trans_cache_canonical.c ../src/mcstrans.c ../src/mls_level.c $(LIBSEPOLA)
-	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(PCRE_CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(TRANS_CACHE_WRAPS)) -lselinux $(PCRE_LDLIBS) $(LDLIBS_LIBSEPOLA)
+test-trans-cache-canonical: $(TRANS_CACHE_OBJS) $(LIBSEPOLA)
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(TRANS_CACHE_WRAPS)) -lselinux $(PCRE_LDLIBS) $(LDLIBS_LIBSEPOLA)
 
 S0_MODIFIERS_WRAPS = is_selinux_mls_enabled selinux_translations_path
 test: test-s0-modifiers
@@ -96,4 +110,4 @@ clean:
 	rm -f test-whitespace
 	rm -f test-domains-range
 	rm -f test-stray-separators
-	rm -f test-trans-cache-canonical
+	rm -f test-trans-cache-canonical $(TRANS_CACHE_OBJS)
-- 
2.56.1

