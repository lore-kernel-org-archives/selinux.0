Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758181;
	b=Ct0Myp/Rl71rwXC9YPxrP20MPvbQmvuzwUtEEgS52Ukl9MUmqCiNCPvFLEmmM7isWvi6
	 KGqornRyvqGRwNfnQ+w4YdSASXaE9pqV/FAGmxS36xKu3KKWLyIFTIAMqBjNjsqS2KrMm
	 eKUIJFa4yGDPO7A+WUOJPgmB+2292NL7v8tGAuDk+I99AjWmgIaL7BkvQ6syQ9sysZkz3
	 J85K6q0c+pqAYi4Idw8qMgm/zsGNomDDUt18rCoGqagQJJg9+3f+qENomWhPB8h+sKXbS
	 gKGbNq0JnIp21CDc/pcDm4rc7TtJ1kGMrWlxqkCs0BNunsqW0rmUTkSFHsaAa+yKrKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d76f1KjBjjtSNDYV+QaL7jbpXaOY+Gi01X5KTT2ZwWo=;
	b=gN4m0UsKDSTbHbq0paL8uk37Z8LNhDanweahQnAELz2kuPfkjWc+StCVVchJBBQf52Hb
	 g4QNjqkrhSfA+0Jk42APz5rXfsoN4TJjne2ze1i7URY0zp5EKyb3FH2WU7Z2rHGuO4cL+
	 U8DQJAiD3PjRZBjcQT4t0I5piiYlSPpEkZL8/ipkD73Vi7kr0ufl+BaEuzPmeW5YIokpo
	 RiZAbMKNX/1sFJVhuKQ5w+jLdHfOPphONbsCQAINMgeWpT7qRguTgt7Odrr0kk5Dx3TOE
	 Ig5DrZ65io5tFfWqTTOd9hAvn7WQOIF4tIRXOjGr9RYY3tzQHxuPJXHb5+/p1V58E/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PevsIsZw;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90F4606A335
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90F4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PevsIsZw
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5364d86f7f0so1350161cf.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758180; x=1797362980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d76f1KjBjjtSNDYV+QaL7jbpXaOY+Gi01X5KTT2ZwWo=;
        b=PevsIsZwzw5g7/GCoP5dqhDMs9Mb/eaMBFMRi2LJ3+0NnQtkXbEoPCyB8i1EijPjjL
         TlD8e4ogPNNUxpQx22FQZvCZ0LouUhRwVxG+8FiSLcM/Ox1IhcASTlul2B6eCc76LcQ3
         pL2lVrDjezU2WgliudBeNaUldUZFYAC+foY3Sd/H1+Bd8aa06Ws6U2OC28KS/hgvqSJx
         LiYNHT3aMFh3p+f1T9iT+HALfbVdCaAzewIqghTRMoJjr7sWF4fembFNV1mbCmuf/eCb
         MNrVR6k+kpnnf3NXbsLHX+0FdV7XLaLAUGdIgjObPBuYywmnsKsonj+OnpSIgZST6zOB
         iqlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758180; x=1797362980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d76f1KjBjjtSNDYV+QaL7jbpXaOY+Gi01X5KTT2ZwWo=;
        b=gx5E4UjDwOJEXF58MpGi3AtYDXYniUtdwJe6CjGVJRJRtEXN10Kg3VvwNgay4C8Idt
         quq8ZREY098u0NHWH7F4tEYnhu24/9h9LxHrdLgxtgai0qrXuipK8ezbWU3eoOJm0uyV
         GIweC/HIyeF8d9W7heY6Q2a/QB8SjnuT+tH5w30esp14fuMKteDjHxs4zrQkR0Z2Uxrk
         K+ocaIM263KX56ZhKXLoxiV3Gkj36z48g1Xvz27Rxf9dCELY9cjMjgCEG6s+REQ4q5aG
         7T7BI7bgASB3rk5aGFMvikF8MIBev+u9xml9tQsn0sXXmHD0zW4j7B5q1OBNmue8AGLV
         ES8A==
X-Gm-Message-State: APuU4Z9mwatkQeT+B3JxOa2ejL/JCi+VD4LgGXfGvQZvUIjIn/2xFg65
	QjRw5wY5dSL4ImkLc/1R1V5ZPrToYsYCXi9JG1QZdcskAu/qsPdyy8CLkxQDOcl1
