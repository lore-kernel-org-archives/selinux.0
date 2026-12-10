Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920787;
	b=z6MR9ZE4jgK/7kTKc2jdXujuepWGwReTijm2j5/MUPWKsCPHXiXRW0pguvVHTSDU2MBi
	 Z0+L1u1pUr0/r9H0rQiil2qhqv/XKKhzoaTjeqJ8SjOj9tZn1I6ofnzn2BdFHzpfPnHZS
	 Kdw5vnURZQwClDPvOdRXq2R+wjvBtX4mZRgV1B1y9YTpo6ncOR402SLE+41tw4I5bMVOd
	 wwdHB87GuU4f81AmtjPlTDxTJS0t4p/4K4oILUF+VIJzdVpRWc8vypYyM1gJcihG6n+Hz
	 pZXJZac5yqgMHWNvh3ZQ6V8/etNayHtOZUCiJTWO2xQNeRk/4EJZ5qgU8U8XZiXKyUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oia+hdDoqF4NTAF07SOGFzNNT9vhVHy0/kje0RkWKV4=;
	b=GAnL+GGbeK33u82603fEZ2snERGIq6aPVIyWMdpMHgtpQMaFhgyutJfPYXMuVVLbeoOv
	 ObUGju6Ej6OSj+eIwzp19ejWvRh7kXSujq42gEPG67IK/53s/SkNnS0phHIx04h8VdnCd
	 VbmvT5fwPwDS7pXQ3017xvEQYXwM/qZnYF7HcHwV/IiXPi1SEHTf/LtcfCGqYAeLb7Jh4
	 pLPoZteMRKRdq+pPW+qS188n6pOMjpn+4KPnZND4t7H2zVljmn3mW2I8FSoiq22lZynkQ
	 qe37tMZMU4KPLU3dZlE5w94xadfJuj3/muficeD/ZyefB2z9y8PFNAKfFh6vgzQER+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzSC20qN;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F061606A331
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F061606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzSC20qN
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92110499585so82926d6.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920785; x=1797525585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oia+hdDoqF4NTAF07SOGFzNNT9vhVHy0/kje0RkWKV4=;
        b=gzSC20qNH/BN8ufsyWJOTmdP3arhkRwVUHBn2iok77seXdFv0SyCN4g4o1kqiXOqxb
         08bYNrIWticEekRMiJYv3N0RA//uk7Fv8nNFyl2qashx643RYY9kqDoGnFNaUjjDZaRW
         yY9UAmOle1yxWmuqdFnR0k7Y9lqOJvC6l+1Ii+aG9GLAbFfotpdWc6hXSXaUp+dwcNAT
         qZaTnPNVwD8zF5Wlwpv91QK46C7zoF66GBY104FB192KQZa91hUr/Ec0P6JK03fwtPrt
         BEj6iAzIB8QpA9laiFdh1ur+QNPaXxaRPVqKZlNdU69C27sneA3BqKX9MK5D6r7TW0TX
         y2hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920785; x=1797525585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oia+hdDoqF4NTAF07SOGFzNNT9vhVHy0/kje0RkWKV4=;
        b=0StHRDLUmqP2tcsT14yL1g6kB/eVB9fBckBF3ocz6cF4j2dOuQGwCenjlxKV2N/2X5
         Ac0C1xNHOzF1XGmMJRWE55jBr013i19Azfyyzx9yrBtFtt2RlmprI/U3yBaVIzEdksRl
         pFirT5JH5jyuNSktKtHyX6fmUbtVyx06ZU3TtMJpIQQXKgogxAiDrEnhahEHMIKoaUNt
         JfM9ON65eGhTqCMsnzOj0cUj7BZwZm/wUD9bEaKqicM4ObQuZtXi6y1vmNTBsbI4C27d
         wgUdn7fTZP6c0bUTcgDOCLRqE5KLb/3xCpwoCOHe03rjaQ/EAE11/U78xetnaMpZvwKG
         ziSg==
