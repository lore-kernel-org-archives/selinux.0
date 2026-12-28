Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492118;
	b=vZLXFgKd7DpAJ97Rt8XA3j/t2y/HvJGQ8puWKqYiBXzDJ/2vG43fhjG0H+dRAq73QgD+
	 x/KXI56yt0R9gFhcSCUboMZmzylSIGweAd5m2JUvFTj/IyjQg3OopLHz6l9Eez0I8gCMK
	 MOVvc8kG5PPLilO/r2La5jMUAiBYB8NFPc0U/4dkQtC9UebPH1z4e7+0BiEL3jpO5phGD
	 +OdBwNM90M9pJjT0G16CSbkeHUUwAphSS6UnZ6tD1hMIOdvUHR9e8F0jP4wTFjC8R7jY8
	 SSZedoQ0g/RpcrFEzZtj4jcu0As1V+kXOxNM2/pRS5XYzWPcTVWxM/EcexnU5nv7ZaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/2IpHcCpftihH5lJCpBZ0cLF3J6GYMzCZkxXAyMwXGc=;
	b=42b9f7oY2ygwu2BwFUQfr46ROWTmWf4WDdO+RQIQrdaDgEQo1fy3Hk8RSdwR0fxFuB4m
	 Ye2zpPptudUiRd5DUSIp5BvN5yvEvJb9du3mHMv6LxZFKTtVXF/DgrsMFxWwOPQ2p8CZK
	 980l5w2urAg7iyxwvrYlnw3GXWeJNKuiZKbyDdtE+geD0KC3Yibwmq/1lj74uUeZQbrDa
	 6ZCfuZBIXBj5IIurzH4bmsYsgUhE3C/2VIbLZj8bITMivDt2tHjA++dFdLr7isD4CrHmR
	 VNMzSOKHQXjlXYgTcGYdkacZpSuVLJITi3UDe8ztTLTnGW6rYTJpQqEzq+HCHcYztYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GmUuvQ/C";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD1D606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD1D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmUuvQ/C
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c9138f7edso725163785a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492117; x=1799096917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2IpHcCpftihH5lJCpBZ0cLF3J6GYMzCZkxXAyMwXGc=;
        b=GmUuvQ/C2wXYCMk3ZHBGgfL1LmlkqpWlKEK0QowiZwSjEP9IJmSd1O8l/5YM7Hr59V
         5iKnRIUw9MbLfyiXYi5lBlQWmQJ9aQOkoXyPwKrQuSyp2bizigN0U4wQNxAACl5Y4PbJ
         Kcoq9okHhScW1winKYmdbCGMC3qJg3uH4PNMuW5py4uy1XV4TMlraLnYAPwdDhkL7E2X
         KNfjLwSM7uEdbsEyOEykWbWC/E9lQLWUXDbzdjQmVeq/UbSPHBG1UtRNod+vUEddA+VD
         ZSg2A4l/WQpSHaQKh85/jeo5PwNEjSlggZrlIcTEUAAWmZy9Ve2pNk0iTyB+LWPemDoR
         5/KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492117; x=1799096917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/2IpHcCpftihH5lJCpBZ0cLF3J6GYMzCZkxXAyMwXGc=;
        b=XEOhR+U3vcDIX+OeUZph0WZuMCZyE+LzuYJ/Tlsam95JkmY8k0HtgPKsxN+wo03PjU
         iSo7EUCHkLmS2NDBXXjNDofAtKPdniHy8DaXalPozlm9NBTurUsQrtRUUnn1zpKecaRF
         5l6FOV1/vdNivBB7BoGZ1wj8/oc2xdSNJHorGHm+hFlxdfYkzEpHMv7q5QDO+ZiBTXhx
         0q1poDhyfpyXBB5n5bZfuvwRaErOQpkhZd5e81sJQeIYVMOIam2H3jm9JkG0kJkH54yD
         nurzCgEwwfF0DHzsfJQw84BnlmIs6C67h82gVsR41As7vf9QZ8NAH651NO+xIUDRlADu
         bN7A==
