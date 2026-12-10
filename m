Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933516;
	b=AWTpwHzaAS4m6WqJiRIL7uDu/yenJgrDXLiRtKTLojxvZMDLZwDC3VAPIa5oJE2yjBWx
	 wJUq9XfLkajPRiZWEcOMRSqYT9zIX+hC2ReVG+AeR+kLMjhNxpSxZcRXvERTG7FFlauv8
	 AtgwgZoeHEpwgu8LC9icHVnCqs3usofSnxrBQp8MSuDlZMTvzXahpFuf+p1z81MWzytD3
	 cRjDNuXD+pqQ+X/jmAkCLtSxX/NbKgcV5DllN4HNNUlnn7Bd8/olH5YF/jjbOFB2KUiyV
	 eIDqm8ngzS6RejL20z1EP0DcOVN3BukYEmungrm7qdGcm4Lyq3TyzvWYVtYqbfQp2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IecDDXMDSbD4GMcX5ZW86KIfxyCFQ0DmIj49WOV7+b8=;
	b=BKnNXK1wbYFpLHBYZQG4sBxvo3cqb+oNfUoFK/ePb5c/DlDL99ET2Xm15z2xdzLdmMR5
	 Rv93KNLrN76KkM+hzlCzYmgh2Qhqu4Tkp/NGWQHE+GwWSiZrf7ihZm/qOYtM2xO7F9jso
	 3zCEOq6ndZHP6ln9eX7ViNz1NWqGHorU/AE9wdKWobfMqilKZxDE9YIYAuMgeROYrb4ee
	 ljUWuSJbqhetpezDQ6nArpKhGvy5voUBUO4Kp/mrx6/SrpXvnmTBLK7dzZDnenKOJJhdN
	 USLhvgEu62skN0DyjEKnCNUc0qicZVkO3iUcMo+wQEIKZS9S96ho5WxI+mYxPJHHqHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqUWGmb9;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D4D606A33E
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D4D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqUWGmb9
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53644ab1f7bso739391cf.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933514; x=1797538314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IecDDXMDSbD4GMcX5ZW86KIfxyCFQ0DmIj49WOV7+b8=;
        b=DqUWGmb9NZq9Ooy9bkMrnDvMC4GFq//yDMTHs4h80XCS6jNfl/4I1h9IuzarRQUqIM
         PpDw0IocFi7F+2PIBT5/50/afsE5Z8FKfa+y5a9ROxgTlvqZYs6sUA1MDDFdzu3WG/45
         80wqMHwwDGh7mjrJk6yJEo7loFGip5GN1D6kAplbnZb+GA1T6epCEVFywTQDCbFBzghC
         TtVAhH3HG5mJmzU0K3SKS227oJhBHeHVoI3etnXrImDjqoYijbTJAOcUOfgzNq5/Y3BK
         6HOitlu6tD3PgbrtJFOpX6rGiA3kietbllPe+X9OGDcYzICQFH6r9DCU4vIMepPmlG4z
         pjUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933514; x=1797538314;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IecDDXMDSbD4GMcX5ZW86KIfxyCFQ0DmIj49WOV7+b8=;
        b=Yek6xDmlIsXynsu9qDmY5bkzfPbaE7nVmf6/6WHJiWWC0aBqBjRk9jz4pzOKI/T+fq
         ji0Rhx6vK15Vcus/Ea24pVaj7woO9iGUBp2pirW5eg72OqK0q61STkKGYg3zeLIccCNd
         CSpv4da3wl2Kw1UcLv3Cb8l4z3evTud6Tok3VpWuQuppqTuHI6pmb8pEIVousbTwT4Nf
         PNMfQaUr2bGdtCopKw+ciyaQRIBNegvjBi7aOE2o4RUW8qqc40vaHsOTv8cA+INm7tpq
         RYkiaxCuJDZaHi5AJyqQIRBkY6qzSenRtcCtYvxTGHkZNBiQmZntGoG4D2e9slSTDtqi
         lBjw==