X-Gm-Gg: AZFdTZcSguizYvYS68jcJkMPiSCLebklDJXs6M/i6o73bLH2TUAafE9bCNQKq0UuIFK
	/faswLPoRT7xn1agOkP7AHyGpAxLueMExtZyxVgrRjGfrvJ1sUCzcVdj70qPLopF6CZZsS++R2w
	chAJWDRhr0Hp0JAbuOWJZaY9GMVGqyl6bWlMH6eEKNSOOzuKu578Ii5G6wzJmfUHYQQYlSOPNcJ
	wnQH61W3uqhMjadz86MY3UoguU0jAiC/xoFOn9Kq2Z17rxE8W+3E4tMJ04UeYoKNTqmJ+jjqqYg
	rSyKXn//M0UWAgLKnTO0JHpoQs277gDvLwb2IFZdhe1YhY2BH5QuXWNgRASzxF3F7rNPR4BE/Kl
	hgl/G8aePVKf9a24oMLtnKiozX9NC/qRoG0dbERgmEN2cxd3rkYDqMFc869DG5TKbAqm5094KSx
	j9flEhNJQxjroLFaAUj3l+9eaIxR2PY/OmssaAJt9wW6APSpe/dGYO75pDRmBO3IPxG7FeYRM/n
	KW0csgvhAfgtktqAjgV42M9fUcG9PVZUq6xjSipwl5O0VsZXgPRgIktJCh938l4lyo15RvpKL7S
	fyEc16CCOyZ9hCdDN1/sPLLWpqoAwTsf/xG3cYghMSagO96YWK3OcY4NGS0JRJMkQUejGQjwr4/
	ThmyXcHoRfpNCHl60BFW8K/eFDgYTYDwJlyrCVG7BFFKCHSutyaE5Xm0UE/Sm7cTKssm/KVOqAF
	vE/vT8nammvYB5Ee19gSSSsaFxDO3PYGdfokm316xBvTHPGw==
X-Received: by 2002:a05:622a:1f09:b0:55d:6ac2:ceef with SMTP id d75a77b69052e-55e7d8fc83fmr1822141cf.2.1796758179641;
        Tue, 08 Dec 2026 11:29:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4b6f74sm3551681cf.28.2026.12.08.11.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:29:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] policycoreutils/setfiles: take names read with -0 -f literally
Date: Tue,  8 Dec 2026 14:29:23 -0500
Message-ID: <20261208192924.31206-1-stephen.smalley.work@gmail.com>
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

Process NUL-delimited file lists as literal paths. Keep pattern
expansion for newline-delimited lists and command-line operands.

Reference: ANT-2026-WR4RPHB5
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/setfiles/restore.c    | 33 +++++++++++++++++----------
 policycoreutils/setfiles/restore.h    |  2 ++
 policycoreutils/setfiles/restorecon.8 |  4 ++++
 policycoreutils/setfiles/setfiles.8   |  4 ++++
 policycoreutils/setfiles/setfiles.c   | 17 +++++++++++---
 5 files changed, 45 insertions(+), 15 deletions(-)

diff --git a/policycoreutils/setfiles/restore.c b/policycoreutils/setfiles/restore.c
index edce44b5..b014883e 100644
--- a/policycoreutils/setfiles/restore.c
+++ b/policycoreutils/setfiles/restore.c
@@ -73,6 +73,25 @@ void restore_finish(void)
 	}
 }
 