X-Gm-Message-State: AB4q+uGJ7VTNiooKrzvuCmtNQh1o0JtxoXtTC+EERJzFTJMEG8aO6cRA
	zE0tzwBCZ3HJGD1DAPS50Wbrlr7l1cb7ENcW5J+ib9UB1k9rj7sB+cT9UJbui5nP
X-Gm-Gg: AZFdTZemHCSy1pnW5ja9hNmBgyNWAfvrEIC3ZTAHCDaDLqaTRBLUk6t2ZH6gSijP4C2
	abbT0ud/2g46niibyzdxvdK8InGtuNUpODVC70QElCE0dArW4C6VcotIjyF6303jrYPSiWVQfSJ
	KYMWYeg+9OR/SjYZlfi7hLpltUbsr0NSZlOY4h6UPFA0l1ZqtsF5m4kKXmmpFSEohrfll80LqHZ
	nx0dBnSvfPUejzC8ihe2XSeyYm/ay02bUw0kxPhoQWGTxAhjb7syQ9xSIwEArDuBETyZUrbBn4p
	+T0RghXrO+/fDGgFEXkdHn06ecj8kWXdv+kWFwZzvC/5uxPdG/HlJwmbJejK2Has0V1XMFE/+LK
	I9oSoo7VMUPth/Art/iMEN2ilTQ2BCYoEvwnfSjXvLiL/ykMLMTeZo3Ty6cnevc5wXyYJA591Bf
	+6y2FXeYvgS1xm2Yac6RJMustbS0fRiBL9J3vkp5OHdGXs4s1QIpIL7QvWK/h9Bu2gDoSWLECYE
	MO6dXomZkV4Bzf5Q+MRs9AyJSTJyFCji45Wu/fG5ATjHBW7YzG9gror+V7fOexNrCcX2E4ZAgRN
	NJVWRNCv+evQ41bhD2XMObaHxWKlKcRD3LrbH52lbXElba8OCJySNc8DiJWGPUUTbvFUZeCqMTt
	pbny+4YTKsQ7xnhxuRV1x8gg2r9Y10npYKmXj2ANK8z4bMJqHsTSJlPdudXID/7By5GI33sBzfv
	55WV7hWoLJsmbj/GVFg8SceiDrSiD2wVw1tqbNH5Zib0S5XAi+iTG1Ii0Hm2NAg1IRYrWb
X-Received: by 2002:a05:620a:aa01:b0:956:2dd1:848e with SMTP id af79cd13be357-9562de0c77fmr2765507885a.79.1798492116927;
        Mon, 28 Dec 2026 13:08:36 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 145/423] libselinux: name a class by its value after the class cache is flushed
Date: Mon, 28 Dec 2026 16:01:36 -0500
Message-ID: <20261228210648.3758819-145-stephen.smalley.work@gmail.com>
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

The first denial that avc_has_perm() logs after a policy load has no
class and permission names:

    avc:  denied  { 0x2 } for ... tclass=(null)

avc_has_perm_noaudit() processes the pending policy load, which
flushes the class cache, and the entry that the caller had just
filled with string_to_security_class() is retired.
security_class_to_string() and security_av_perm_to_string() only look
in the cache, which stays empty until a class is looked up by name
again.

Let these two functions fall back to the retired entries, the most
recently retired first, for a value that has no entry in the cache.
The names of a retired entry are never freed.  Lookups by name do not
use the retired entries, as their values may be outdated.

A class value that a new policy has dropped or renumbered is thus
named as before the load until it is looked up by name again; the
manual page says so.