X-Gm-Message-State: AB4q+uEbE1wfZL8VwbwP1QKaVRJ9nE6r2yxckYBE2vcTB4Ty0j5wa401
	ny8BWRdIzIMOFbKHlq4XqxlS1mEPHhCNGoMrUT9GXdrapUSis1dk6qk43z720fk7
X-Gm-Gg: AZFdTZdttDuNOe/TEgjiWxkirHfIG5hVTfjOGlNwMLnLft9yi2cTc64wdEzz8U0wE/g
	UEKO4BYx79HVPcfkEwjW8kEgnITTdNo17XlfPcrYtDf4KT4Suzm2CzU/xd2AEWNYA/5Zsjc3knN
	EM7d+Aomlca3zoKVUf4N9lZwNsiBuRIAEcuOjIDuOw2n3Qte2DBv8B6axkvP5JBp2cR6B/oJua7
	8WWit9/Wk8nbqO5mh3NcKhfQE6oy97KePCsM/PtpU2FRNnV5Rek9V1wZGy9fkl85yIuOs4+qL3t
	iqHwwvVmkMsTrzMcMKm37HoSdBQMF1JvkXL9sQg8WAWoujEddSF0XE+jhiKqXU8mKnqD/NCIcqH
	42ZtRvPb58pDfuXDzNF6zJsihOj6k66bUGkoVfN22eq5b7uulFrAIcEz13sclsz0ShCHVM0uVy5
	WKc8VUgQI3R/y9yjj9BZCy/nAH9ns2CF5NF/aiPoqIke42moNAxmJMMU4Z7pPG65/pBiwql1X76
	XVdYdk4tzqV1gTj/rcAqMmi7EpYI2XJCAD7l0zV7sWvshn+aBfXSjKLKiiVqnFiHjPRZm7OMMqn
	76kUzZk1/sFvbBDW8JbNwmAuU7pcA6VaE6OPcfVHbo7Dph7pMlBdIVp6Cd0t9nac1jU1EUycFoJ
	dEDdjDSCym/vLwiedgyBZKFc5Vgg0qHvwD93cR9OAjOUu9/15B6kjVGqtIBPDku1WHbbXzU5Bj3
	Tkj3XJd2mhvREey/mWYh03dLt9BOXTRuJ4zdbfOgutrOVL
X-Received: by 2002:ad4:4eeb:0:b0:91b:9496:6a11 with SMTP id 6a1803df08f44-923c36bb080mr102898566d6.29.1796920780808;
        Thu, 10 Dec 2026 08:39:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 08/35] libselinux/tests: model digest removal in existing xattr fixtures
Date: Thu, 10 Dec 2026 11:38:52 -0500
Message-ID: <20261210163920.26034-8-stephen.smalley.work@gmail.com>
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

The substitution and match-limit fixtures simulate digest reads and
writes. Wrap fremovexattr() as well so removal updates the simulated
store instead of reaching the filesystem.

Reference: ANT-2026-H5JTK74F
---
 libselinux/tests/Makefile                      |  4 ++--
 libselinux/tests/test_match_limit.c            | 16 ++++++++++++++++
 .../tests/test_substitution_restorecon.c       | 18 ++++++++++++++++++
 3 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 4f9f918a33b5..a1f8af0d5cc3 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -77,7 +77,7 @@ test-label-merge: test_label_merge.c ../src/libselinux.a
 test-substitution-hash: test_substitution_hash.c ../src/libselinux.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -pthread
 test-substitution-restorecon: test_substitution_restorecon.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -pthread
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -pthread
 
 test-readable-fallback: test_readable_fallback.c ../src/selinux_config.c ../src/libselinux.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ test_readable_fallback.c ../src/libselinux.a $(PCRE_LDLIBS) -pthread
@@ -107,7 +107,7 @@ test-policy-root-boundary: test_policy_root_boundary.c ../src/selinux_config.c .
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
-- 
2.56.1

