Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438214;
	b=ffl5Xvtpl1wxB8YsCm7iPTQ28bdpysZIEyQtrzTskVWaFSuFQR7SmPrLlYGcXknlTQ+9
	 dmiNnb0REB4KbcXpQ9qeAS43ko1kUp2wLB5ayO1FsvDMH+YOKd+iWb5MKYpzsdigObZ76
	 6msovhhXBAfF1eXumynkjcUWkQHu9pm/CklHjjt7berk/ySz2/OVMqNQ/bYOl4paxuPaH
	 t/u4kFyjWx/abLhfI5zdcW+t1XEwH+79EwJxmKU3F8x0VXz4GuDSaYobzo2eIYUe47EuZ
	 UO/q+IKGeh5LAXWu4FgVk0y+a+//bgR364tfykpJ9g2FLsFLmEFqu406CnDu0tqtwLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PYgzOFrJIpW2QXhV7b27jI3ACqX1kXfEUIko8t9bqlM=;
	b=J2edtemfGcbIeDv2FoExQK3ApKNjYdNjs8GCt8689lxiOR6OSkU+v4i1kdMeQaDbKwiB
	 Hi/8zt1wkcxT59ZW6802UqDhOJ8wzl5FRuG5rk9BD+q26LRtYzpznCP9e313ps6Av5rrC
	 g0qvmj1IWhG2MmNr817qnpm2DdX71gcwnQvzzyrFfUw7FRZ9j09um/E9AEXlHKShtgGe9
	 doS/7aS8j80+LyscC1y8I4Mo/KiDZDvbWvFaKkq2bdrpeyqyfBj54WEg23nuyXw5w1teo
	 DhjAM+FLaKMA73e1Wq44MogdR73QSTiGkC2do/wkB0f0v7I11Bltz6pijnfGVBdXhpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joA6A+VT;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1121606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1121606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joA6A+VT
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5603e0fe3bcso11981281cf.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438212; x=1798043012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PYgzOFrJIpW2QXhV7b27jI3ACqX1kXfEUIko8t9bqlM=;
        b=joA6A+VT8DGOoZtIJSPh0jcS8Cx6pNe4fKSZZU7L1XczZURBTcuVNnpYTLm1zaNWwz
         Q3bjOP7czZ/c838eCHvphm1dNgWaAFTt4cN97O8VCwbNwHQx5EK3pJdwykoH1m/0IBN9
         VbV0ttIZLcCcV5pUP0VU+r3awfSjApWtCL34oZ8WzU0H84rHgd6sGNft1QOQzHC9sgC4
         s/vh2cHivZpoHs89io9AVWrLCFBag3qLzP/uqm79cVs8bGim8HtvY18jM/UZIz2BtcdG
         Y/m8I+h3aQEDPK0O//F5uDcHym539jzdEeMQT1+9nC0CKZdT3bgd4L+rbsWsj1EgxPmD
         ItNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438212; x=1798043012;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PYgzOFrJIpW2QXhV7b27jI3ACqX1kXfEUIko8t9bqlM=;
        b=ltARRN47x01n9bhKaxQTOHNUoUjVIhytuu6Vfn2wkF+BeiEKdNRFiCzngu0oUbjaQK
         TxCLlqi73+O6K/OFmEfL1fB25Z+3oTpd9xi/0xapHv93QHobn9FuKE213uXPS7KriG+3
         SoACvNQM10lM64WOl4qkwbir2y7C+1DoGJjN6oNHMqKzFgNqnMt94J60vTytYAiOS4UV
         tbhvFax8eUF20rhmRrojcNbNb/GdjUR6hPwzWP03QdeC1mdFTc8z4zxm8U3/8773qe+R
         enYnpQ+xhfuMPj9QGqJZQG2lBy2SdfC4zXQrfs7RDdkHCQ/Yg7oGM3QZjMDpZUTJ0Nqx
         W8XQ==