Fixes: 7bece3768b8c ("libselinux: export flush_class_cache(), call it on policyload")
Reference: ANT-2026-TX7NYHNF
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .../man/man3/security_class_to_string.3       |   5 +
 libselinux/src/stringrep.c                    |  32 ++-
 libselinux/tests/.gitignore                   |   1 +
 libselinux/tests/Makefile                     |   6 +
 libselinux/tests/test_class_cache_flush.c     | 190 ++++++++++++++++++
 5 files changed, 232 insertions(+), 2 deletions(-)
 create mode 100644 libselinux/tests/test_class_cache_flush.c

diff --git a/libselinux/man/man3/security_class_to_string.3 b/libselinux/man/man3/security_class_to_string.3
index 05004d9ee08b..8aac74ebcb81 100644
--- a/libselinux/man/man3/security_class_to_string.3
+++ b/libselinux/man/man3/security_class_to_string.3
@@ -38,6 +38,11 @@ of class
 .IR tclass ,
 or NULL if either argument is invalid.  The returned string must not be modified or freed.
 
+A class value that has not been looked up by name since the last
+.BR selinux_flush_class_cache (3),
+which is also called when a policy load is processed, is translated by these
+two functions using the names it had before the flush.
+
 .BR security_av_string ()
 computes a full access vector string representation using
 .I tclass
diff --git a/libselinux/src/stringrep.c b/libselinux/src/stringrep.c
index a709e267b894..715e1dc27cb1 100644
--- a/libselinux/src/stringrep.c
+++ b/libselinux/src/stringrep.c
@@ -53,6 +53,34 @@ get_class_cache_entry_value(security_class_t c)
 	return node;
 }
 
