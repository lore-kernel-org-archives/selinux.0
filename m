Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742538;
	b=JQ+JjbIIygVEapUjA3I9nb9hP6UfHyRbgCMcmw5kpOZNlufnMG5acWKByfkWreNfgH5Z
	 QaK2QgTxrsGnHizCHFudFaxaDyIBDRwcwrTyxDNNOzYeYyqTa7dFEzyiRZZHMGtAvB2cs
	 A7Iszphofe+th+DSCq8LN8unJak+4l8vg7DVW7QJ/AxceUVMpnJn2kr+YYPE/Hnn1awiw
	 jQBK0NitUkjQpvpEbWPN61G3y436pnmQdxqipU3uU2nms9GGPt9/+pyOVbK3Lp6/Fvrwv
	 ooIJU0c/Hvq4xFXAyjdnu8PP4VbfEj7raKN7P/9HdPj8iknB1aEJwoIzWmc4MjMuX+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pJmrtnCbt/vEBJMTVy1IjnRP8tvKJn41Dl3grUbcr0A=;
	b=oUCgk9PYE/WLB5p/Tj2CyAvt2Q5s9sRtP0OMjGtIpQQEhtjTiCq0NxOiJQiK/xa0k39Q
	 lNHg+LJqkY0OUGpfhyImOUcW74XaU7m/bwZ8xRqQqq5lNdg4zhwa5ufLb379stLXYDvuD
	 0eb2CSsP2+pTVpIXWZV/SdimTAupo50YNxEBlTJZhYAy0nqUX2Vd9LgkgZzLDK+ri+EZj
	 yWBGHnU0K/g9rbWpWHDEPvHSS8pUhn8T1XRhv61PcwnT76NicR71fswM0WqxywkgRb9Ik
	 pWVKi8JRj8SJ8lQY4Il+z7ddq/bos3KoKn2GLZ0UH8Z/n/uty5+k5Quy2vrALaN+mgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnAFeLUn;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2AA606A684
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE2AA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnAFeLUn
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5608e3fb864so97519731cf.3
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742536; x=1799347336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJmrtnCbt/vEBJMTVy1IjnRP8tvKJn41Dl3grUbcr0A=;
        b=KnAFeLUnIjhWHZdDopcZSnbcFSXGWYs4dkEPJGyGRiC3oZ9BJUPiGpZPqYw0grhebD
         7jD2AtcxwDXCC9KYICAP/pBbdlDEribdQ3VciOqmcbVczJbyhnzBmZY/Q7GxKGc/30q/
         oM+WwR1PuXmPkn7GAUc8Ikp1rRc5sowpQzlS/pp/Ngp9dXycHX0Os+CAt8KTN9cvFNu4
         L7TR9rIDgxe4crOijDizjlf7v8HRjgwah8k0vuRVEl00eB5+jQDbYk+IKMWigRJxzX16
         pjlHPJm0jl48/UQSeuvxMAWxdzwJ5MXUiz6kV+jH+JkYP/Eh+NnMv7zR8y4bYKSh81jf
         HAdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742537; x=1799347337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJmrtnCbt/vEBJMTVy1IjnRP8tvKJn41Dl3grUbcr0A=;
        b=e92dcSFWF2PeKTepxPEDuWkpoJJQvEl52Zxq4QSAZG/eMjz2hdzJSLL9hXCc16K0eo
         KOxpz7WHHl53XwGk30KLL9gWIzKJ50elLMsLvDrMOL7ObGaJyhm85Bn8XzUGAtFHfOhc
         GmrsgfL1y8dA8CXVe3CmQwjShiAtDtBuYtDDlqrWCUsGWoD4hRF8f4oJdczJxboVxFSq
         4s1MGRkKR53rpP3ww5oyMaBZW3f9CzcW98z4Aq9yI8H54jOU8XATv07QvhPgb/Fy9ZBa
         VVb7CWvKb6CWUDLILpVJbaDvpLlUWwSFEaHloVb6wLDOH0TwaIWTfEXBnhbIfcrag6oc
         cOog==