+/* Relabel the single pathname path, taken literally (no expansion). */
+int process_path(const char *path, struct restore_opts *opts, size_t nthreads,
+		 long unsigned *skipped_errors, long unsigned *relabeled_files)
+{
+	int rc;
+
+	rc = selinux_restorecon_parallel(path, opts->restorecon_flags,
+					 nthreads);
+	if (rc < 0)
+		return rc;
+
+	if (opts->restorecon_flags & SELINUX_RESTORECON_COUNT_ERRORS)
+		*skipped_errors += selinux_restorecon_get_skipped_errors();
+	if (opts->restorecon_flags & SELINUX_RESTORECON_COUNT_RELABELED)
+		*relabeled_files += selinux_restorecon_get_relabeled_files();
+
+	return 0;
+}
+
 int process_glob(char *name, struct restore_opts *opts, size_t nthreads,
 		 long unsigned *skipped_errors, long unsigned *relabeled_files)
 {
@@ -95,20 +114,10 @@ int process_glob(char *name, struct restore_opts *opts, size_t nthreads,
 		if (len > 3 &&
 		    strcmp(&globbuf.gl_pathv[i][len - 3], "/..") == 0)
 			continue;
-		rc = selinux_restorecon_parallel(
-			globbuf.gl_pathv[i], opts->restorecon_flags, nthreads);
+		rc = process_path(globbuf.gl_pathv[i], opts, nthreads,
+				  skipped_errors, relabeled_files);
 		if (rc < 0)
 			errors = rc;
-		else {
-			if (opts->restorecon_flags &
-			    SELINUX_RESTORECON_COUNT_ERRORS)
-				*skipped_errors +=
-					selinux_restorecon_get_skipped_errors();
-			if (opts->restorecon_flags &
-			    SELINUX_RESTORECON_COUNT_RELABELED)
-				*relabeled_files +=
-					selinux_restorecon_get_relabeled_files();
-		}
 	}
 
 	globfree(&globbuf);
diff --git a/policycoreutils/setfiles/restore.h b/policycoreutils/setfiles/restore.h
index bf3979f1..36bb1142 100644
--- a/policycoreutils/setfiles/restore.h
+++ b/policycoreutils/setfiles/restore.h
@@ -53,6 +53,8 @@ struct restore_opts {
 void restore_init(struct restore_opts *opts);
 void restore_finish(void);
 void add_exclude(const char *directory);
+int process_path(const char *path, struct restore_opts *opts, size_t nthreads,
+		 long unsigned *skipped_errors, long unsigned *relabeled_files);
 int process_glob(char *name, struct restore_opts *opts, size_t nthreads,
 		 long unsigned *skipped_errors, long unsigned *relabeled_files);
 extern char **exclude_list;
diff --git a/policycoreutils/setfiles/restorecon.8 b/policycoreutils/setfiles/restorecon.8
index 3a8b8ee0..ca72d0a5 100644
--- a/policycoreutils/setfiles/restorecon.8
+++ b/policycoreutils/setfiles/restorecon.8
@@ -178,6 +178,10 @@ quote marks or backslashes.  The
 option of GNU
 .B find
 produces input suitable for this mode.
+Input items are also taken literally in this mode: unlike items separated
+by newlines, they are not expanded as
+.BR glob (3)
+patterns (wildcards, braces and tilde).
 .TP
 .B \-x
 prevent
diff --git a/policycoreutils/setfiles/setfiles.8 b/policycoreutils/setfiles/setfiles.8
index 88f4ecef..26f87601 100644
--- a/policycoreutils/setfiles/setfiles.8
+++ b/policycoreutils/setfiles/setfiles.8
@@ -186,6 +186,10 @@ quote marks or backslashes.  The
 option of GNU
 .B find
 produces input suitable for this mode.
+Input items are also taken literally in this mode: unlike items separated
+by newlines, they are not expanded as
+.BR glob (3)
+patterns (wildcards, braces and tilde).
 .TP
 .BI \-T \ nthreads
 use up to
diff --git a/policycoreutils/setfiles/setfiles.c b/policycoreutils/setfiles/setfiles.c
index 7f1c0a31..194dabb8 100644
--- a/policycoreutils/setfiles/setfiles.c
+++ b/policycoreutils/setfiles/setfiles.c
@@ -505,9 +505,20 @@ int main(int argc, char **argv)
 				r_opts.restorecon_flags |=
 					SELINUX_RESTORECON_MASS_RELABEL;
 			}
-			errors |= process_glob(buf, &r_opts, nthreads,
-					       &skipped_errors,
-					       &relabeled_files) < 0;
+			/*
+			 * Names separated by null characters, such as the
+			 * output of find -print0, are literal pathnames and
+			 * may be chosen by whoever owns the files: never
+			 * expand them as glob(3) patterns.
+			 */
+			if (null_terminated)
+				errors |= process_path(buf, &r_opts, nthreads,
+						       &skipped_errors,
+						       &relabeled_files) < 0;
+			else
+				errors |= process_glob(buf, &r_opts, nthreads,
+						       &skipped_errors,
+						       &relabeled_files) < 0;
 		}
 		if (strcmp(input_filename, "-") != 0)
 			fclose(f);
-- 
2.56.1