+/*
+ * Look up the entry that names class value c and its permissions.
+ *
+ * A class value outlives selinux_flush_class_cache(): avc_has_perm()
+ * processes a pending policy load, which flushes the cache, before it
+ * audits the check it was called with, and only a lookup by name
+ * refills the cache. A value without a current entry is thus one the
+ * caller obtained before the flush, so name it from the retired
+ * entries, most recently retired first. Do not use this to translate
+ * names to values; the values in a retired entry may be outdated.
+ *
+ * Caller must hold discover_class_lock.
+ */
+static struct discover_class_node *
+get_class_names_entry_value(security_class_t c)
+{
+	struct discover_class_node *node = get_class_cache_entry_value(c);
+
+	if (node != NULL)
+		return node;
+
+	node = discover_class_retired;
+	for (; node != NULL && c != node->value; node = node->next)
+		;
+
+	return node;
+}
+
 /*
  * A policy load builds the directories of all classes anew aside, exchanges
  * the new "class" directory with the one in place, and then removes the old
@@ -519,7 +547,7 @@ const char *security_class_to_string(security_class_t tclass)
 	tclass = unmap_class(tclass);
 
 	__pthread_mutex_lock(&discover_class_lock);
-	node = get_class_cache_entry_value(tclass);
+	node = get_class_names_entry_value(tclass);
 	name = node ? node->name : NULL;
 	__pthread_mutex_unlock(&discover_class_lock);
 
@@ -537,7 +565,7 @@ const char *security_av_perm_to_string(security_class_t tclass,
 	tclass = unmap_class(tclass);
 
 	__pthread_mutex_lock(&discover_class_lock);
-	node = get_class_cache_entry_value(tclass);
+	node = get_class_names_entry_value(tclass);
 	if (av && node)
 		for (i = 0; i < MAXVECTORS; i++)
 			if ((UINT32_C(1) << i) & av) {
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index e3d5767adea1..c1cb553b6d6a 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -51,3 +51,4 @@ test-restorecon-digest
 /test-compare-order
 /test-validate-lifetime
 /test-matchpathcon-verify
+/test-class-cache-flush
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 79434067fb36..5d62ade70b12 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -81,6 +81,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-compare-order ../utils/sefcontext_compile
 	./test-validate-lifetime
 	./test-matchpathcon-verify
+	./test-class-cache-flush
 
 clean:
 	rm -f test-avc-open-setenforce
@@ -124,6 +125,7 @@ clean:
 	rm -f test-compare-order
 	rm -f test-validate-lifetime
 	rm -f test-matchpathcon-verify
+	rm -f test-class-cache-flush
 	rm -f test-label-init-failure
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
@@ -284,6 +286,10 @@ test: test-validate-lifetime
 test-validate-lifetime: test_validate_lifetime.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
+test: test-class-cache-flush
+test-class-cache-flush: test_class_cache_flush.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-matchpathcon-verify
 test-matchpathcon-verify: test_matchpathcon_verify.c ../utils/matchpathcon.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libselinux.a -Wl,--wrap=lgetxattr,--wrap=security_canonicalize_context_raw $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_class_cache_flush.c b/libselinux/tests/test_class_cache_flush.c
new file mode 100644
index 000000000000..f6c644c41915
--- /dev/null
+++ b/libselinux/tests/test_class_cache_flush.c
@@ -0,0 +1,190 @@
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <selinux/avc.h>
+#include <selinux/selinux.h>
+#include <stdarg.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+
+static char root[] = "/tmp/selinux-class-cache-XXXXXX";
+static char record[1024];
+static uint32_t policyload;
+static security_id_t ssid, tsid;
+
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd);
+
+/* The policy denies and audits everything. */
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd)
+{
+	(void)scon;
+	(void)tcon;
+	(void)tclass;
+	(void)requested;
+	avd->allowed = 0;
+	avd->decided = ~0U;
+	avd->auditallow = 0;
+	avd->auditdeny = ~0U;
+	avd->seqno = policyload;
+	avd->flags = 0;
+	return 0;
+}
+
+static int __attribute__((format(printf, 2, 3)))
+log_record(int type, const char *fmt, ...)
+{
+	va_list ap;
+
+	if (type != SELINUX_AVC)
+		return 0;
+	va_start(ap, fmt);
+	vsnprintf(record, sizeof(record), fmt, ap);
+	va_end(ap);
+	return 0;
+}
+
+static void put(const char *path, const char *data, size_t len)
+{
+	int fd = open(path, O_CREAT | O_WRONLY | O_CLOEXEC, 0600);
+
+	assert(fd >= 0);
+	assert(pwrite(fd, data, len, 0) == (ssize_t)len);
+	assert(close(fd) == 0);
+}
+
+/* Create or remove a selinuxfs class with the permissions first=1, second=2. */
+static void class_dir(const char *name, const char *index, const char *first,
+		      const char *second, int create)
+{
+	char dir[128], perms[160], path[3][256];
+
+	snprintf(dir, sizeof(dir), "%s/class/%s", root, name);
+	snprintf(perms, sizeof(perms), "%s/perms", dir);
+	snprintf(path[0], sizeof(path[0]), "%s/index", dir);
+	snprintf(path[1], sizeof(path[1]), "%s/%s", perms, first);
+	snprintf(path[2], sizeof(path[2]), "%s/%s", perms, second);
+	if (create) {
+		assert(mkdir(dir, 0700) == 0 && mkdir(perms, 0700) == 0);
+		put(path[0], index, strlen(index));
+		put(path[1], "1", 1);
+		put(path[2], "2", 1);
+	} else {
+		assert(unlink(path[0]) == 0 && unlink(path[1]) == 0);
+		assert(unlink(path[2]) == 0);
+		assert(rmdir(perms) == 0 && rmdir(dir) == 0);
+	}
+}
+
+/* Update the kernel status page in place, as a policy load does. */
+static void load_policy(void)
+{
+	char path[64], page[65536] = { 0 };
+	long pagesize = sysconf(_SC_PAGESIZE);
+	uint32_t status[5];
+
+	policyload++;
+	status[0] = 1; /* version */
+	status[1] = 2 * policyload; /* sequence */
+	status[2] = 1; /* enforcing */
+	status[3] = policyload;
+	status[4] = 0; /* deny_unknown */
+	assert(pagesize > 0 && (size_t)pagesize <= sizeof(page));
+	memcpy(page, status, sizeof(status));
+	snprintf(path, sizeof(path), "%s/status", root);
+	put(path, page, policyload == 1 ? (size_t)pagesize : sizeof(status));
+}
+
+/*
+ * An object manager's check: look the values up by name, as avc_has_perm(3)
+ * asks, and audit the denial with the names that were asked for.
+ */
+static void check_stop(void)
+{
+	security_class_t tclass = string_to_security_class("service");
+	access_vector_t stop = string_to_av_perm(tclass, "stop");
+
+	assert(tclass == 70 && stop == 2);
+	record[0] = '\0';
+	errno = 0;
+	assert(avc_has_perm(ssid, tsid, tclass, stop, NULL, NULL) == -1);
+	assert(errno == EACCES);
+	assert(strstr(record, "denied  { stop } for "));
+	assert(strstr(record, " tclass=service "));
+}
+
+int main(void)
+{
+	union selinux_callback cb = { .func_log = log_record };
+	security_class_t tclass;
+	access_vector_t stop;
+	char path[256];
+
+	assert(mkdtemp(root));
+	snprintf(path, sizeof(path), "%s/class", root);
+	assert(mkdir(path, 0700) == 0);
+	snprintf(path, sizeof(path), "%s/enforce", root);
+	put(path, "1", 1);
+	class_dir("service", "70", "start", "stop", 1);
+	load_policy();
+	fini_selinuxmnt();
+	set_selinuxmnt(root);
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+	assert(avc_open(NULL, 0) == 0);
+	assert(avc_context_to_sid_raw("user_u:user_r:user_t:s0", &ssid) == 0);
+	assert(avc_context_to_sid_raw("system_u:system_r:init_t:s0", &tsid) ==
+	       0);
+
+	/*
+	 * avc_has_perm() processes a pending policy load, which flushes the
+	 * class cache, before it audits the check it was called with.
+	 */
+	check_stop();
+	load_policy();
+	check_stop();
+	check_stop();
+
+	/* The same without the AVC; only value to name survives a flush. */
+	tclass = string_to_security_class("service");
+	stop = string_to_av_perm(tclass, "stop");
+	selinux_flush_class_cache();
+	assert(!strcmp(security_class_to_string(tclass), "service"));
+	assert(!strcmp(security_av_perm_to_string(tclass, stop), "stop"));
+	assert(!security_class_to_string(tclass + 1));
+	assert(!security_av_perm_to_string(tclass + 1, stop));
+	assert(!security_av_perm_to_string(tclass, stop << 1));
+	errno = 0;
+	assert(string_to_av_perm(tclass, "stop") == 0 && errno == EINVAL);
+
+	/* The names of the loaded policy win once the value is looked up... */
+	class_dir("service", "70", "start", "stop", 0);
+	class_dir("unit", "70", "reload", "halt", 1);
+	assert(string_to_security_class("unit") == tclass);
+	assert(!strcmp(security_class_to_string(tclass), "unit"));
+	assert(!strcmp(security_av_perm_to_string(tclass, stop), "halt"));
+	/* ...and of the retired entries, the most recent one does. */
+	selinux_flush_class_cache();
+	assert(!strcmp(security_class_to_string(tclass), "unit"));
+	assert(!strcmp(security_av_perm_to_string(tclass, stop), "halt"));
+
+	avc_destroy();
+	fini_selinuxmnt();
+	class_dir("unit", "70", "reload", "halt", 0);
+	snprintf(path, sizeof(path), "%s/class", root);
+	assert(rmdir(path) == 0);
+	snprintf(path, sizeof(path), "%s/enforce", root);
+	assert(unlink(path) == 0);
+	snprintf(path, sizeof(path), "%s/status", root);
+	assert(unlink(path) == 0 && rmdir(root) == 0);
+	puts("class cache flush: 3 AVC records and 11 name lookups passed");
+	return 0;
+}
-- 
2.56.1

