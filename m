Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492113;
	b=oWsTTMsJo2TO78SFT16jyTF6cNM8V0quEzUmzWcSbLpoaytigilV2CsG5XpToMHM7l4+
	 Q9bRnXckkDSwajn700JaL+yuVLYtktJUcpW584KgYV3tRC9zOyO5EmdVOdZpfDC9vEWvy
	 7RMCHMaBi6fje1bGM0iRxbzdXAQy8LdH+zzmCVxS1Au/7L3LJZj78EQN0I39dC7+PaVW6
	 oEiKSc0ZSdXQX7jOhFtsufpjZtt9P6BZeOwN8UXByo6hpdQ29K1j15fwc2gFxSkSCVDmN
	 qU4AJ2zLRmYeKBoGdRzhdVp2d5mXIa9BFKwKenIM4Qp+MDzK0GxOT/inJI9POpy9dhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cq5YkZljOPxQfH8zHYgutKSu+3kGwFLKl3W5yoVp21w=;
	b=pOxS34ZRvQxJC1DWX2JOHJzZaGDGExtTn1KQSpZPhBpYUWah9esjqzLQJZcW7ax96iGk
	 4cSPxmTs6URLx6fCaKemouUorXRA5AQ/Ge+XdJ9FEr5AvWATWvl2J8FM68EdeFP4dDz57
	 ds4hGImFzF+8+jdgvJHpKywzxJ3mxOAT27eGvyh0vTAY3l9Pc9Tlb1ikLZ+3x7d+cpYde
	 6O84S0UN39il/mKCjPdA1VaT0Fj42Q2sPQOsWYFc1fEP4JVOhXYGWnSlY4VkJvKlh+H3L
	 R0sjVAnU7MCT8hETY23ML1z011bWoF4uNBXNlph4rMPidzLuWtluDqsv4dQQYnyOp0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNX3AwdU;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A1D606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNX3AwdU
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b098d8ce5so448401685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492112; x=1799096912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cq5YkZljOPxQfH8zHYgutKSu+3kGwFLKl3W5yoVp21w=;
        b=WNX3AwdU4gONr7Z2101/HXBYs4Z1RftjccBOn1ef+mgem5Keqi+NFgnDgoaTtNc1MF
         Asn4vgp/y9UKFbzcvpv4ta8u+iQy2moG6dz8bcX0Q1+RrwHSniF/PoRKRK5TJk8rFac3
         tFbX8zZ+E4fqqYZfJydTwkpQmehupEgX/MaFzwRqgD9Vwj7pphtd1vZb/rNxv+8C5giO
         RM0uZZQ8lBkmhffMlsBQa3UenzkFM11Qv7RwZa/ugPMfIvIYTs/tkIT/fjLbkegGVOpe
         Qdt/sBW9lj/BqW/YoQZ4xIe2aLXypVXgbjITy8FIfN3ljPMd29tB0laXWt5Q6MnZiEzY
         /XAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492112; x=1799096912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cq5YkZljOPxQfH8zHYgutKSu+3kGwFLKl3W5yoVp21w=;
        b=BHz7dozAB2uTAcFmbzajyC+gEAJQoNQeMKHz9uzairlw5OFWwk1l8kaz0FLOZvuEUw
         36Na6j8THXYmScGQLEl0C7N32c4cavcBSuM1p86QOtYfH+CBjsvvviraJS0R51q6LyJ+
         LfJLddjjx0yIUtImImbl2jq8QqIlotdMYl3SRXsFtrA19ATPUCeX3liMRyz+Nr+BFZuU
         uYkJ4TurcMiYZ9cVI3DlphrzZ6E1A/t+SkJFQPtIR5UpGbOx5M1T8Vx6/KbJZ9yN7i87
         lf63KmV4QA578FfA9gOW/Zx7h/5dpPBLxTrFEtEh8VrCQHjsb9JAyTHBfIfr3vJcOA+m
         +bwQ==
X-Gm-Message-State: AB4q+uHyRI3JQOIURNzqeSbdoYXefQg/KI7Uh1lAUkboCt8G3bbfk3XF
	MD3x75ymzQa40lMSsiek2sCuP7tIKOrR0WpuGuBe5mk5uNTCO17pMyi7APDW7Om6
