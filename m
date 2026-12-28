Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492170;
	b=minGdCqPB9TJh+fnbnl0wT9p4Ee4UYxzYLB+d/jNJNdWyCduv3QgVJokII5Q/4RQm+au
	 yuFbLEOyYEa21aMtcughXqbv/UDDY/J1uX09h+11ILA2Wooah53V+Es+wDOb4Ten8HWZ6
	 cWxuqPGby9nlIGGlPAF0KSQGZ/1bb3vnB3GhqI8K8txW055wG6htPGpHecFPUQTg+ismC
	 VBiC7VuUC+nXqkLD01Buy6WraYwpyQlrmGF3Tkm58qqVTLenvAOtYStN0/v7YcI/rco9v
	 pHLrvm/9EoOLE40JysUy0Vq+uxlc8bqCLVybk6DPIhVxrk02QQ/lpoJeNmAXIJgB/gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3aXfzx1+1w8B3kWHImvZk9xxOnRHSHGfJtNasPKLw6g=;
	b=1cPrpaVo/Wns7BXoOqS+GfMgljYXtbk/ZUnGJYZ+10JwKBOpelAXC++7c+lGfqRjvoqQ
	 TGLPJsukjVBJVYzSYAspbXrMGae2O8zx3S1tnseOeVlNf7kvYk+jIRmsm3k/nzlGMLcOj
	 1pUSKzNGl3x7gsnL11YZa1pwhdWdKfEj7Rqle9qQI8j+FHskY29sfA+aD9G9nwXFPqngB
	 XuKxjmmEvExbIOxTfnTuZi3DBNEON4KfWTbjdPmd+dF/xb2nIpbM6A37lHpU7JL0JfQ32
	 SrmhQgfs/aOZ5ili8EUiIrlqX+fYOu+Vhk0yKoXIkriKgwuFa9qvBnd0+uKB6cbONcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ra18/PQw";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF52C606A6A8
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF52C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ra18/PQw
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-96409406075so169638085a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492169; x=1799096969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3aXfzx1+1w8B3kWHImvZk9xxOnRHSHGfJtNasPKLw6g=;
        b=ra18/PQwpHTKZO6eSisHlhb3ADX+a7lKcvq3jSUj2wRumqlYKposW3EjT/2HTVOwgm
         Mk8d6yXWoC93EeDgT8oYntSIWBM0zRDxb57wjdjsakYtCHjJVdT7twwFEkPZ/j59xMIL
         dbon6QQTc1KLSAeVj4rUGyiuFyb9ptg8ne/R8P9rsOWIT4of4Kf5fbVE5KaxdPK776PQ
         vuHaHJnpBvo07jG1AkqSgjDI/DFWtr3we0BwBkYlS9TbaWOpR40NvOW33444WA3UuTTo
         S3SO9aylhZ/h5PiA7hI6XpqKCrUeILvV9ZLuOfH6eFiiM79q9IOebIU8MVpe+1cKL4Ps
         4lHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492169; x=1799096969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3aXfzx1+1w8B3kWHImvZk9xxOnRHSHGfJtNasPKLw6g=;
        b=BspRTaP9BPpVRwje1JWt0kJrXtbuTB91KJXxEWVOm4nX2Rrq0gMwFW6EpPRoelSTQU
         a3lPmgjkHykVorL9neqxNL09CfI6JnoriExYE4DIOScRbYIRLKdmsqoa72g1b8yvgnwh
         mXjHEiDc84uYLYKRarIhKOaNWWmQCN35i1u1mFiVrcrN+9m/APz8ApdrpfjdHR8yIm56
         mDEgVpmcDedbeFYsKiC7E90sE8JR43WMfXqsWo5n/XEQyGVhDkGXp5jQx4gFOsKgG53N
         dYcYij3M6IXkca/+E/3FXUVWRknQtaudUpqEP37gQuygf1+Gsj+g9WhOHOd6+w09zg5v
         YTlw==
X-Gm-Message-State: AB4q+uF9EByhp9/K2BcH1+hGQ+OgRK2RIyUNIPY5myzMp+xW57ydK/n6
	51S3afUMiCBhDvIF3OmNrtSmxUAo4Tvt7ZPbLmRz7xFt+RrSWxCMw+aVAgTxEaxM
