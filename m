Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492189;
	b=LT+xw+4iIVQ4llqYIz3eqpLrzCXTx4aapjDSAGO8kCyFPHfA4M/ZvRvcMSVshQWQSszs
	 ny/+vOm6C9rfRM3E4yOpcrc4gHNmrAjqzCGorZQrUYFh39rOaeVNNFFY17N0vTlgA9LuM
	 /rvOBM9o/tLgHQMqPOK0N2zc8Ag2QYojS433bXFECdaVYRFTChqt0szD6v6gb+5v71Dzj
	 zhhHVTFSiqRs8hrkCIzEvtT7yOAZApBcrvMcGINxuLq0hmRJkATVgNDCcmjjYhnkicjPW
	 uDIEMLq534jTb/HsSaVXomeSdt6fxzpJEocatP9Q5wvxKul4oGMVEOSDhmuVzyxNRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FbBLS81NoYhjpGdtG8rnpghUpJ88c5PX5NMnAGbq0Dg=;
	b=SwNNzsFMecYaFVR8VB3ledmIwku1qwktkDzeayZ7HYW/3vvxltb5FElHrS08XE71jhv6
	 BW5Xn+enXsUUHVpMnmTq0x1jDlVSEC0Mscp9ybscpE3If+9OtnlZEkf32jnbVNmB95xFl
	 p64l5QDlcm/yJplUOadsjD28xy2hzfGTGo9BOJUYla4fNXB//r/78e4FAQz6CYzIoqZmY
	 xivgm1x+3xnAlfykBbwCaDAZCP/HXliIXKd4nwATOW4x8LC6uBhjU+acB+rTVd+m5nGnT
	 4C92mpeYEB+0lTNpn9dh1l2c76OpIq0wTlPiCzXuJ4HYirM9bvyPgp9tS03UJHWg59w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZL3tstt;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C53D606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C53D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZL3tstt
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-95460a4e78cso689642585a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492188; x=1799096988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FbBLS81NoYhjpGdtG8rnpghUpJ88c5PX5NMnAGbq0Dg=;
        b=eZL3tstt1mPodQYPCX9g9Cgwaa0gWoad8awvwgqhJHlwc0fY7k67x59ThtMpfqdxwR
         5QUREdrVr1uJOug8o8ZzlUnzrlUNHqVr2SI+OIM8A2oIfpgPtN7Du+CFgK4bA7tN0nHI
         1IpzLQXTW+ThDFXj0uEOejEIqwBsDmm8rDF8x2Bhj3L6H0x239lwE4Z5AQMIlsuh3NPq
         mMd2y4mdK+GdKj2mrCLDjCLcNL3yn/F70ccCEARy0LrkDqpDQQYPAzWvCn78vIXv8XcU
         IF5XngQVlI+xx2TDhw+XpzUH1U6P+UEBfVqZ886Scj9VSf+K/LOtMfjV8B2gSg2TKkAy
         zgUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492188; x=1799096988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FbBLS81NoYhjpGdtG8rnpghUpJ88c5PX5NMnAGbq0Dg=;
        b=bILv0z+CsiuhHzUkRzzUSLQ2QYAQd2AN2zyiqLBN4usn58tw/DtubWDSu6Bqm3SV+B
         xLf6wzWTGnLlIzsk+HoUt8aN0GkDOVtTQuIu1GwxIrPXEG2NJjTM81uAZfuOwHwO6qhW
         W/2QRrTtLnv5TaU0ZVma38WNamPbcermcLoaTASkWPf3u/V0/UaIuFg3NO3wIT/oQJSG
         K34igZOYnxlTJU4m2rOY4vaabpXRQ+QadGqXP2teDftrjL2sFvJ158I41t2KHQ0LNGvx
         15xqTNb0berVihsPsxv2RA7W2cPrgnRHAgF+0PdVp3DMKgKuRf5nKuWl46dgpfee6S+K
         dEIg==
X-Gm-Message-State: AB4q+uGkFwd3vSzy4YFPakVEvBDQs79sW2WQpCozkaTc117gwi6dv7QF
	sz89UmiD0NQ9JJ1dlL5f6WFpXbJR3+0nUYSElEOS9pmJrnVjWu515CHrbpe2fifh