X-Gm-Message-State: AB4q+uHrG6aM2qQChRFwLokb35IwFhrC6SYfKRV0owLGHSqdCpBh1L1b
	gkBCpVxipUQ/JR28nVVm3ZDJW368ZdD9tnRYvjh8C1PcRV6CeUkeX5K6kKm9k5dl
X-Gm-Gg: AZFdTZdrJFurvV/H+XHsi8K5O6AeyjW/K+UPWj99itE7VmEqBez+LT94vKyzQj2hnPo
	8m9k7nShwUAjqUj8QdPBZMXdOpJzYWGsaxrotsobXfvIrXpJNatITPuEeOTuncOUhqOMr610j1R
	FUireDmQuNSRaos3p0YT4KiWiYHhiCg/t4spDLdOB10S3Uf7NvJ03k0YxbLCTpK46pqjzwfOfOT
	fryBop41ZC6qsT7JTKrSRICsgolgQQaRzFt+2O5fnnPF+rGyiFvMyUljDaaia7wBl0cB1q5h8ci
	zsYvFZ0POeT16p8aeMrUeYL0De9mbTsGTRSqjVG/PHyIPjJ49zG5H42SmEG0roAKWsKYM+9QbR3
	mdvGGEuUZ1snKByuf5hoRPIek0AHxZ7zBPSicAm+JAKAe8a8pwe2yjhtte4OIlIiruF45fZkzVl
	FGRkNmCzJpJwyp6nNRcZY18SKXFwV4AZ9HZ2KF7CPqyz0GOtd5gsandIM6nHedlo9NxmWlWgM9x
	M8yVpOhR8C2MZHOKHqkqALr3o64YslHJDxUiBvzDOxFq+M9NRNavUJcgbbQyqoMlSKLRAmf+7l5
	BncyKzPvJ8CAAi4cnNGur3GaTbcpFvkCN3h8b0Pkl00tRksdQe27yaUq+qL+EcWfo9GHiqNil1r
	Tw8rC2GK5ATzq2GMqiNKOsvmzZ+jxqgqmMp0UB21Q0VpeYgWyYD6cA8h3GKNWyC6eWxByF6To/N
	MOlJdVDQ47i0FmKBR1MPzUAh3K4GOHrvYvjfUIrkQYIrUeMyOFR6d51jJHoUiBJ9/BwBVZ
X-Received: by 2002:ac8:7146:0:b0:560:3d47:68bc with SMTP id d75a77b69052e-5603dd14ecbmr51467971cf.42.1797438212486;
        Wed, 16 Dec 2026 08:23:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm22638641cf.8.2026.12.16.08.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:23:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 1/9] libselinux: flush the AVC when avc_open() makes it enforcing
Date: Wed, 16 Dec 2026 11:23:08 -0500
Message-ID: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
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

In permissive mode avc_has_perm_noaudit() adds the permissions that it
allows to the cached decision. A setenforce event that switches to
enforcing mode therefore flushes the cache, but avc_open() with
AVC_OPT_SETENFORCE does not when it does the same to a running AVC. A
permission that was checked before and that the policy denies is still
allowed then, without another query, until the cache is reset.

Reset the AVC in this case, as avc_process_setenforce() does, and fail
avc_open() if a callback for the reset fails.

Extend test_check_access_unknown with a known permission that the policy
denies, and count the decisions that are computed. Unknown classes and
permissions, which it has checked so far, do not get into the cache.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/avc.c                         | 12 ++++
 libselinux/tests/Makefile                    |  2 +-
 libselinux/tests/test_check_access_unknown.c | 60 +++++++++++++++++++-
 3 files changed, 72 insertions(+), 2 deletions(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index 01c6a12216bf..b551ff54714d 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -259,6 +259,9 @@ err_locks:
 
 int avc_open(const struct selinux_opt *opts, unsigned nopts)
 {
+	const int was_enforcing = avc_enforcing;
+	int rc;
+
 	/* A running AVC keeps its mode unless the options change it. */
 	if (!avc_running)
 		avc_setenforce = 0;
@@ -273,6 +276,15 @@ int avc_open(const struct selinux_opt *opts, unsigned nopts)
 		}
 	}
 