X-Gm-Message-State: AB4q+uFw0WW6Gz4LkiE1irkJEHvyfnZz//M9qfwYThxx0PnUUigkaKff
	NVHp78fp2pLas523bCcVVPh+kn6FrNHnOWZTd8KUe5gGcWjL+s74MiTzfh9cTe/c
X-Gm-Gg: AZFdTZcwzDr9uXdXNP1nmDu4RBHu50UYrVfxf0FDTEuoMsSVoKrkJf9LawtZy8aHOXs
	ED9BXQQae6Lfke7hgnNnocs9s3y7JrYOwip0efwJvMrSCtV+wiWK2dtiFeiRpu/6TErD1BJbqm5
	uQMxTAhHe4f9dxl3nluKczerX1Dbm/WudxwiY7sQcSN9ktV328KUzQNHV22iJ/5oBD2VI493UnN
	Z16sL59YUGQ6ghR4D+GR7A/lnZsBwXv5bHZ/2Ny/RkMktMO/7xW9GvNT6rxLK7EO8cOpy+t6qn+
	IPhRBsaPJxFbE6hEmN2Kcqshy/baPuo13mZI00F+zXKRCkB1WVVIK3pcRF0hzV8QOoCuZBFxdQy
	4csXFbC19jwmgr+q6gIWnzScgAZP9+6vZauEqvlWQF2T7APozP1il6YTL7rc21bSopuZz8kaSHM
	JBnJIOsGThxx4ydYpG2ofejJZImQzJrL7Lp+XNMmzfVDGiZ6FQLSdPQWRfu73nDuslnR/3G71of
	jrD4JhOJMYdeT/MVfsff7UKt/Us9Rsiuj+x2ao8g+TMu3uy99vcyn0aaeBHdjmibpnQUHVCVwpc
	8qV5PGxfG29dw9bHzeuNLN1QmVrxfBdxrhirwQNi0V8snYYol3VbhZx/d9C3VaxDZ1O3htvOBEg
	ElXe2uRwyfdtPweEd1242LaRTAk85tFYjjCWOT8xNA1rgtPCjwGykDL5QG0M7AuoIfBlIDPVGiJ
	ZEXMOQBLpymqfL7DYgfOubV+JlziaUjvMPN3rCqVIJKvdgSXUGKxQo5wea/hSm5IfP+E0F
X-Received: by 2002:a05:622a:8d0e:b0:560:7b4d:2fa5 with SMTP id d75a77b69052e-5608f4a3904mr418262441cf.68.1798742536297;
        Thu, 31 Dec 2026 10:42:16 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm300041981cf.7.2026.12.31.10.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 3/5] libselinux: refuse a raw context with white space or control characters
Date: Thu, 31 Dec 2026 13:41:12 -0500
Message-ID: <20261231184115.536711-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231184115.536711-1-stephen.smalley.work@gmail.com>
References: <20261231184115.536711-1-stephen.smalley.work@gmail.com>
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

The functions that ask the kernel for a decision write their contexts
into the query as they are, with a blank between its parts:

    <scon> <tcon> <class> <requested>

The kernel takes the first three parts.  A target context that ends in
a blank and a number therefore gives the class of the query, and the
class that the caller asked about is not read.  With the number of the
class dir after the context of /etc, security_compute_av_raw() for the
class file returns the decision for dir:

    tcon etc_t, class file                     allowed=0xfffffff
    tcon etc_t, class dir                      allowed=0xfffffbff
    tcon "etc_t <dir>", class file (space)     allowed=0xfffffbff

A byte 0xa0 or a vertical tab in place of the blank does the same.  A
blank in the source context lets the string give the target as well.
avc_has_perm() and selinux_check_access() get their decisions this way.

The AVC gives a SID to any string and writes the context of a SID into
its audit messages as it is.  A context that the kernel has rejected is
in the record of the denial, with all of its bytes: a blank and
"scontext=..." in it read as further fields of the record, a newline
ends the record, an escape character reaches the terminal of whoever
reads the log.

No context that a policy accepts has white space, a control character
or a byte that is not ASCII.  Refuse a raw context that has one, with
EINVAL:

- in the userspace AVC, when a context gets its SID.  A context that
  has a SID is not checked again.  A NULL context, which the lookup
  that comes first read, is refused before it.

- in security_compute_av_flags_raw(), security_compute_create_name_raw(),
  security_compute_member_raw(), security_compute_relabel_raw(),
  security_compute_user_raw(), for which the user name is checked as
  well, and security_validatetrans_raw(), before anything is written
  to selinuxfs.

The translated form of a context may have blanks in its range and is
not checked, nor are the context_*() functions changed for that reason.

A caller that passes a context with a newline at its end, which the
kernel took for the end of the context, now gets EINVAL.

The man pages said that the AVC does not check the contexts that it
logs.  Say what is refused now and what is still not checked.

Reference: ANT-2026-OAFUS2E2
Reference: ANT-2026-G5SXG92V
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/avc_context_to_sid.3  |  25 ++-
 libselinux/man/man3/security_compute_av.3 |   8 +-
 libselinux/src/avc_sidtab.c               |  16 +-
 libselinux/src/compute_av.c               |   3 +
 libselinux/src/compute_create.c           |   3 +
 libselinux/src/compute_member.c           |   3 +
 libselinux/src/compute_relabel.c          |   3 +
 libselinux/src/compute_user.c             |   3 +
 libselinux/src/selinux_internal.h         |  23 +++
 libselinux/src/validatetrans.c            |   4 +
 libselinux/tests/.gitignore               |   1 +
 libselinux/tests/Makefile                 |   6 +
 libselinux/tests/test_context_bytes.c     | 239 ++++++++++++++++++++++
 13 files changed, 324 insertions(+), 13 deletions(-)
 create mode 100644 libselinux/tests/test_context_bytes.c

diff --git a/libselinux/man/man3/avc_context_to_sid.3 b/libselinux/man/man3/avc_context_to_sid.3
index 64637852f90a..079945804d42 100644
--- a/libselinux/man/man3/avc_context_to_sid.3
+++ b/libselinux/man/man3/avc_context_to_sid.3
@@ -26,19 +26,18 @@ in the memory referenced by
 .IR sid .
 The context is translated to its raw form first, by
 .BR mcstransd (8)
-if that is running, and is not checked: the result gets a SID whether it is
-valid or not, also when the kernel has rejected it.
+if that is running. A raw context that has white space, a control character or
+a byte that is not ASCII gets no SID: the call fails with
+.BR EINVAL .
+No context that a policy accepts has one. The context is not checked beyond
+that: the result gets a SID whether the loaded policy accepts it or not, also
+when the kernel has rejected it.
 .sp
-The AVC writes the raw context of a SID into its audit messages without
-escaping it. White space, control characters and text that reads as further
-fields of the message go into the message as they are, and the bytes need not
-be the ones that the caller passed, since the translation can change them.
+The AVC writes the raw context of a SID into its audit messages as it is.
 .BR security_check_context (3)
-tells whether the loaded policy accepts a context. It does not encode a
-context for an audit field, and a caller cannot encode one itself, as the
-access decisions are made for the same string. A caller that takes a context
-from a source that is not trusted has to reject, before it passes it on, any
-that it does not want in its audit messages as it is.
+tells whether the loaded policy accepts a context. A caller that takes a
+context from a source that is not trusted has to reject, before it passes it
+on, any that it does not want in its audit messages.
 
 .BR avc_sid_to_context ()
 returns a copy of the context represented by
@@ -62,6 +61,10 @@ is set appropriately.
 .
 .SH "ERRORS"
 .TP
+.B EINVAL
+No context was given, or the raw context has white space, a control character
+or a byte that is not ASCII.
+.TP
 .B ENOMEM
 An attempt to allocate memory failed.
 .SH "NOTES"
diff --git a/libselinux/man/man3/security_compute_av.3 b/libselinux/man/man3/security_compute_av.3
index bf255d93de50..b61b59a82625 100644
--- a/libselinux/man/man3/security_compute_av.3
+++ b/libselinux/man/man3/security_compute_av.3
@@ -166,7 +166,7 @@ translation.
 .BR selinux_check_access ()
 is used to check if the source context has the access permission for the specified class on the target context.
 The contexts are translated to their raw form, and the raw contexts are written into the audit message