X-Gm-Gg: AZFdTZeFCLL9cmqTjECfQBjSUjqM6A02TzyEKpyjqD5E0LVnSdy9an6JnQjNzNqxtHA
	jbd3DCn3ZPPgsoxGd3pe7sfs7OoJK0jgXkBkNGbu9vcUCfzhasOcbx4x1EC/uLmOaI908QOmTvI
	zyehwDRHrRAmi7sw+V9lQM0MumgOZmfuc5XjJ8MWh8y4oZNt6LF/fnuF6AZRH/qB7MZMY82tccq
	itcVFwZFRKJEW5SWRXrvt6MOgeGRMfuigLc1Bj6w86iSLUW12JU7RLA3Q3WTVqMHiBgBI/LBUP0
	jUry76WelccmxCNjraouiE4V4O8zcre9Ao+Xbs1TxVX3EA0RfPLF5g01uIp5pnRq6/3+mNFt/XS
	ZTYbuazPq4NWs1tXF59ytJeFrbuQEGmf3M9BX1+bEJTJ8hoV6ZB+nc7LVONXKfBtTWXwI3bsSQ7
	SWk4VAmvN2e9eqaDYP76WoZqhfYBYCerKPqgS6HCL2uA79WayahAfY+R/lXgvGB0QOPmuobSB3D
	Z0mn5Jq1DkQKslbiA4S4wg9K50B7E1S9PSioBpEPxM4a7OcAXRnPAGRkxEf45nWtOeEpCXMrUkz
	h/yBJ1DMX1ofYm7rhsvRVSGyyPJStjN65lYlg1y42goNhO71z8EqlnL6To4BU0u/prOQIoOIry/
	FSbPhfVDq2LNxLDEowP74RtMjbfLJ/GY3kzXAWYKXGRiuHnuFBd+KzSX7WRE/7Fm6PT1nLlvpHX
	zx0DKPLl24lK3X0s9SAvTU/h0b9Y44NsMfS6JqKWMFSFdixae12zr77n8ym3fvZ0K3GzNa
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr3967177785a.61.1798492112074;
        Mon, 28 Dec 2026 13:08:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:31 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 137/423] libselinux: avc_open(): do not undo a setenforce handled meanwhile
Date: Mon, 28 Dec 2026 16:01:28 -0500
Message-ID: <20261228210648.3758819-137-stephen.smalley.work@gmail.com>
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

The AVC of a process can stay permissive after the system was switched
to enforcing, until the next setenforce or policy load: its
selinux_check_access() and avc_has_perm() allow what the policy
denies.

This takes a program with threads that has opened the status page, and
a switch to enforcing at the time avc_open() runs.  avc_open() reads
the mode from the kernel and stores it in avc_enforcing afterwards.
If the mode is switched in between and another thread calls
selinux_status_updated(), or handles the netlink message, that thread
sets avc_enforcing for the event, and avc_open() then stores the older
mode over it.  The event is not reported a second time.

Mark the mode as unknown before it is read, and store the mode that
was read only if it is still unknown then.