X-Gm-Gg: AZFdTZcKlpecn7CknE/3LEFVJgFRth9v4HA6RSCZrTCRtWwDZTS/Mz3NDALVJHlv+PX
	wrJtQ09iFiMJnGHrTSLpnISgT5gi2XR6lcHFovr+drYa1lQhArSSnBoi3vf5c5R4aJpcGWwYdJF
	m27ewkZfCTDzNqsvu7Z1qFCjftBPC5le4XiCN617vw3Kf/XkwBrw9t7n5GxaIGl3AVbefzhJOaT
	SMgQqvfzFSZ8J//1BzMsfcEQbbKbz7/+ebPpXpSbtkxaPJUf3fbGDI8dT33O3lym+EVc49Cp3FV
	t7IcqdxAWgulHu/wnNsYgBXQVTsTGm6ROLiybj5AOKgJFmhfsTjOaGKtEgLkOpuUi4FtXpQcemy
	5DmPDw2gxsPAcYpzTppgsYZJAQPQDQOVuPN7Mkn+MfUVQbsmdRyWbmbeJ9IB2VQui4UlQ7KNLbq
	o/t1QcGOdE1DOTX9RTAj9YhTSrKeDhjDPvHDIwtUb5cfHmAkghVdZGQR/6eI1TV/+WRUnRs5cG/
	vCsyG97GnFxoHHVFAZkYbmcSqzmDmlX5EA0a6lOi5sU7YmUpBWcb97/Ra5lFaumD4zIhpmE77uB
	V7taTIMIdzyjAUL/QNY/1sqbdO3OL8cOLkj8Fas2v5PgGZOvm/4G1zJPc0ECBFmGamJLTZfCkYv
	P/eJxmSAJrQdGlBjoHqdHPZiC5aSCt5dFIDEgmSUB6NDufKHlitRtYK0xi4N5P7bsCmv3efI+gS
	upcEpZ1F8L64K9BNl/F+vF2/Ot+P6spQBORePLrlMDRpIzjGTTq86f9B3pcO+2l61YWG14
X-Received: by 2002:a05:620a:448f:b0:949:70ec:7e76 with SMTP id af79cd13be357-9562784233fmr3557236785a.1.1798492188066;
        Mon, 28 Dec 2026 13:09:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:47 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 268/423] libselinux: audit2why: free the constraint text when it is not returned
Date: Mon, 28 Dec 2026 16:03:39 -0500
Message-ID: <20261228210648.3758819-268-stephen.smalley.work@gmail.com>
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

analyze() gets the text of the violated constraints in a buffer and
frees it when the answer is that a constraint denied the access.
The buffer may also be filled when the answer is another one, that
the access is allowed or that a role or a type bound denied it, and
then it was leaked.  A program that analyzes many denials, as
audit2allow, grows with each of them.

Free the buffer on these answers too.

Fixes: 6d0f11142172 ("Change audit2why to return constraint information on denial.")
Reference: ANT-2026-E8WQEBUY
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/audit2why.c                   |   6 +-
 libselinux/tests/.gitignore                  |   1 +
 libselinux/tests/Makefile                    |   6 +
 libselinux/tests/python-stub/Python.h        |  48 ++++++
 libselinux/tests/test_audit2why_reason_buf.c | 162 +++++++++++++++++++
 5 files changed, 222 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/python-stub/Python.h
 create mode 100644 libselinux/tests/test_audit2why_reason_buf.c

diff --git a/libselinux/src/audit2why.c b/libselinux/src/audit2why.c
index 0552f690b63d..098e700b6cce 100644
--- a/libselinux/src/audit2why.c
+++ b/libselinux/src/audit2why.c
@@ -426,8 +426,10 @@ static PyObject *analyze(PyObject *self __attribute__((unused)), PyObject *args)
 	if (rc < 0)
 		RETURN(BADCOMPUTE)
 
-	if (!reason)
+	if (!reason) {
+		free(reason_buf);
 		RETURN(ALLOW)
+	}
 
 	if (reason & SEPOL_COMPUTEAV_TE) {
 		avc->ssid = ssid;
@@ -492,6 +494,8 @@ static PyObject *analyze(PyObject *self __attribute__((unused)), PyObject *args)
 		RETURN(CONSTRAINT)
 	}
 
+	free(reason_buf);
+
 	if (reason & SEPOL_COMPUTEAV_RBAC)
 		RETURN(RBAC)
 
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index b13c90629f15..a649e8f8ccbd 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -57,3 +57,4 @@ test-restorecon-digest
 /test-matchpathcon-verify
 /test-class-cache-flush
 /test-restorecon-mounts
+/test-audit2why-reason-buf
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 06cd9ca8a0c9..78535e182d91 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -77,6 +77,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-digest-rule-order
 	./test-restorecon-alt-rootpath
 	./test-restorecon-foreign-proc
+	./test-audit2why-reason-buf
 	./test-avc-open-setenforce
 	./test-context-check-failure
 	./test-restorecon-xattr-symlink
@@ -135,6 +136,7 @@ clean:
 	rm -f test-validate-lifetime
 	rm -f test-matchpathcon-verify
 	rm -f test-restorecon-mounts
+	rm -f test-audit2why-reason-buf
 	rm -f test-class-cache-flush
 	rm -f test-label-init-failure
 