X-Gm-Message-State: APuU4Z/DzTl1VrquchuqzAYJKG+7Y0G23rMg1Pq9uhGNxIV8rcowu2LU
	LHxdGbFP9Rgp/crXDqhVEz/ANLhJmRTIts7K6VgIB0Gno6pG1biU2ZJzXf1DG7w+
X-Gm-Gg: AZFdTZeos8KfdQoynnPUioTrqXwAQ0/OsNkqFlyzF7WwvePyp7bflIKY6DkJixA89B6
	kgTG1qmzaBCwPVRoHtfd0kn9hbRwKf+5dzb+81XTv1arhAWo9AljePy6HXUopkqvOz4/wPXgVKB
	VK37YUDxgGC43BLLSdy6e/MbsH1o/1UZCP3QTyMv6a/2RWVpdTC88B19FFAsMMSF6I76x2JL+fy
	8Z+otPg5Gvwcw7XcVfWnJJNlGfTzsOzOboZffkX2F23t9t0W6gcq1ETExjmca0yN1/s4gJYIun9
	HLpZl/kJWLLuWRt2pF4CT3qgEZVN6p7DPeG70HHaL/mMBguYqwoUa9VukBBp6iWEzSMwbG5UsWa
	5afiA5ymfl0f/IpvP85Xpr0Y0bQO14W9kDv5yH4c2qS5m/5RMPMuM3awvyWMl9BRbKqc8tKPNcX
	naEo8KFzDWtiCgia2uSEWx/4W1nfRz83RY+0RN77NSKWE9FXRYhbjPekGnwAy0oay8+/Dh5g34f
	UH5B+FXVqs1bgvEqlxBCYRGdrDLjeSPbgZLmjLWR6MNjPjlm5mnxLwzy5i0AJK3iOhynq/jx9zf
	7j5+y0s3mAcqjX/18C2m7ZEMINonY+oBU7Fh/oYszEwFWhmsuy/VwnkOV2gxprnwuGZxhzavpJ3
	K2b7CYNge4g3i369NgwH3KHglqbOD86dzpgEN18ciy2szTVZqPsxS/XBP2/VsoLnPwOq81uLMWF
	Dw17G9pEq3SaZJtb3CJE48G8zRU02lqY9DBtd5FHJyM3AeWZw=
X-Received: by 2002:a05:622a:452:b0:535:fa15:554b with SMTP id d75a77b69052e-55e99197d02mr13828501cf.14.1796933514308;
        Thu, 10 Dec 2026 12:11:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eaa31csm3043186d6.19.2026.12.10.12.11.53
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
Subject: [PATCH 1/3] libselinux/tests: model digest removal in existing xattr fixtures
Date: Thu, 10 Dec 2026 15:11:37 -0500
Message-ID: <20261210201139.28215-1-stephen.smalley.work@gmail.com>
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

The substitution and match-limit fixtures simulate digest reads and
writes. Wrap fremovexattr() as well so removal updates the simulated
store instead of reaching the filesystem.

Reference: ANT-2026-H5JTK74F
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/Makefile                      |  4 ++--
 libselinux/tests/test_match_limit.c            | 16 ++++++++++++++++
 .../tests/test_substitution_restorecon.c       | 18 ++++++++++++++++++
 3 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 531c46dff62c..79b520d5bfbe 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -75,7 +75,7 @@ test-label-merge: test_label_merge.c ../src/libselinux.a
 test-substitution-hash: test_substitution_hash.c ../src/libselinux.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -pthread
 test-substitution-restorecon: test_substitution_restorecon.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -pthread
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -pthread
 
 test-readable-fallback: test_readable_fallback.c ../src/selinux_config.c ../src/libselinux.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ test_readable_fallback.c ../src/libselinux.a $(PCRE_LDLIBS) -pthread
@@ -105,7 +105,7 @@ test-policy-root-boundary: test_policy_root_boundary.c ../src/selinux_config.c .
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