X-Gm-Gg: AZFdTZcIEwS76C1hnGJh0gWtoDBzSDMI1/LuNbwEiakqah9wUPXUAQCf2BSAPYiPdq7
	FasyneVV0L/VhBweG5LPVNdMTfn2mGllDAXMbsQeqJsFkzMnZgYWp4HuyD7Y33DJ8UedgLdntsU
	jWmkBl7apYZxUOo9CnwOf4Ce0ePDHMI5+/AICCL1RY6XMl8AWXVN0eUdkSu/zdtUoyvI5xALtCe
	BuLTxJzurAiemhCDqkr2yMdrOnUH6VWvX3lnrlBYDwAdvjnnnfCcjqkXDTZozSalmDssCRmca9Q
	UlEG3fTokO93wmSX3LnHrHgOcP27MNoRxp10qOeG2fRdWUD+LYVHEVCc4m4ZbGz38/v3GTqN8Uc
	r98X6pdIj1gC75nIdA65BySmYsU1MrkikeZHRzGwn7wU089fv5cMDIJW+om+vPLYCSJCeVS80l0
	2tdX04kyJ2xoWij2KcpwP1KxNPBhrZLNeTkYIDqWCOF4iUn1NmzGjs8a3C8CC13zfuFcF+xm1az
	h24micNQzVGScZUsNCgUi0j2Omhx2/Y53sH1pmYSShWiuQVKnzMVHnR9btcy+zbJtnv5NITdLkN
	DL7yMun90RNSSKLHVNMB3FQ52dFSCJwg7sA5j41H5aiN1rIaQugFF97KpVuh9uS00+f8Wlb6mw+
	JZtUsJA4At6G2hOEj4oyo/anuIoaeQxkRI3z0RNmOuq7kVm35c5HR0GcGaP+8xQDo/eeYXJ3aqc
	5XmPge6t74ywEve4wW+3m3ptADubiizK0nQ9VH9klptf90dKCO/csOgYzZMfTIuh0PFrzq5mJKp
	hz3bS7XBAW61So61w==
X-Received: by 2002:a05:620a:290c:b0:93f:43a4:a47e with SMTP id af79cd13be357-9562af804b2mr4089222085a.43.1798492168772;
        Mon, 28 Dec 2026 13:09:28 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 234/423] libsemanage: clear the list of active modules when it cannot be made
Date: Mon, 28 Dec 2026 16:03:05 -0500
Message-ID: <20261228210648.3758819-234-stephen.smalley.work@gmail.com>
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

When semanage_get_active_modules() runs out of memory, it frees the
list of modules that it was building and leaves the pointer to it,
and in one case the number of its entries, with the caller.  Listing
the modules and committing a transaction free the list that they get
on every path, so the list is freed twice, and the entries of the
freed list can be destroyed as well.

Set the pointer to NULL and the number to 0 after the list is freed.

Fixes: 8da5b141e37f ("libsemanage: rewrite semanage_direct_list to not assume binary modular policies")
Reference: ANT-2026-MX2YWU4U
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              |   2 +
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +
 .../regression/test_active_modules_error.c    | 144 ++++++++++++++++++
 4 files changed, 154 insertions(+)
 create mode 100644 libsemanage/tests/regression/test_active_modules_error.c

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index a3819486d7ac..f9c208338da9 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -1515,6 +1515,8 @@ cleanup:
 			semanage_module_info_destroy(sh, &(*modinfo)[i]);
 		}
 		free(*modinfo);
+		*modinfo = NULL;
+		*num_modules = 0;
 	}
 
 	return status;
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 57f46a7985e8..1bd16c76dc44 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -33,4 +33,5 @@ test-genhomedircon-default-root
 /test-genhomedircon-context
 /test-copy-file-tmp
 /test-hll-filter
+test-active-modules-error
 test-genhomedircon-conflict
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 75f8e85136ab..aad73ce71fb7 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -24,6 +24,7 @@ clean distclean:
 	rm -rf $(OBJECTS) $(POLICIES) $(EXECUTABLE) test-config-empty
 	rm -f test-genhomedircon-parent test-ro-store-policydb
 	rm -f test-ro-store-self
+	rm -f test-active-modules-error
 	rm -f test-read-lock-release
 	rm -f test-install-stale-disabled
 	rm -f test-ro-store-clear
@@ -79,6 +80,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-ro-store-commit-num
 	./test-check-ext-changes
 	./test-activedb-flush
+	./test-active-modules-error
 	./test-port-legacy-range
 	./test-setfiles-link
 	./test-refresh-cil-checksum
@@ -181,6 +183,11 @@ test-python-module-buffer:
 test-python-module-strings:
 	$(PYTHON) regression/test_module_strings.py
 
+ALLOC_WRAPS = malloc calloc realloc strdup
+test: test-active-modules-error
+test-active-modules-error: regression/test_active_modules_error.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ALLOC_WRAPS)) $(LDLIBS)
+
 test: test-port-legacy-range
 test-port-legacy-range: regression/test_port_legacy_range.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_active_modules_error.c b/libsemanage/tests/regression/test_active_modules_error.c