+	/* Permissive mode adds what it allows to the cached decisions. */
+	if (avc_running && avc_enforcing && !was_enforcing &&
+	    (rc = avc_ss_reset(0)) < 0) {
+		avc_log(SELINUX_ERROR,
+			"%s:  cache reset returned %d (errno %d)\n", avc_prefix,
+			rc, errno);
+		return rc;
+	}
+
 	return avc_init_internal("avc", NULL, NULL, NULL, NULL);
 }
 
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 5a0ca10a0674..03f3bb23efce 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -138,7 +138,7 @@ test-avc-stale-locks: test_avc_stale_locks.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=pthread_mutex_init,--wrap=pthread_mutex_destroy,--wrap=pthread_mutex_lock $(PCRE_LDLIBS) -ldl -pthread
 
 test-check-access-unknown: test_check_access_unknown.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=getprevcon_raw,--wrap=avc_netlink_open,--wrap=avc_netlink_check_nb $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=getprevcon_raw,--wrap=avc_netlink_open,--wrap=avc_netlink_check_nb,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
 
 test-descendant-oom: test_descendant_oom.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=calloc,--wrap=free,--wrap=getxattr $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
index 21881a0416b2..ed997e285db8 100644
--- a/libselinux/tests/test_check_access_unknown.c
+++ b/libselinux/tests/test_check_access_unknown.c
@@ -20,9 +20,13 @@ int __wrap_is_selinux_enabled(void);
 int __wrap_getprevcon_raw(char **con);
 int __wrap_avc_netlink_open(int blocking);
 int __wrap_avc_netlink_check_nb(void);
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd);
 
 static char root[] = "/tmp/check-access-unknown-XXXXXX";
-static unsigned cases;
+static unsigned cases, decisions;
 
 int __wrap_is_selinux_enabled(void)
 {
@@ -47,6 +51,23 @@ int __wrap_avc_netlink_check_nb(void)
 	return 0;
 }
 
+/* The policy allows nothing. */
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd)
+{
+	(void)scon;
+	(void)tcon;
+	(void)tclass;
+	(void)requested;
+	memset(avd, 0, sizeof(*avd));
+	avd->decided = ~0U;
+	avd->auditdeny = ~0U;
+	decisions++;
+	return 0;
+}
+
 static int __attribute__((format(printf, 2, 3))) quiet(int type,
 						       const char *fmt, ...)
 {
@@ -164,6 +185,42 @@ static void open_again(void)
 	expect_unknown(0);
 }
 
+/* Check a known permission, which takes this many decisions in total. */
+static void expect_known(int allowed, unsigned total)
+{
+	errno = 0;
+	assert(selinux_check_access(SCON, TCON, "service", "start", NULL) ==
+	       (allowed ? 0 : -1));
+	assert(allowed || errno == EACCES);
+	assert(decisions == total);
+}
+
+/* What permissive mode allowed is not allowed once the mode is enforcing. */
+static void open_again_cached(void)
+{
+	set_mode(1);
+	open_avc(NULL);
+	expect_known(1, 1);
+	expect_known(1, 1);
+	/* The cache is only flushed if the mode becomes enforcing. */
+	assert(avc_open(NULL, 0) == 0);
+	expect_known(1, 1);
+	open_avc("1");
+	expect_known(0, 2);
+	open_avc("1");
+	expect_known(0, 2);
+	open_avc(NULL);
+	expect_known(1, 2);
+
+	/* Likewise if the permissive mode was the one of the system. */
+	avc_destroy();
+	set_mode(0);
+	assert(avc_open(NULL, 0) == 0);
+	expect_known(1, 3);
+	open_avc("1");
+	expect_known(0, 4);
+}
+
 /* Without a status page the mode must not depend on notifications. */
 static void lost_notification(void)
 {
@@ -232,6 +289,7 @@ int main(void)
 	run(fixed_enforcing);
 	run(fixed_permissive);
 	run(open_again);
+	run(open_again_cached);
 	run(lost_notification);
 	run(passwd_access);
 
-- 
2.56.1