Reference: ANT-2026-B79IYZTY
Fixes: 05bdc03130d7 ("libselinux: use kernel status page by default")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/avc.c                        |  14 +-
 libselinux/tests/.gitignore                 |   1 +
 libselinux/tests/Makefile                   |   6 +
 libselinux/tests/test_avc_open_setenforce.c | 180 ++++++++++++++++++++
 4 files changed, 200 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_avc_open_setenforce.c

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index 1b18792c0c59..b9ecdce652c3 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -223,6 +223,15 @@ static int avc_init_internal(const char *prefix,
 	}
 
 	if (!avc_setenforce) {
+		int unknown = -1;
+
+		/*
+		 * Another thread may handle a setenforce event after the mode
+		 * is read and before it is stored. Mark the mode as unknown
+		 * first: selinux_status_updated() then cannot take the event
+		 * for one already applied, and a mode set meanwhile is kept.
+		 */
+		__atomic_store_n(&avc_enforcing, unknown, __ATOMIC_SEQ_CST);
 		enforcing = security_getenforce();
 		if (enforcing < 0) {
 			avc_log(SELINUX_ERROR,
@@ -231,7 +240,10 @@ static int avc_init_internal(const char *prefix,
 			rc = -1;
 			goto err_status;
 		}
-		avc_enforcing = enforcing;
+		(void)__atomic_compare_exchange_n(&avc_enforcing, &unknown,
+						  enforcing, 0,
+						  __ATOMIC_SEQ_CST,
+						  __ATOMIC_SEQ_CST);
 	}
 	avc_running = 1;
 	return rc;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index e9ab6804f144..afc5e81ee145 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -45,6 +45,7 @@ test-restorecon-digest
 /test-digest-none
 /test-digest-rule-order
 /test-restorecon-foreign-proc
+/test-avc-open-setenforce
 /test-label-init-failure
 /test-compare-order
 /test-validate-lifetime
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 442ff5d12bfc..b0ffab6db300 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -75,11 +75,13 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-digest-none
 	./test-digest-rule-order
 	./test-restorecon-foreign-proc
+	./test-avc-open-setenforce
 	./test-label-init-failure
 	./test-compare-order ../utils/sefcontext_compile
 	./test-validate-lifetime
 
 clean:
+	rm -f test-avc-open-setenforce
 	rm -f test-context-level
 	rm -f test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs
 	rm -f test-restorecon-stale-digest
@@ -254,6 +256,10 @@ test: test-digest-rule-order
 test-digest-rule-order: test_digest_rule_order.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
+test: test-avc-open-setenforce
+test-avc-open-setenforce: test_avc_open_setenforce.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_getenforce,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-label-init-failure
 test-label-init-failure: test_label_init_failure.c android-label.o android-backend.o ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_avc_open_setenforce.c b/libselinux/tests/test_avc_open_setenforce.c
new file mode 100644
index 000000000000..7f1d7a7508cf
--- /dev/null
+++ b/libselinux/tests/test_avc_open_setenforce.c
@@ -0,0 +1,180 @@
+/*
+ * avc_open() asks the kernel for the enforcing mode and stores the answer
+ * afterwards. If another thread handles a setenforce event in between, seen
+ * on the status page or over netlink, the older answer must not replace it.
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <selinux/avc.h>
+#include <selinux/selinux.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include "avc_internal.h"
+
+/* struct selinux_status_t as exported by the kernel */
+static struct {
+	uint32_t version;
+	uint32_t sequence;
+	uint32_t enforcing;
+	uint32_t policyload;
+	uint32_t deny_unknown;
+} status = { 1, 2, 0, 1, 1 };
+
+static char mnt[] = "/tmp/selinux-avc-open-setenforce-XXXXXX";
+static char path[sizeof(mnt) + 16];
+static int status_fd = -1;
+
+/* the part of the other thread, run while avc_open() reads the mode */
+static void (*meanwhile)(void);
+static unsigned callbacks;
+
+int __wrap_security_getenforce(void);
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd);
+
+/* Update the status page the way the kernel does on setenforce. */
+static void setenforce(uint32_t enforcing)
+{
+	status.sequence += 2;
+	status.enforcing = enforcing;
+	assert(pwrite(status_fd, &status, sizeof(status), 0) ==
+	       (ssize_t)sizeof(status));
+}
+
+/* The mode is read, then it changes, and only then is the old one returned. */
+int __wrap_security_getenforce(void)
+{
+	int enforcing = status.enforcing;
+
+	if (meanwhile) {
+		setenforce(!enforcing);
+		meanwhile();
+	}
+	return enforcing;
+}
+
+/* Every permission is decided and none is allowed. */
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
+	return 0;
+}
+
+static void do_nothing(void)
+{
+}
+
+static void poll_status_page(void)
+{
+	assert(selinux_status_updated() == 1);
+}
+
+/* As avc_netlink_check_nb() handles a SELNL_MSG_SETENFORCE message. */
+static void drain_netlink(void)
+{
+	assert(avc_process_setenforce(status.enforcing) == 0);
+}
+
+static int setenforce_cb(int enforcing)
+{
+	assert(enforcing == (int)status.enforcing);
+	callbacks++;
+	return 0;
+}
+
+static int quiet_log(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+static void check_mode(void)
+{
+	security_id_t sid;
+	int rc;
+
+	assert(avc_context_to_sid_raw("u:r:t:s0", &sid) == 0);
+	errno = 0;
+	rc = avc_has_perm_noaudit(sid, sid, 1, 1, NULL, NULL);
+	if (status.enforcing)
+		assert(rc == -1 && errno == EACCES);
+	else
+		assert(rc == 0);
+}
+
+/*
+ * Open the AVC while the system is in mode `from' and avc_enforcing still
+ * holds `stale', its initializer or what an earlier AVC left there.
+ */
+static void check_open(int from, int stale, void (*action)(void))
+{
+	setenforce(from);
+	avc_enforcing = stale;
+	callbacks = 0;
+
+	/* an application maps the status page before starting its threads */
+	assert(selinux_status_open(0) == 0);
+
+	meanwhile = action;
+	assert(avc_open(NULL, 0) == 0);
+	meanwhile = NULL;
+
+	check_mode();
+	assert(callbacks == (action ? 1 : 0));
+
+	avc_destroy();
+}
+
+int main(void)
+{
+	union selinux_callback cb = { .func_log = quiet_log };
+	long pagesize = sysconf(_SC_PAGESIZE);
+
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+	cb.func_setenforce = setenforce_cb;
+	selinux_set_callback(SELINUX_CB_SETENFORCE, cb);
+
+	/* a plain directory with a status file stands in for selinuxfs */
+	assert(pagesize > 0);
+	assert(mkdtemp(mnt));
+	snprintf(path, sizeof(path), "%s/status", mnt);
+	status_fd = open(path, O_RDWR | O_CREAT | O_EXCL | O_CLOEXEC, 0600);
+	assert(status_fd >= 0);
+	assert(ftruncate(status_fd, pagesize) == 0);
+	set_selinuxmnt(mnt);
+
+	for (int from = 0; from <= 1; from++) {
+		for (int stale = 0; stale <= 1; stale++) {
+			check_open(from, stale, NULL);
+			check_open(from, stale, do_nothing);
+			check_open(from, stale, poll_status_page);
+
+			/* the state avc_netlink_acquire_fd() leaves */
+			avc_app_main_loop = 1;
+			check_open(from, stale, drain_netlink);
+			avc_app_main_loop = 0;
+		}
+	}
+
+	close(status_fd);
+	assert(unlink(path) == 0);
+	assert(rmdir(mnt) == 0);
+	puts("AVC open setenforce: setenforce during avc_open() passed");
+	return 0;
+}
-- 
2.56.1