new file mode 100644
index 000000000000..ed6905e5e3a8
--- /dev/null
+++ b/libsemanage/tests/regression/test_active_modules_error.c
@@ -0,0 +1,144 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include "handle.h"
+#include "modules.h"
+#include "policy.h"
+#include "semanage_store.h"
+
+/* Fail the fail_at'th allocation made while armed. */
+static bool armed;
+static unsigned allocations, fail_at, failures;
+static bool realloc_failed;
+
+static bool fail(void)
+{
+	if (!armed || ++allocations != fail_at)
+		return false;
+	failures++;
+	errno = ENOMEM;
+	return true;
+}
+
+void *__real_malloc(size_t size);
+void *__wrap_malloc(size_t size);
+void *__wrap_malloc(size_t size)
+{
+	return fail() ? NULL : __real_malloc(size);
+}
+
+void *__real_calloc(size_t nmemb, size_t size);
+void *__wrap_calloc(size_t nmemb, size_t size);
+void *__wrap_calloc(size_t nmemb, size_t size)
+{
+	return fail() ? NULL : __real_calloc(nmemb, size);
+}
+
+void *__real_realloc(void *ptr, size_t size);
+void *__wrap_realloc(void *ptr, size_t size);
+void *__wrap_realloc(void *ptr, size_t size)
+{
+	if (fail()) {
+		realloc_failed = true;
+		return NULL;
+	}
+	return __real_realloc(ptr, size);
+}
+
+char *__real_strdup(const char *s);
+char *__wrap_strdup(const char *s);
+char *__wrap_strdup(const char *s)
+{
+	return fail() ? NULL : __real_strdup(s);
+}
+
+static const struct {
+	uint16_t priority;
+	const char *name;
+	int enabled;
+} store[] = {
+	{ 400, "gamma", 1 }, { 400, "beta", 0 },  { 400, "alpha", 1 },
+	{ 100, "gamma", 1 }, { 100, "delta", 1 },
+};
+#define STORE_LEN ((int)(sizeof(store) / sizeof(store[0])))
+
+static bool list_all_error;
+
+/* Stands in for the module store; its own allocations never fail. */
+static int list_all(semanage_handle_t *sh, semanage_module_info_t **modinfos,
+		    int *modinfos_len)
+{
+	bool was_armed = armed;
+	semanage_module_info_t *all;
+	int i;
+
+	(void)sh;
+	if (list_all_error)
+		return -1;
+	armed = false;
+	all = calloc(STORE_LEN, sizeof(*all));
+	assert(all);
+	for (i = 0; i < STORE_LEN; i++) {
+		all[i].priority = store[i].priority;
+		all[i].name = strdup(store[i].name);
+		all[i].lang_ext = strdup("cil");
+		all[i].enabled = store[i].enabled;
+		assert(all[i].name && all[i].lang_ext);
+	}
+	armed = was_armed;
+	*modinfos = all;
+	*modinfos_len = STORE_LEN;
+	return 0;
+}
+
+static const struct semanage_policy_table funcs = { .list_all = list_all };
+
+int main(void)
+{
+	semanage_handle_t sh = { .funcs = &funcs, .is_connected = 1 };
+	semanage_module_info_t *modinfo = NULL;
+	int num_modules = 0, ret, i;
+	unsigned cases = 0;
+
+	/* The store cannot be listed. */
+	list_all_error = true;
+	assert(semanage_get_active_modules(&sh, &modinfo, &num_modules) == -1);
+	assert(modinfo == NULL && num_modules == 0);
+	list_all_error = false;
+	cases++;
+
+	/* Each allocation of the function fails in turn, then none does. */
+	for (fail_at = 1;; fail_at++) {
+		allocations = failures = 0;
+		armed = true;
+		ret = semanage_get_active_modules(&sh, &modinfo, &num_modules);
+		armed = false;
+		cases++;
+		if (!failures)
+			break;
+		/* Nothing is left for the caller to free a second time. */
+		assert(ret == -1);
+		assert(modinfo == NULL && num_modules == 0);
+	}
+	assert(fail_at > 1 && realloc_failed);
+
+	/* Highest priority, enabled modules, sorted by name. */
+	assert(ret == 0);
+	assert(num_modules == 3);
+	assert(!strcmp(modinfo[0].name, "alpha") && modinfo[0].priority == 400);
+	assert(!strcmp(modinfo[1].name, "delta") && modinfo[1].priority == 100);
+	assert(!strcmp(modinfo[2].name, "gamma") && modinfo[2].priority == 400);
+	for (i = 0; i < num_modules; i++)
+		semanage_module_info_destroy(&sh, &modinfo[i]);
+	free(modinfo);
+
+	printf("Active module list errors: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