@@ -324,6 +326,10 @@ test: test-restorecon-mounts
 test-restorecon-mounts: test_restorecon_mounts.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(MOUNTS_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
+test: test-audit2why-reason-buf
+test-audit2why-reason-buf: test_audit2why_reason_buf.c python-stub/Python.h ../src/audit2why.c ../src/libselinux.a ../../libsepol/src/libsepol.a
+	$(CC) -Ipython-stub $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libselinux.a ../../libsepol/src/libsepol.a -Wl,--wrap=sepol_compute_av_reason_buffer,--wrap=free $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-matchpathcon-verify
 test-matchpathcon-verify: test_matchpathcon_verify.c ../utils/matchpathcon.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libselinux.a -Wl,--wrap=lgetxattr,--wrap=security_canonicalize_context_raw $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/python-stub/Python.h b/libselinux/tests/python-stub/Python.h
new file mode 100644
index 000000000000..0be970332d05
--- /dev/null
+++ b/libselinux/tests/python-stub/Python.h
@@ -0,0 +1,48 @@
+/*
+ * Stand-in for the Python C API: lets audit2why.c build with no interpreter.
+ * A list doubles as its only element; the test supplies PyObject and the rest.
+ */
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/types.h>
+
+typedef struct PyObject PyObject;
+typedef ssize_t Py_ssize_t;
+
+typedef struct {
+	const char *name;
+	PyObject *(*meth)(PyObject *self, PyObject *args);
+	int flags;
+	const char *doc;
+} PyMethodDef;
+
+struct PyModuleDef {
+	int base;
+	const char *name;
+	const char *doc;
+	Py_ssize_t size;
+	PyMethodDef *methods;
+	void *slots, *traverse, *clear, *free;
+};
+
+#define METH_VARARGS 1
+#define PyMODINIT_FUNC PyObject *
+#define PyModuleDef_HEAD_INIT 0
+#define PyModule_Create(def) ((void)(def), Py_None)
+#define PyModule_AddIntConstant(module, name, value) ((void)(value))
+#define Py_None ((PyObject *)NULL)
+#define Py_RETURN_NONE return Py_None
+#define Py_DECREF(op) ((void)(op))
+#define PyErr_Occurred() 0
+#define PyErr_SetString(type, message) ((void)(message), abort())
+#define PyList_New(len) ((void)(len), Py_None)
+#define PyList_Size(list) 1
+#define PyList_GetItem(list, index) (list)
+#define PyList_SetItem(list, index, item) ((void)(index))
+
+extern int PyList_Type;
+
+int PyArg_ParseTuple(PyObject *args, const char *format, ...);
+PyObject *Py_BuildValue(const char *format, ...);
+const char *PyUnicode_AsUTF8(PyObject *unicode);
diff --git a/libselinux/tests/test_audit2why_reason_buf.c b/libselinux/tests/test_audit2why_reason_buf.c
new file mode 100644
index 000000000000..ebfa79d8202a
--- /dev/null
+++ b/libselinux/tests/test_audit2why_reason_buf.c
@@ -0,0 +1,162 @@
+#define _GNU_SOURCE
+#include <assert.h>
+#include <stdarg.h>
+#include <sepol/cil/cil.h>
+
+#include "../src/audit2why.c"
+
+/* One analyze() call: its arguments, the one permission, the answer code. */
+struct PyObject {
+	const char *scon, *tcon, *tclass, *perm;
+	int answer;
+};
+
+static int answer;
+static unsigned buffers;
+static char *pending;
+
+int PyList_Type;
+
+int PyArg_ParseTuple(PyObject *args, const char *format, ...)
+{
+	va_list ap;
+
+	if (strcmp(format, ":finish") == 0)
+		return 1;
+	va_start(ap, format);
+	*va_arg(ap, const char **) = args->scon;
+	*va_arg(ap, const char **) = args->tcon;
+	*va_arg(ap, const char **) = args->tclass;
+	(void)va_arg(ap, int *);
+	*va_arg(ap, PyObject **) = args;
+	va_end(ap);
+	return 1;
+}
+
+PyObject *Py_BuildValue(const char *format, ...)
+{
+	va_list ap;
+
+	assert(format[0] == 'i');
+	va_start(ap, format);
+	answer = va_arg(ap, int);
+	va_end(ap);
+	return Py_None;
+}
+
+const char *PyUnicode_AsUTF8(PyObject *unicode)
+{
+	return unicode->perm;
+}
+
+int __real_sepol_compute_av_reason_buffer(
+	sepol_security_id_t ssid, sepol_security_id_t tsid,
+	sepol_security_class_t tclass, sepol_access_vector_t requested,
+	struct sepol_av_decision *avd, unsigned int *reason, char **reason_buf,
+	unsigned int flags);
+int __wrap_sepol_compute_av_reason_buffer(
+	sepol_security_id_t ssid, sepol_security_id_t tsid,
+	sepol_security_class_t tclass, sepol_access_vector_t requested,
+	struct sepol_av_decision *avd, unsigned int *reason, char **reason_buf,
+	unsigned int flags);
+int __wrap_sepol_compute_av_reason_buffer(sepol_security_id_t ssid,
+					  sepol_security_id_t tsid,
+					  sepol_security_class_t tclass,
+					  sepol_access_vector_t requested,
+					  struct sepol_av_decision *avd,
+					  unsigned int *reason,
+					  char **reason_buf, unsigned int flags)
+{
+	int rc = __real_sepol_compute_av_reason_buffer(
+		ssid, tsid, tclass, requested, avd, reason, reason_buf, flags);
+
+	pending = *reason_buf;
+	if (pending)
+		buffers++;
+	return rc;
+}
+
+void __real_free(void *ptr);
+void __wrap_free(void *ptr);
+void __wrap_free(void *ptr)
+{
+	if (ptr == pending)
+		pending = NULL;
+	__real_free(ptr);
+}
+
+int main(void)
+{
+	/* Writing a file and signalling a process both need the same user. */
+	const char cil[] =
+		"(class file (read write getattr unlink)) "
+		"(class process (transition signal)) "
+		"(classorder (file process)) (sid kernel) (sidorder (kernel)) "
+		"(type app_t) (type child_t) (type etc_t) "
+		"(typebounds app_t child_t) "
+		"(role r1) (role r2) (roletype r1 app_t) (roletype r1 child_t) "
+		"(roletype r1 etc_t) (roletype r2 app_t) "
+		"(user u1) (userrole u1 r1) (user u2) (userrole u2 r1) "
+		"(userrole u2 r2) (sensitivity s0) (sensitivityorder (s0)) "
+		"(userlevel u1 (s0)) (userrange u1 ((s0)(s0))) "
+		"(userlevel u2 (s0)) (userrange u2 ((s0)(s0))) "
+		"(sidcontext kernel (u1 r1 app_t ((s0)(s0)))) "
+		"(allow app_t etc_t (file (read write getattr))) "
+		"(allow child_t etc_t (file (read write getattr))) "
+		"(allow app_t self (process (transition signal))) "
+		"(constrain (file (write)) (eq u1 u2)) "
+		"(constrain (process (signal)) (eq u1 u2)) "
+		"(constrain (file (getattr)) (neq t1 app_t))";
+	PyObject cases[] = {
+		{ "u1:r1:app_t", "u2:r1:etc_t", "file", "read", ALLOW },
+		{ "u1:r1:app_t", "u2:r1:etc_t", "file", "unlink", TERULE },
+		{ "u1:r1:app_t", "u2:r1:etc_t", "file", "write", CONSTRAINT },
+		{ "u1:r1:app_t", "u2:r2:app_t", "process", "transition", RBAC },
+		{ "u1:r1:child_t", "u2:r1:etc_t", "file", "getattr", BOUNDS },
+	};
+	const unsigned count = sizeof(cases) / sizeof(cases[0]);
+	unsigned leaks = 0;
+	cil_db_t *db;
+	sepol_policydb_t *p;
+	void *image;
+	size_t size;
+
+	cil_db_init(&db);
+	assert(db);
+	assert(cil_add_file(db, "test.cil", cil, sizeof(cil) - 1) == 0);
+	assert(cil_compile(db) == 0);
+	assert(cil_build_policydb(db, &p) == 0);
+	cil_db_destroy(&db);
+	assert(sepol_policydb_to_image(NULL, p, &image, &size) == 0);
+	sepol_policydb_free(p);
+
+	avc = calloc(1, sizeof(*avc));
+	assert(avc);
+	avc->handle = sepol_handle_create();
+	assert(avc->handle);
+	assert(sepol_policydb_create(&avc->policydb) == 0);
+	assert(sepol_policydb_from_image(avc->handle, image, size,
+					 avc->policydb) == 0);
+	free(image);
+	sepol_set_policydb(&avc->policydb->p);
+	assert(sepol_sidtab_init(&sidtab) == 0);
+	sepol_set_sidtab(&sidtab);
+
+	for (unsigned i = 0; i < count; i++) {
+		answer = UNKNOWN;
+		analyze(NULL, &cases[i]);
+		assert(answer == cases[i].answer);
+		/* A constraint is violated each time, asked about or not. */
+		assert(buffers == i + 1);
+		if (pending) {
+			fprintf(stderr, "reason buffer leaked for answer %d\n",
+				answer);
+			leaks++;
+		}
+	}
+
+	finish(NULL, NULL);
+	assert(leaks == 0);
+	printf("audit2why-reason-buf: %u cases passed\n", count);
+	return 0;
+}
-- 
2.56.1