-without escaping, also if they are not valid: see
+as they are, also if the loaded policy does not accept them: see
 .BR avc_context_to_sid (3).
 
 .BR selinux_check_passwd_access ()
@@ -185,6 +185,12 @@ function.
 .
 .SH "RETURN VALUE"
 Returns zero on success or \-1 on error.
+A raw context that has white space, a control character or a byte that is not
+ASCII is not sent to the kernel, which would take what follows the white space
+for the next part of the query: the call fails with
+.BR EINVAL .
+The same holds for the user name given to
+.BR security_compute_user ().
 .
 .SH "THREAD SAFETY"
 .sp
diff --git a/libselinux/src/avc_sidtab.c b/libselinux/src/avc_sidtab.c
index 0c526e1ac930..cee756c7a2c5 100644
--- a/libselinux/src/avc_sidtab.c
+++ b/libselinux/src/avc_sidtab.c
@@ -90,14 +90,28 @@ const struct security_id *sidtab_context_lookup(const struct sidtab *s,
 int sidtab_context_to_sid(struct sidtab *s, const char *ctx, security_id_t *sid)
 {
 	struct sidtab_node *new;
-	const struct security_id *lookup_sid = sidtab_context_lookup(s, ctx);
+	const struct security_id *lookup_sid;
 
+	/* the lookup reads the context */
+	if (!ctx) {
+		*sid = NULL;
+		errno = EINVAL;
+		return -1;
+	}
+
+	lookup_sid = sidtab_context_lookup(s, ctx);
 	if (lookup_sid) {
 		/* Dropping const is fine since our sidtab parameter is non-const. */
 		*sid = (struct security_id *)lookup_sid;
 		return 0;
 	}
 
+	/* nothing is checked for a context that has a SID already */
+	if (raw_context_check(ctx) < 0) {
+		*sid = NULL;
+		return -1;
+	}
+
 	new = sidtab_insert(s, ctx);
 	if (new == NULL) {
 		*sid = NULL;
diff --git a/libselinux/src/compute_av.c b/libselinux/src/compute_av.c
index 21a3517e2c6f..9cc1c4968592 100644
--- a/libselinux/src/compute_av.c
+++ b/libselinux/src/compute_av.c
@@ -26,6 +26,9 @@ int security_compute_av_flags_raw(const char *scon, const char *tcon,
 		return -1;
 	}
 
+	if (raw_context_check(scon) < 0 || raw_context_check(tcon) < 0)
+		return -1;
+
 	snprintf(path, sizeof path, "%s/access", selinux_mnt);
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
diff --git a/libselinux/src/compute_create.c b/libselinux/src/compute_create.c
index dfc09c9a8897..bf7045d22e2a 100644
--- a/libselinux/src/compute_create.c
+++ b/libselinux/src/compute_create.c
@@ -62,6 +62,9 @@ int security_compute_create_name_raw(const char *scon, const char *tcon,
 		return -1;
 	}
 
+	if (raw_context_check(scon) < 0 || raw_context_check(tcon) < 0)
+		return -1;
+
 	snprintf(path, sizeof path, "%s/create", selinux_mnt);
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
diff --git a/libselinux/src/compute_member.c b/libselinux/src/compute_member.c
index b22cfc4b54d4..dc87d7a0d661 100644
--- a/libselinux/src/compute_member.c
+++ b/libselinux/src/compute_member.c
@@ -23,6 +23,9 @@ int security_compute_member_raw(const char *scon, const char *tcon,
 		return -1;
 	}
 
+	if (raw_context_check(scon) < 0 || raw_context_check(tcon) < 0)
+		return -1;
+
 	snprintf(path, sizeof path, "%s/member", selinux_mnt);
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
diff --git a/libselinux/src/compute_relabel.c b/libselinux/src/compute_relabel.c
index 604162648452..54aa9147b0b7 100644
--- a/libselinux/src/compute_relabel.c
+++ b/libselinux/src/compute_relabel.c
@@ -23,6 +23,9 @@ int security_compute_relabel_raw(const char *scon, const char *tcon,
 		return -1;
 	}
 
+	if (raw_context_check(scon) < 0 || raw_context_check(tcon) < 0)
+		return -1;
+
 	snprintf(path, sizeof path, "%s/relabel", selinux_mnt);
 	fd = open(path, O_RDWR | O_CLOEXEC);
 	if (fd < 0)
diff --git a/libselinux/src/compute_user.c b/libselinux/src/compute_user.c
index d81afced5ec5..0ba263d65670 100644
--- a/libselinux/src/compute_user.c
+++ b/libselinux/src/compute_user.c
@@ -24,6 +24,9 @@ int security_compute_user_raw(const char *scon, const char *user, char ***con)
 		return -1;
 	}
 
+	if (raw_context_check(scon) < 0 || raw_context_check(user) < 0)
+		return -1;
+
 	selinux_log(
 		SELINUX_WARNING,
 		"Direct use of security_compute_user() is deprecated, switch to get_ordered_context_list()\n");
diff --git a/libselinux/src/selinux_internal.h b/libselinux/src/selinux_internal.h
index 4fc69fa9f1e1..18de4a60301a 100644
--- a/libselinux/src/selinux_internal.h
+++ b/libselinux/src/selinux_internal.h
@@ -226,6 +226,29 @@ static inline void selinux_reset_errno(int *saved_errno)
 	errno = *saved_errno;
 }
 
+/*
+ * A raw context has no white space, no control character and no byte that
+ * is not ASCII. The kernel takes white space for the end of a context in
+ * what is written to selinuxfs, and the AVC writes its contexts into audit
+ * messages as they are. Returns 0, or -1 with errno set to EINVAL.
+ */
+static inline int raw_context_check(const char *con)
+{
+	const unsigned char *p = (const unsigned char *)con;
+
+	if (!p) {
+		errno = EINVAL;
+		return -1;
+	}
+	for (; *p; p++) {
+		if (*p < 0x21 || *p > 0x7e) {
+			errno = EINVAL;
+			return -1;
+		}
+	}
+	return 0;
+}
+
 #define SELINUX_PROTECT_ERRNO                             \
 	__attribute__((__cleanup__(selinux_reset_errno))) \
 	__attribute__((__unused__)) int _saved_errno = errno
diff --git a/libselinux/src/validatetrans.c b/libselinux/src/validatetrans.c
index d837b9f3d375..9d3250b6a7b8 100644
--- a/libselinux/src/validatetrans.c
+++ b/libselinux/src/validatetrans.c
@@ -24,6 +24,10 @@ int security_validatetrans_raw(const char *scon, const char *tcon,
 		return -1;
 	}
 
+	if (raw_context_check(scon) < 0 || raw_context_check(tcon) < 0 ||
+	    raw_context_check(newcon) < 0)
+		return -1;
+
 	snprintf(path, sizeof path, "%s/validatetrans", selinux_mnt);
 	fd = open(path, O_WRONLY | O_CLOEXEC);
 	if (fd < 0) {
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index b7f21ac1c005..c1365ac0f8f3 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -69,6 +69,7 @@ test-restorecon-digest
 /test-validate-lifetime
 /test-matchpathcon-verify
 /test-class-cache-flush
+/test-context-bytes
 /test-matchpathcon-realpath
 /test-restorecon-mounts
 /test-avcstat
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index a8ca55e62ca7..551329bf6da9 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -108,6 +108,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-matchpathcon-verify
 	./test-restorecon-mounts
 	./test-class-cache-flush
+	./test-context-bytes
 
 clean:
 	rm -f test-config-mode
@@ -162,6 +163,7 @@ clean:
 	rm -f test-restorecon-foreign-proc
 	rm -f test-compare-order
 	rm -f test-validate-lifetime
+	rm -f test-context-bytes
 	rm -f test-matchpathcon-verify
 	rm -f test-matchpathcon-realpath
 	rm -f test-restorecon-mounts
@@ -417,6 +419,10 @@ test: test-validate-lifetime
 test-validate-lifetime: test_validate_lifetime.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
+test: test-context-bytes
+test-context-bytes: test_context_bytes.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-class-cache-flush
 test-class-cache-flush: test_class_cache_flush.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_context_bytes.c b/libselinux/tests/test_context_bytes.c
new file mode 100644
index 000000000000..e67b8896e22b
--- /dev/null
+++ b/libselinux/tests/test_context_bytes.c
@@ -0,0 +1,239 @@
+/*
+ * A raw context with white space, a control character or a byte that is
+ * not ASCII gets no SID from the AVC and is not written to selinuxfs,
+ * where the kernel would take the white space for the end of the context
+ * and what follows it for the next field of the query.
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
+#include <sys/stat.h>
+#include <unistd.h>
+
+#define SCON "user_u:user_r:user_t:s0"
+#define TCON "system_u:object_r:etc_t:s0"
+#define NEWCON "system_u:object_r:usr_t:s0-s0:c0.c1023"
+#define TCLASS 7
+
+static char root[] = "/tmp/selinux-context-bytes-XXXXXX";
+static unsigned int cases;
+
+/* TCON, and what makes the rest of each read as the class of the query. */
+static const char *const bad[] = {
+	TCON " 6",
+	TCON "\t6",
+	TCON "\v6",
+	TCON "\xa0"
+	     "6",
+	TCON "\n",
+	" " TCON,
+	TCON "\x1b[31m",
+	TCON "\x7f",
+	"syst\xc3\xa9m_u:object_r:etc_t:s0",
+	NULL,
+};
+
+static void node_path(char *path, size_t len, const char *node)
+{
+	assert(snprintf(path, len, "%s/%s", root, node) < (int)len);
+}
+
+static void put(const char *node, const char *data, size_t len)
+{
+	char path[128];
+	int fd;
+
+	node_path(path, sizeof(path), node);
+	fd = open(path, O_CREAT | O_WRONLY | O_TRUNC | O_CLOEXEC, 0600);
+	assert(fd >= 0);
+	assert(write(fd, data, len) == (ssize_t)len);
+	assert(close(fd) == 0);
+}
+
+/* What was written to the node since it was emptied. */
+static const char *written(const char *node)
+{
+	static char buf[512];
+	char path[128];
+	ssize_t len;
+	int fd;
+
+	node_path(path, sizeof(path), node);
+	fd = open(path, O_RDONLY | O_CLOEXEC);
+	assert(fd >= 0);
+	len = read(fd, buf, sizeof(buf) - 1);
+	assert(len >= 0);
+	assert(close(fd) == 0);
+	buf[len] = '\0';
+	return buf;
+}
+
+/* The selinuxfs nodes that avc_open() reads. */
+static void status_page(void)
+{
+	static char page[65536];
+	long pagesize = sysconf(_SC_PAGESIZE);
+	uint32_t status[5] = { 1, 2, 1, 1, 0 };
+
+	assert(pagesize > 0 && (size_t)pagesize <= sizeof(page));
+	memcpy(page, status, sizeof(status));
+	put("status", page, (size_t)pagesize);
+	put("enforce", "1", 1);
+}
+
+/*
+ * Call one of the functions with contexts a, b and c and return what it
+ * wrote to its node. The result of the call is left in *rc and errno.
+ */
+static const char *query(const char *node, const char *a, const char *b,
+			 const char *c, int *rc)
+{
+	struct av_decision avd;
+	char **list = NULL;
+	char *con = NULL;
+	int saved_errno;
+
+	put(node, "", 0);
+	errno = 0;
+	if (!strcmp(node, "access"))
+		*rc = security_compute_av_flags_raw(a, b, TCLASS, 0, &avd);
+	else if (!strcmp(node, "create"))
+		*rc = security_compute_create_name_raw(a, b, TCLASS, "name",
+						       &con);
+	else if (!strcmp(node, "member"))
+		*rc = security_compute_member_raw(a, b, TCLASS, &con);
+	else if (!strcmp(node, "relabel"))
+		*rc = security_compute_relabel_raw(a, b, TCLASS, &con);
+	else if (!strcmp(node, "user"))
+		*rc = security_compute_user_raw(a, b, &list);
+	else
+		*rc = security_validatetrans_raw(a, b, TCLASS, c);
+	saved_errno = errno;
+	/* a node that is a file gives no answer to a query */
+	free(con);
+	assert(list == NULL);
+	cases++;
+	errno = saved_errno;
+	return written(node);
+}
+
+static void check_queries(void)
+{
+	static const struct {
+		const char *node;
+		int contexts;
+		const char *expected;
+	} nodes[] = {
+		{ "access", 2, SCON " " TCON " 7 0" },
+		{ "create", 2, SCON " " TCON " 7 name" },
+		{ "member", 2, SCON " " TCON " 7" },
+		{ "relabel", 2, SCON " " TCON " 7" },
+		{ "user", 2, SCON " " TCON },
+		{ "validatetrans", 3, SCON " " TCON " 7 " NEWCON },
+	};
+	const char *con[3];
+	int rc;
+
+	for (size_t n = 0; n < sizeof(nodes) / sizeof(nodes[0]); n++) {
+		const char *node = nodes[n].node;
+
+		/* contexts without such bytes are written as they are */
+		assert(!strcmp(query(node, SCON, TCON, NEWCON, &rc),
+			       nodes[n].expected));
+
+		for (int pos = 0; pos < nodes[n].contexts; pos++) {
+			for (size_t i = 0; bad[i]; i++) {
+				con[0] = SCON;
+				con[1] = TCON;
+				con[2] = NEWCON;
+				con[pos] = bad[i];
+				assert(!strcmp(query(node, con[0], con[1],
+						     con[2], &rc),
+					       ""));
+				assert(rc == -1 && errno == EINVAL);
+			}
+		}
+	}
+}
+
+static void check_sids(void)
+{
+	security_id_t sid, again;
+
+	assert(avc_open(NULL, 0) == 0);
+
+	assert(avc_context_to_sid_raw(TCON, &sid) == 0);
+	assert(!strcmp(sid->ctx, TCON));
+	assert(avc_context_to_sid(TCON, &again) == 0 && again == sid);
+	cases += 2;
+
+	for (size_t i = 0; bad[i]; i++) {
+		sid = again;
+		errno = 0;
+		assert(avc_context_to_sid_raw(bad[i], &sid) == -1);
+		assert(errno == EINVAL && sid == NULL);
+
+		sid = again;
+		errno = 0;
+		assert(avc_context_to_sid(bad[i], &sid) == -1);
+		assert(errno == EINVAL && sid == NULL);
+		cases += 2;
+	}
+
+	/* no context at all, which the lookup must not read */
+	for (int raw = 0; raw < 2; raw++) {
+		const char *volatile none = NULL;
+
+		sid = again;
+		errno = 0;
+		if (raw)
+			assert(avc_context_to_sid_raw(none, &sid) == -1);
+		else
+			assert(avc_context_to_sid(none, &sid) == -1);
+		assert(errno == EINVAL && sid == NULL);
+		cases++;
+	}
+
+	avc_destroy();
+}
+
+static int no_log(int type __attribute__((unused)),
+		  const char *fmt __attribute__((unused)), ...)
+{
+	return 0;
+}
+
+int main(void)
+{
+	union selinux_callback cb = { .func_log = no_log };
+	static const char *const nodes[] = { "access", "create",
+					     "member", "relabel",
+					     "user",   "validatetrans",
+					     "status", "enforce" };
+	char path[128];
+
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+	assert(mkdtemp(root));
+	status_page();
+	fini_selinuxmnt();
+	set_selinuxmnt(root);
+
+	check_queries();
+	check_sids();
+
+	for (size_t n = 0; n < sizeof(nodes) / sizeof(nodes[0]); n++) {
+		node_path(path, sizeof(path), nodes[n]);
+		assert(unlink(path) == 0);
+	}
+	assert(rmdir(root) == 0);
+
+	printf("context-bytes: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

