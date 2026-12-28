Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492047;
	b=i0llWa29pqk0Mgv81jvK8RA0UxTb71A059qw4qlq+hFvHAnGsAYZjyPo1Jh8uFRDYsbB
	 1QnQx/Okb8tTZ3q6Vq2NfZt/DPpcdLzhlWa5jPWlXxGCsmZzNoCu10EQxhXFT078Yhyf7
	 aOqQyGWvba6Ie2slcmk/Kz1enj6bIRVq6IRMsVBPnlO5bLLSksO/UiF4BTqROtHCNNhW5
	 Eiisz76tz1xjaPXncOACjGUnMVLGoCSR7IBWVaryMLriQJ//dk/mVzJ5NuY5j7RyZehMA
	 jd+HH+LcgRnhhmD7vAz0AiCjyExwoCGIwI4pXqvI+bucnyD8eYDlvjJYxAUM7etn7Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8UQtBx7//snaFIgtLb+5/KWdZkDjy+u3JUhDyvAlU3A=;
	b=5VfRRnJ21LYcH3J168tUFnhQMS4g7L/2GXswF/KwGfMP+rFdE5ScnpZ2STT0LVaQ8MkR
	 HvPRe7fJ28FoSRpXibbLKehOQHqS/LDyCYz6nnc5Xh9tf5sS1sirvuXCJpU1kOqQACb+b
	 dsgX9h01htcLl8fhR1FhSpJTIMTgVEEPZ/SFuboZEDqHe7Kcnx4U1gJw0eaEhtl/wZQJA
	 955FNHEMsRkdlNolDYu5H8bfQvANEWB5P82I0w90yDDIDrlisQOimfvbHNtgnoV0kjd7q
	 4uWuaYJsofOPGutL8wTMVHnR/2M8HpNwvqXZ2Z9a9fZCY0RCoHEx8CGG/qeFisnKiDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRSJfUo9;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6515A606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6515A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRSJfUo9
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93a40a9a01aso761919385a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492045; x=1799096845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8UQtBx7//snaFIgtLb+5/KWdZkDjy+u3JUhDyvAlU3A=;
        b=nRSJfUo9MyA1rmzKH3bN3yjE5dclTv5jCuu9g5kSW3Yuxk2iaKk7Xn56dONysEX//Z
         0ScCvsIVJsly0GBK9zzoUJMkw8LRrYqDHYc5bYKQ3DC4pepiNJQjr0yCh4298VyUTHuV
         dudmk9QOBWMHs5K71jy2RIQLmxpupXBuVIo15cpryrH0vhd6VbMoVi7+iJZ2XL+gBUmt
         C4lGO5k/WVFjOaQLNHtlKTVUgGOH1jW1Ygz8bAVHww7+BIDS4fsh01BLHltd+MtuSLRd
         1XULw9ye03Qf7iRAR3NkhzKIzC7I2lnsQMlt5qewwlkF4l6VIou79bEmueMwv2CM1xtd
         vygg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492045; x=1799096845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8UQtBx7//snaFIgtLb+5/KWdZkDjy+u3JUhDyvAlU3A=;
        b=y9tCHELX2iw1A2aMoK1ZjOf2GFF3tJcWxvuZqu0vA7wnuNNY0od3qdHVhn+Eow6mI5
         vSEi3k3a45LTY33o1WXMTfAu92yXdAI+AlhO2muOqHe3LsgBs+stYaiWsuYF0cBAf/6H
         7KFqaYM+Bl3goWgFguX/AMA3vvRZNrlp9Dzt+AIUHPvN3yJk8KDufy7eyUzU52+jvH1c
         thyFWzIDE6liJTaM9dTWf87uvec6DB7rX+sEzELeegKW1BCp1hkjctVatASPcpqJGvyd
         rBE0fBD8RfFCJuih8R8YoCdDnAaiGOKOqn2DTZsYtHl5onUaL8uEMunxWiUPiq/hq9ym
         Ol0w==
X-Gm-Message-State: AB4q+uFkoO0R9/N9jIGX3/J0kk0d7IodtW+1DAbNRqXq/CsskPRFO7Ik
	Hgbh+LAaLJ7DJY6CJ1jb8Bd9JdJ+IRlfG+E7zPf3mK6SLsg1gM/KtIx6mzbKLxe/
X-Gm-Gg: AZFdTZcGHdFyySvTmqrA49ehNCzcLlcdR/JNaJukTg/4sY5Bq8LsoZhTqO5BADpxYCW
	r955jniu2GN0OdsaHv+cPbhW906l5XHShZ1w3OK7qndG4/kEKL2tFuxF3aUxPjY5woTiCukWvCl
	GuoJIaJhRHSJv/Vtyd6DFLeiGXcmisJqO4McOa+32Q8i/9sG5WJG3iYgwwZ93yhgET8ArXm3+7V
	oAVPjwp6Pn604OiXyi/NNHzJWLJKxUSuMAwJKD4Et58KW0qPSp2TetsziW3UZ/L/T5cA8km/xGy
	aMx4q7P2+2hSoXIcXuzCWOt6ymGF4moZx6kj2zzZBJRzUKVXOBZidRqFQIoFTILIyF+bjZx7BuK
	VaatxIL0SJ6UFB16L4CcPErGd8+NacdgDRySOkMxjWpuGRndJYwHz8eFwGqIns/s2qbI+jgwoy6
	eH1ay2r+5bke3wSgOixT3eIUXsn75HcLxdA9tt6pV68EtU/mypH/g+7RxDEqBQp4akx+cCccWdV
	cUTo2kuCAGJVODpjqFaLWGEmN+yWRvDrgMyrv4fIiMkVgu3k0iYHe6fltFlQeUsxWjtm0AiI/rQ
	8n09UlYQlC1LxuStMyvOUuww7d0s7wSffO/8O5lTX5tTjqzLT4WSQmDqg9jhmoR+C3R5cQcB5Xo
	hsY2zB4hEFKBDLG1hgNKO9THnJeInEa2o/X/vKuMiIxyIr9u68ExAPOBd55/XC2A1D4SS6aYhC5
	b3PuZ5wEC5cxltltcdY4EBaPo2Fr+ezy7qth5Blo/tlon4ktdUUHcx7WoOAKmSivT1F6Nf
X-Received: by 2002:a05:620a:4405:b0:94e:9214:1bee with SMTP id af79cd13be357-9562be12224mr3428016985a.23.1798492044419;
        Mon, 28 Dec 2026 13:07:24 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:24 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 024/423] libselinux: only ignore optional file_contexts files that do not exist
Date: Mon, 28 Dec 2026 15:59:35 -0500
Message-ID: <20261228210648.3758819-24-stephen.smalley.work@gmail.com>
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

Since e073fdc3ff26 selabel_open() goes on without a .homedirs, .local,
.subs or .subs_dist file that cannot be opened, read or mapped, whatever
the error is, unless memory ran out. With such an error for
file_contexts.local, setfiles and restorecon print a warning, reset every
label that only the entries of "semanage fcontext" provide to what the
policy says, and exit with 0; without file_contexts.subs_dist, everything
below an equivalent path is relabeled as if there was no equivalence.
That holds for an error that has nothing to do with the file and may be
gone a moment later, such as ENFILE, EMFILE or EIO, and for a file that
the caller is not permitted to read. Up to 3.12.1 selabel_open() failed
when one of these files could not be opened, and nothing was relabeled.

Go back to that rule: leave out an optional file only if it does not
exist, and fail for every other error, as for the file_contexts file
itself, when the file is looked up, opened, read, read again for the
digest, or mapped.

A file that the caller is not permitted to read is no exception. Root
is not refused by the mode of a file, the reference policy gives all of
these files one type, so that a domain that may not read one of them may
not read file_contexts either, and libsemanage installs the files that
it writes with one mode. That leaves a file that was made unreadable for
other users by other means. Their selabel_open() fails then, as it did
up to 3.12.1, which tells that there is something to correct. Going on
would label without the local entries or the equivalences that the
administrator has set up.

As before, a file or its .bin that the caller may not read is passed
over if the other one can be read. Errors that 3.12.1 did not notice
are errors as well: a file that cannot be looked up for another reason
than its absence, a read error in the middle of a file, and a file that
has become shorter when it is read again for the digest. The last two
are reported as EIO.

Without SELABEL_OPT_PATH, each of these files is first looked up in the
configuration roots, /etc/selinux and /usr/lib/selinux, with
selinux_policy_resolve(). That function only tells a file that may not
be read from one that is not there: any other error of a lookup counted
as "not there". With such an error for a file_contexts.subs_dist that
only /usr/lib/selinux has, the result was the missing file in
/etc/selinux, and selabel_open() went on without the equivalences and
without a message; an error in /etc/selinux had the file of
/usr/lib/selinux used in place of one that may exist there. Return
every error of the lookup that is neither the absence of the file nor a
refusal, for the root that it occurred in, and have selabel_open() fail
with it, for file_contexts itself and for the optional files. A file
that the caller is refused in one root, with EACCES or with EPERM, is
still taken from the next one. If no root has one that can be read, the
lookup reports the first refusal, with its path and its error, and
opening that file fails.

Whether a file is refused is what open(2) says, not the access check
alone. A seccomp filter that fails faccessat2(2) with EPERM, as container
runtimes have had for system calls that they do not know, refuses the
check of every path, also of a file that does not exist. Going by the
check, the lookup would report the missing file of /etc/selinux as
refused, and selabel_open() would again go on without a
file_contexts.subs_dist that only /usr/lib/selinux has. So when the check
is refused, open the file: it can then be read, is refused, or is not
there.

The choice between a file and its .bin goes by the same check and left a
file out when it failed with EACCES. With a filter that returns EACCES,
or any other refusal of the check for a file that can be read, the lookup
found the file and selabel_open() then failed with EACCES for it, or
loaded an older .bin next to it, with the entries that the file had before
it was changed. Use the same test there: a file whose check is refused
is only left out if it cannot be opened.

test_optional_files expects the failure where it expected the file to be
ignored, for a file that cannot be opened (EACCES, ENFILE), looked up
(EACCES, EIO) or mapped (EACCES, ENODEV), and has a case for a file that
does not exist. test_readable_fallback expects the failure again for an
optional file that the caller may not read in any root, and
test_label_read_error expects it for a read error in an optional file.
The new test_default_lookup_error opens the default files in two roots
of its own, with each file in the second root only or in both, and has
the lookup of the file or of its .bin fail in either root. Where the
access check is refused, with EACCES or with EPERM, for one file or for
every one, by the test or by a seccomp filter for faccessat2(2), it
expects the first file in the roots that can be opened to be used, and
from the lookup the path and the error of a file that cannot be opened if
no root has one that can. For a file next to a .bin with another label,
it expects the newer one of the two, whichever check is refused.
selabel_file(5) describes the rule.

Fixes: e073fdc3ff26 ("libselinux: ignore optional file_contexts files that cannot be read")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man5/selabel_file.5           |   7 +-
 libselinux/src/label_file.c                  | 147 +++---
 libselinux/src/selinux_config.c              |  46 +-
 libselinux/src/selinux_internal.h            |  22 +-
 libselinux/tests/.gitignore                  |   1 +
 libselinux/tests/Makefile                    |   8 +-
 libselinux/tests/test_default_lookup_error.c | 473 +++++++++++++++++++
 libselinux/tests/test_label_read_error.c     |  21 +-
 libselinux/tests/test_optional_files.c       |  94 ++--
 libselinux/tests/test_readable_fallback.c    |  20 +-
 10 files changed, 681 insertions(+), 158 deletions(-)
 create mode 100644 libselinux/tests/test_default_lookup_error.c

diff --git a/libselinux/man/man5/selabel_file.5 b/libselinux/man/man5/selabel_file.5
index 636a939b1b9b..ff5b8bf12d6e 100644
--- a/libselinux/man/man5/selabel_file.5
+++ b/libselinux/man/man5/selabel_file.5
@@ -107,8 +107,11 @@ The default file context series of files are:
 Where \fI{SELINUXTYPE}\fR is the entry from the selinux configuration file \fIconfig\fR (see \fBselinux_config\fR(5)).
 .sp
 Only the \fIfile_contexts\fR file is mandatory, the remainder are optional.
-An optional file that exists but cannot be opened or read is reported through the \fBSELINUX_CB_LOG\fR callback (see \fBselinux_set_callback\fR(3)) and ignored.
-An optional file that can be read but has a malformed or invalid entry still makes \fBselabel_open\fR(3) fail, as does any error with a file given with \fBSELABEL_OPT_PATH\fR.
+An optional file is left out only if it does not exist.
+Any failure to open or read an optional file that exists makes \fBselabel_open\fR(3) fail, as for the \fIfile_contexts\fR file, so that no files are relabeled without the entries of that file.
+This includes a file that the caller is not permitted to read.
+The default files are looked up in \fI/etc/selinux\fR and then in \fI/usr/lib/selinux\fR: a file is taken from the second directory only if the first has no such file or has one that the caller is not permitted to read, and any other error of a lookup makes \fBselabel_open\fR(3) fail.
+An optional file that can be read but has a malformed or invalid entry makes \fBselabel_open\fR(3) fail as well, as does any error with a file given with \fBSELABEL_OPT_PATH\fR.
 .sp
 The entries within the file contexts series of files are shown in the \fBFILE FORMAT\fR section.
 .
diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index 1378442e0538..3d9723e14267 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -214,33 +214,18 @@ static int nodups_spec_node(const struct selabel_handle *rec,
 
 /* Results of processing a file_contexts file, see process_file() */
 enum file_result {
-	/* The file could not be opened or read. */
-	FILE_UNREADABLE = -2,
-	/* The file is malformed or invalid, or memory ran out. */
+	/*
+	 * The file is malformed or invalid, or it cannot be opened, read or
+	 * mapped. That is an error for an optional file as well, also if the
+	 * caller is not permitted to read it: only an optional file that does
+	 * not exist is left out, and a caller that relabels files must not go
+	 * on without the entries of a file that does.
+	 */
 	FILE_ERROR = -1,
 	FILE_OK = 0,
 	FILE_MISSING = 1,
 };
 
-/*
- * The result for a file that cannot be opened or read, from errno. It does not
- * depend on ferror(3): glibc 2.43 and later set the error indicator as well if
- * getline(3) runs out of memory.
- */
-static int read_failure(void)
-{
-	return errno == ENOMEM ? FILE_ERROR : FILE_UNREADABLE;
-}
-
-/*
- * The result if digest_add_specfile() fails, from errno. Unless memory ran out
- * or the digest input is too large, the file could not be read again in full.
- */
-static int digest_failure(void)
-{
-	return errno == EOVERFLOW ? FILE_ERROR : read_failure();
-}
-
 FUZZ_EXTERN int process_text_file(FILE *fp, const char *prefix,
 				  struct selabel_handle *rec, const char *path,
 				  uint8_t inputno)
@@ -973,10 +958,8 @@ FUZZ_EXTERN int load_mmap(FILE *fp, const size_t len,
 		goto err;
 
 	addr = mmap(NULL, len, PROT_READ, MAP_PRIVATE, fileno(fp), 0);
-	if (addr == MAP_FAILED) {
-		status = read_failure();
+	if (addr == MAP_FAILED)
 		goto err;
-	}
 
 	rc = madvise(addr, len, MADV_WILLNEED);
 	if (rc == -1)
@@ -1273,18 +1256,18 @@ static FILE *open_file(const char *path, const char *suffix, char *save_path,
 
 		rc = stat(path, &fdetails[i].sb);
 		if (rc) {
-			/*
-			 * Remember why a file that may exist cannot be used,
-			 * above all that memory ran out.
-			 */
-			if (error == ENOENT || errno == ENOMEM)
+			/* Remember why a file that may exist cannot be used. */
+			if (error == ENOENT)
 				error = errno;
 			continue;
 		}
 
-		/* Choose by mtime only among siblings this caller can read. */
-		if (faccessat(AT_FDCWD, path, R_OK, AT_EACCESS) < 0 &&
-		    errno == EACCES) {
+		/*
+		 * Choose by mtime only among siblings this caller can read.
+		 * A refused access check alone does not tell that it cannot,
+		 * no more than in the lookup of the file.
+		 */
+		if (selinux_policy_readable(path) < 0 && errno == EACCES) {
 			if (error == ENOENT)
 				error = EACCES;
 			continue;
@@ -1432,10 +1415,7 @@ static int process_file(const char *path, const char *suffix,
 		fp = open_file(path, suffix, found_path, sizeof(found_path),
 			       &sb, i > 0);
 		if (fp == NULL) {
-			if (errno == ENOENT)
-				rc = FILE_MISSING;
-			else
-				rc = read_failure();
+			rc = errno == ENOENT ? FILE_MISSING : FILE_ERROR;
 			goto failed;
 		}
 
@@ -1447,7 +1427,7 @@ static int process_file(const char *path, const char *suffix,
 
 		rc = fcontext_is_binary(fp);
 		if (rc < 0) {
-			rc = read_failure();
+			rc = FILE_ERROR;
 			goto failed;
 		}
 
@@ -1471,8 +1451,7 @@ static int process_file(const char *path, const char *suffix,
 		rec->data = data;
 
 		if (rc) {
-			if (ferror(fp))
-				rc = read_failure();
+			rc = FILE_ERROR;
 			goto failed;
 		}
 
@@ -1485,7 +1464,7 @@ static int process_file(const char *path, const char *suffix,
 							       FILE_OK;
 		}
 
-		rc = digest_failure();
+		rc = FILE_ERROR;
 failed:
 		if (result == FILE_OK || rc == FILE_ERROR) {
 			result = rc;
@@ -1582,6 +1561,30 @@ static char *selabel_apply_subs(const struct selabel_sub *subs, uint32_t num,
 }
 
 #if !defined(BUILD_HOST) && !defined(ANDROID)
+/*
+ * Find a default input file in the configuration roots, see
+ * selinux_policy_resolve(). Returns 0 with the path to open in @out, also
+ * for a file that no root has or that the caller is refused in every root
+ * that has it (EACCES, EPERM): the open tells that again, and fails for the
+ * latter. Returns -1 with errno set for any other error of the lookup, which
+ * does not say that the file is missing: an input that cannot be looked up
+ * must not be left out silently, be it optional or not.
+ */
+static int resolve_input(const char *path, const char *sibling, char *out,
+			 size_t outlen)
+{
+	int saved_errno;
+
+	if (selinux_policy_resolve(path, sibling, out, outlen) == 0 ||
+	    errno == ENOENT || errno == EACCES || errno == EPERM)
+		return 0;
+
+	saved_errno = errno;
+	selinux_log(SELINUX_ERROR, "%s:  cannot be looked up:  %m\n", out);
+	errno = saved_errno;
+	return -1;
+}
+
 static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 			     struct selabel_sub **out_subs, uint32_t *out_num,
 			     uint32_t *out_alloc)
@@ -1600,17 +1603,8 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 
 	cfg = fopen(path, "re");
 	if (!cfg) {
-		/*
-		 * The file is optional: it is not fatal if it does not exist
-		 * or cannot be opened.
-		 */
-		if (errno == ENOMEM)
-			return -1;
-		if (errno != ENOENT)
-			selinux_log(SELINUX_WARNING,
-				    "%s:  cannot be read, ignoring it:  %m\n",
-				    path);
-		return 0;
+		/* If the file does not exist, it is not fatal */
+		return (errno == ENOENT) ? 0 : -1;
 	}
 
 	while (fgets_unlocked(buf, sizeof(buf), cfg)) {
@@ -1707,17 +1701,14 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 
 	/* Do not use a part of the substitutions. */
 	if (ferror(cfg))
-		goto unreadable;
+		goto err;
 
 	if (fstat(fileno(cfg), &sb) < 0)
-		goto unreadable;
+		goto err;
 
 	/* This reads the file again if a digest is wanted. */
-	if (digest_add_specfile(digest, cfg, NULL, sb.st_size, path) < 0) {
-		if (digest_failure() == FILE_ERROR)
-			goto err;
-		goto unreadable;
-	}
+	if (digest_add_specfile(digest, cfg, NULL, sb.st_size, path) < 0)
+		goto err;
 
 	/* LIFO order for backward compatibility */
 	for (uint32_t i = 0; i < tmp_num / 2; i++) {
@@ -1736,16 +1727,8 @@ static int selabel_subs_init(const char *path, struct selabel_digest *digest,
 
 	return 0;
 
-unreadable:
-	if (read_failure() == FILE_UNREADABLE) {
-		selinux_log(SELINUX_WARNING,
-			    "%s:  cannot be read, ignoring it:  %m\n", path);
-		rc = 0;
-		goto out;
-	}
 err:
 	rc = -1;
-out:
 	free(dst_cpy);
 	free(src_cpy);
 	for (uint32_t i = 0; i < tmp_num; i++) {
@@ -1963,14 +1946,16 @@ static int init(struct selabel_handle *rec, const struct selinux_opt *opts,
 		 * open_file(), so a lower-priority compiled form never
 		 * shadows a higher-priority text file.
 		 */
-		selinux_policy_resolve(selinux_file_context_path(), ".bin",
-				       resolved, sizeof(resolved));
+		if (resolve_input(selinux_file_context_path(), ".bin", resolved,
+				  sizeof(resolved)))
+			goto finish;
 		rec->spec_files[0] = strdup(resolved);
 		if (rec->spec_files[0] == NULL)
 			goto finish;
 
-		selinux_policy_resolve(selinux_file_context_subs_dist_path(),
-				       NULL, subs_file, sizeof(subs_file));
+		if (resolve_input(selinux_file_context_subs_dist_path(), NULL,
+				  subs_file, sizeof(subs_file)))
+			goto finish;
 		status = selabel_subs_init(subs_file, rec->digest,
 					   &data->dist_subs,
 					   &data->dist_subs_num,
@@ -1978,8 +1963,11 @@ static int init(struct selabel_handle *rec, const struct selinux_opt *opts,
 		if (status)
 			goto finish;
 
-		selinux_policy_resolve(selinux_file_context_subs_path(), NULL,
-				       subs_file, sizeof(subs_file));
+		if (resolve_input(selinux_file_context_subs_path(), NULL,
+				  subs_file, sizeof(subs_file))) {
+			status = -1;
+			goto finish;
+		}
 		status = selabel_subs_init(subs_file, rec->digest, &data->subs,
 					   &data->subs_num, &data->subs_alloc);
 		if (status)
@@ -2009,8 +1997,11 @@ static int init(struct selabel_handle *rec, const struct selinux_opt *opts,
 
 			snprintf(opt_path, sizeof(opt_path), "%s.%s",
 				 selinux_file_context_path(), opt_suffixes[i]);
-			selinux_policy_resolve(opt_path, ".bin", resolved,
-					       sizeof(resolved));
+			if (resolve_input(opt_path, ".bin", resolved,
+					  sizeof(resolved))) {
+				status = -1;
+				goto finish;
+			}
 			rec->spec_files[num_required_paths + i] =
 				strdup(resolved);
 			if (rec->spec_files[num_required_paths + i] == NULL) {
@@ -2059,11 +2050,7 @@ static int init(struct selabel_handle *rec, const struct selinux_opt *opts,
 
 		status = process_file(path, NULL, rec, prefix, rec->digest,
 				      num_required_paths + i);
-		if (status == FILE_UNREADABLE)
-			COMPAT_LOG(SELINUX_WARNING,
-				   "%s:  cannot be read, ignoring it:  %m\n",
-				   path);
-		else if (status == FILE_ERROR)
+		if (status == FILE_ERROR)
 			goto finish;
 	}
 
diff --git a/libselinux/src/selinux_config.c b/libselinux/src/selinux_config.c
index 6c942b6b1ee8..001b5935cd20 100644
--- a/libselinux/src/selinux_config.c
+++ b/libselinux/src/selinux_config.c
@@ -619,32 +619,60 @@ int selinux_policy_open(const char *path, int flags)
 	return -1;
 }
 
+int selinux_policy_readable(const char *path)
+{
+	int fd;
+
+	if (faccessat(AT_FDCWD, path, R_OK, AT_EACCESS) == 0)
+		return 0;
+	if (errno != EACCES && errno != EPERM)
+		return -1;
+	fd = open(path, O_RDONLY | O_CLOEXEC | O_NONBLOCK | O_NOCTTY);
+	if (fd < 0)
+		return -1;
+	close(fd);
+	return 0;
+}
+
 int selinux_policy_resolve(const char *path, const char *sibling, char *out,
 			   size_t outlen)
 {
 	char probe[PATH_MAX];
 	char refused[PATH_MAX];
 	unsigned int i;
-	bool unreadable = false;
+	int refused_errno = 0;
 
 	__selinux_once(once, init_selinux_config);
 
 	if (strlcpy(out, path, outlen) >= outlen)
 		goto noent;
 	for (i = 0;; i++) {
-		if (faccessat(AT_FDCWD, out, R_OK, AT_EACCESS) == 0)
+		if (selinux_policy_readable(out) == 0)
 			return 0;
-		if (errno == EACCES && !unreadable) {
+		/*
+		 * Only a file that is not there, or that the caller is
+		 * refused (EACCES, EPERM), falls through to the next root,
+		 * which may have one that can be read. Any other error does
+		 * not tell that this root has no such file, so neither is a
+		 * file of a later root used in its place nor the file
+		 * reported as missing.
+		 */
+		if (errno != ENOENT && errno != EACCES && errno != EPERM)
+			return -1;
+		if (errno != ENOENT && !refused_errno) {
+			refused_errno = errno;
 			strlcpy(refused, out, sizeof(refused));
-			unreadable = true;
 		}
 		if (sibling) {
 			snprintf(probe, sizeof(probe), "%s%s", out, sibling);
-			if (faccessat(AT_FDCWD, probe, R_OK, AT_EACCESS) == 0)
+			if (selinux_policy_readable(probe) == 0)
 				return 0;
-			if (errno == EACCES && !unreadable) {
+			if (errno != ENOENT && errno != EACCES &&
+			    errno != EPERM)
+				return -1;
+			if (errno != ENOENT && !refused_errno) {
+				refused_errno = errno;
 				strlcpy(refused, out, sizeof(refused));
-				unreadable = true;
 			}
 		}
 		if (!selinux_policyroots[i + 1] ||
@@ -654,9 +682,9 @@ int selinux_policy_resolve(const char *path, const char *sibling, char *out,
 	}
 
 	/* Let callers report a read denial even if only a fallback refused. */
-	if (unreadable) {
+	if (refused_errno) {
 		strlcpy(out, refused, outlen);
-		errno = EACCES;
+		errno = refused_errno;
 		return -1;
 	}
 	/* Nothing found: leave primary path in @out for diagnostics. */
diff --git a/libselinux/src/selinux_internal.h b/libselinux/src/selinux_internal.h
index da7c801385b0..97507c2f6f66 100644
--- a/libselinux/src/selinux_internal.h
+++ b/libselinux/src/selinux_internal.h
@@ -126,15 +126,31 @@ const char *const *selinux_policy_roots(void);
  */
 FILE *selinux_policy_fopen(const char *path, const char *mode);
 
+/*
+ * Whether @path can be read with the effective credentials: 0, or -1 with
+ * errno set. A refusal of the access check (EACCES, EPERM) is not the
+ * answer yet. The check may be refused where the file is not, and for a
+ * file that is not there: a seccomp filter that fails faccessat2(2) with
+ * EPERM refuses every path. What open(2) says about the file counts then.
+ * Internal only.
+ */
+int selinux_policy_readable(const char *path);
+
 /*
  * Resolve @path against the configuration-root list: write into @out
  * the first remapping under which @out (or @out concatenated with
  * @sibling, when the base file is optional but a sibling such as .bin
  * may exist alone) is readable with effective credentials. If no root has
  * the file, @out receives @path unchanged and -1 is returned with errno
- * ENOENT. If there is no readable fallback for an unreadable file, @out
- * receives the first refused base path and -1 is returned with errno
- * EACCES. Internal only.
+ * ENOENT. A file that the caller is refused, with EACCES or EPERM, is
+ * passed over like one that is not there. A refused access check alone
+ * does not tell that: it may be refused for every path, as by a seccomp
+ * filter for faccessat2(2), so the file is opened then, and is refused or
+ * not there if open(2) says so. If there is no readable fallback for a
+ * refused file, @out receives the first refused base path and -1 is
+ * returned with the errno of that refusal. Any other error of a lookup
+ * ends the search: @out is the base path of the root that it occurred in,
+ * and -1 is returned with that errno. Internal only.
  */
 int selinux_policy_resolve(const char *path, const char *sibling, char *out,
 			   size_t outlen);
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 9256fb198152..1f04e03ee69a 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -33,3 +33,4 @@ test-restorecon-digest
 /test-none-precedence
 /test-regex-stems
 /test-label-read-error
+/test-default-lookup-error
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 9521603b2bae..4f563804ebb4 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -63,12 +63,14 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-none-precedence ../utils/sefcontext_compile
 	./test-regex-stems ../utils/sefcontext_compile
 	./test-label-read-error ../utils/sefcontext_compile
+	./test-default-lookup-error ../utils/sefcontext_compile
 
 clean:
 	rm -f test-context-level
 	rm -f test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs
 	rm -f test-label-fallback
 	rm -f test-optional-files
+	rm -f test-default-lookup-error
 	rm -f test-load-policy-version
 	rm -f test-auxiliary-duplicates
 	rm -f test-android-specfiles android-label.o android-backend.o
@@ -105,7 +107,11 @@ test-label-fallback: test_label_fallback.c ../src/libselinux.a
 
 test: test-optional-files
 test-optional-files: test_optional_files.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=mmap,--wrap=mmap64,--wrap=fread,--wrap=__fread_chk,--wrap=realloc,--wrap=digest_add_specfile,--wrap=stat,--wrap=stat64,--wrap=__stat64_time64 $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=mmap,--wrap=mmap64,--wrap=fopen,--wrap=fopen64,--wrap=fread,--wrap=__fread_chk,--wrap=realloc,--wrap=digest_add_specfile,--wrap=stat,--wrap=stat64,--wrap=__stat64_time64 $(PCRE_LDLIBS) -ldl -pthread
+
+test: test-default-lookup-error
+test-default-lookup-error: test_default_lookup_error.c ../src/selinux_config.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ test_default_lookup_error.c ../src/libselinux.a -Wl,--wrap=faccessat $(PCRE_LDLIBS) -pthread
 
 test-substitution-hash: test_substitution_hash.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -pthread
diff --git a/libselinux/tests/test_default_lookup_error.c b/libselinux/tests/test_default_lookup_error.c
new file mode 100644
index 000000000000..e4f16a1d475d
--- /dev/null
+++ b/libselinux/tests/test_default_lookup_error.c
@@ -0,0 +1,473 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * The default file_contexts inputs are looked up in the configuration
+ * roots, here "admin" and "vendor", before they are opened. A lookup that
+ * fails with anything but "no such file" or a refusal does not say that the
+ * root has no such file: selabel_open() has to fail then, and must neither
+ * take the input for missing nor take it from the other root. A refused
+ * access check, "permission denied" or "operation not permitted", does not
+ * say that the file is there, or that it cannot be read: a seccomp filter
+ * for faccessat2(2) refuses every path. The input is then the first file in
+ * the roots that can be opened, and a refusal is only reported for a file
+ * that cannot be opened either, if no root has one that can. The same holds
+ * where the file and its compiled form are chosen from: the newer one of
+ * those that can be opened applies, whichever access checks are refused.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <stddef.h>
+#include <linux/filter.h>
+#include <linux/seccomp.h>
+#include <sys/prctl.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <selinux/label.h>
+/* Use private configuration roots without modifying host configuration. */
+#include "../src/selinux_config.c"
+
+int __real_faccessat(int dirfd, const char *path, int mode, int flags);
+int __wrap_faccessat(int dirfd, const char *path, int mode, int flags);
+
+static const char *suffixes[] = { "", ".local", ".homedirs", ".subs",
+				  ".subs_dist" };
+#define INPUTS (sizeof(suffixes) / sizeof(suffixes[0]))
+/* Where the input is, and which lookup fails: one of them, or every one. */
+enum where { VENDOR_ONLY, BOTH };
+enum lookup { NONE, ADMIN, VENDOR, ADMIN_BIN, ALL };
+/* A file of the admin root in the checks of the lookup itself. */
+enum file { ABSENT, READABLE, UNREADABLE };
+
+static const char *compiler;
+static char fail_path[PATH_MAX];
+static int fail_errno;
+static bool fail_all;
+static unsigned int hits, errors;
+
+int __wrap_faccessat(int dirfd, const char *path, int mode, int flags)
+{
+	if (fail_errno && (fail_all || !strcmp(path, fail_path))) {
+		hits++;
+		errno = fail_errno;
+		return -1;
+	}
+	return __real_faccessat(dirfd, path, mode, flags);
+}
+
+static int __attribute__((format(printf, 2, 3)))
+log_callback(int type, const char *fmt, ...)
+{
+	(void)fmt;
+	if (type == SELINUX_ERROR)
+		errors++;
+	return 0;
+}
+
+static void put(const char *root, const char *suffix, const char *text)
+{
+	char path[PATH_MAX];
+	FILE *fp;
+
+	snprintf(path, sizeof(path), "%s/contexts/files/file_contexts%s", root,
+		 suffix);
+	fp = fopen(path, "we");
+	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
+}
+
+/* Replace path by path.bin. */
+static void compile(const char *path)
+{
+	int status;
+	pid_t pid;
+
+	pid = fork();
+	assert(pid >= 0);
+	if (!pid) {
+		execl(compiler, compiler, path, (char *)NULL);
+		_exit(127);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+	assert(unlink(path) == 0);
+}
+
+static void root_dir(const char *root, bool create)
+{
+	char path[PATH_MAX];
+
+	if (create) {
+		assert(mkdir(root, 0700) == 0);
+		snprintf(path, sizeof(path), "%s/contexts", root);
+		assert(mkdir(path, 0700) == 0);
+		snprintf(path, sizeof(path), "%s/contexts/files", root);
+		assert(mkdir(path, 0700) == 0);
+		return;
+	}
+	for (size_t i = 0; i < INPUTS; i++) {
+		snprintf(path, sizeof(path),
+			 "%s/contexts/files/file_contexts%s", root,
+			 suffixes[i]);
+		assert(unlink(path) == 0 || errno == ENOENT);
+	}
+	snprintf(path, sizeof(path), "%s/contexts/files", root);
+	assert(rmdir(path) == 0);
+	snprintf(path, sizeof(path), "%s/contexts", root);
+	assert(rmdir(path) == 0);
+	assert(rmdir(root) == 0);
+}
+
+/* The text of an input whose entries give /probe the type of its root. */
+static const char *text(size_t input, const char *root)
+{
+	static char buf[256];
+
+	if (input == 3 || input == 4)
+		snprintf(buf, sizeof(buf), "/probe /%s\n", root);
+	else
+		snprintf(buf, sizeof(buf),
+			 "/probe system_u:object_r:%s_t:s0\n"
+			 "/admin system_u:object_r:admin_t:s0\n"
+			 "/vendor system_u:object_r:vendor_t:s0\n",
+			 input ? root : "base");
+	return buf;
+}
+
+static void roots(char *tmp, char *admin, char *vendor, size_t len)
+{
+	assert(mkdtemp(tmp));
+	snprintf(admin, len, "%s/admin", tmp);
+	snprintf(vendor, len, "%s/vendor", tmp);
+	root_dir(admin, true);
+	root_dir(vendor, true);
+	assert(selinux_set_policy_root(admin) == 0);
+	selinux_policyroots[1] = strdup(vendor);
+	assert(selinux_policyroots[1]);
+}
+
+static void run(size_t input, enum where where, enum lookup lookup, int error)
+{
+	char tmp[] = "/tmp/selinux-lookup-error-XXXXXX";
+	char admin[256], vendor[256];
+	struct selabel_handle *h;
+
+	roots(tmp, admin, vendor, sizeof(admin));
+
+	/* file_contexts itself is the input, or is where the admin has it */
+	if (input)
+		put(admin, "", text(0, "base"));
+	put(vendor, suffixes[input], text(input, "vendor"));
+	if (where == BOTH)
+		put(admin, suffixes[input], text(input, "admin"));
+
+	snprintf(fail_path, sizeof(fail_path),
+		 "%s/contexts/files/file_contexts%s%s",
+		 lookup == VENDOR ? vendor : admin, suffixes[input],
+		 lookup == ADMIN_BIN ? ".bin" : "");
+	fail_errno = lookup == NONE ? 0 : error;
+	fail_all = lookup == ALL;
+	hits = errors = 0;
+	errno = 0;
+	h = selabel_open(SELABEL_CTX_FILE, NULL, 0);
+	fail_errno = 0;
+
+	if (lookup == NONE || (lookup == VENDOR && where == BOTH) ||
+	    error == EPERM || error == EACCES) {
+		/*
+		 * Found before the lookup that fails, or the access check
+		 * is refused: the input applies, from the first root that
+		 * has it, whichever checks are refused.
+		 */
+		const char *type = where == BOTH ? ":admin_t:" : ":vendor_t:";
+		char *context = NULL;
+
+		if (!input)
+			type = ":base_t:";
+		assert(h && errors == 0);
+		if (lookup == NONE || (lookup == VENDOR && where == BOTH))
+			assert(hits == 0);
+		else
+			assert(hits >= 1);
+		assert(selabel_lookup_raw(h, &context, "/probe", S_IFREG) == 0);
+		assert(strstr(context, type));
+		freecon(context);
+		selabel_close(h);
+	} else {
+		assert(h == NULL && errno == error);
+		assert(hits == 1 && errors == 1);
+	}
+
+	root_dir(admin, false);
+	root_dir(vendor, false);
+	assert(rmdir(tmp) == 0);
+}
+
+/*
+ * The lookup of one file fails with @error: of the input in one root, or
+ * of its compiled form. Returns the number of cases.
+ */
+static unsigned int one_lookup(size_t input, int error)
+{
+	/* An input that only the vendor has, e.g. .subs_dist */
+	run(input, VENDOR_ONLY, VENDOR, error);
+	run(input, VENDOR_ONLY, ADMIN, error);
+	run(input, BOTH, ADMIN, error);
+	run(input, BOTH, VENDOR, error);
+	/* The substitution files have no compiled form. */
+	if (input >= 3)
+		return 4;
+	run(input, VENDOR_ONLY, ADMIN_BIN, error);
+	return 5;
+}
+
+/*
+ * An input that the admin root has as a text file and in a compiled form
+ * that gives /probe another type, one of them older than the other, while
+ * the access check of one of them or of every file is refused. Both can be
+ * opened, so the newer one applies, as it does without the refusal, and
+ * neither the older one nor the file of the vendor root does.
+ */
+static void siblings(size_t input, bool bin_newer, enum lookup lookup,
+		     int error)
+{
+	char tmp[] = "/tmp/selinux-lookup-error-XXXXXX";
+	char admin[256], vendor[256], file[PATH_MAX - 8], bin[PATH_MAX];
+	struct timespec times[2] = { { 0, UTIME_OMIT }, { 0, 0 } };
+	const char *type = input ? ":admin_t:" : ":base_t:";
+	struct selabel_handle *h;
+	char *context = NULL;
+
+	roots(tmp, admin, vendor, sizeof(admin));
+
+	if (input)
+		put(admin, "", text(0, "base"));
+	put(vendor, suffixes[input], text(input, "vendor"));
+	snprintf(file, sizeof(file), "%s/contexts/files/file_contexts%s", admin,
+		 suffixes[input]);
+	snprintf(bin, sizeof(bin), "%s.bin", file);
+	put(admin, suffixes[input], text(1, "bin"));
+	compile(file);
+	put(admin, suffixes[input], text(input, "admin"));
+	times[1].tv_sec = time(NULL) - 100;
+	assert(utimensat(AT_FDCWD, bin_newer ? file : bin, times, 0) == 0);
+
+	snprintf(fail_path, sizeof(fail_path), "%s",
+		 lookup == ADMIN_BIN ? bin : file);
+	fail_errno = lookup == NONE ? 0 : error;
+	fail_all = lookup == ALL;
+	hits = errors = 0;
+	h = selabel_open(SELABEL_CTX_FILE, NULL, 0);
+	fail_errno = 0;
+
+	assert(h && errors == 0);
+	assert(lookup == NONE ? hits == 0 : hits >= 1);
+	assert(selabel_lookup_raw(h, &context, "/probe", S_IFREG) == 0);
+	assert(strstr(context, bin_newer ? ":bin_t:" : type));
+	freecon(context);
+	selabel_close(h);
+
+	assert(unlink(bin) == 0);
+	root_dir(admin, false);
+	root_dir(vendor, false);
+	assert(rmdir(tmp) == 0);
+}
+
+/*
+ * What the lookup itself returns if access checks are refused, for a file
+ * and its compiled form that the admin root has, has not, or has without
+ * the permission to read them: the first file that can be opened, else the
+ * path and the error of the first file that cannot be opened for lack of
+ * permission, else that there is no file. Which checks are refused, and
+ * how, makes no difference.
+ */
+static void resolve(enum file file, enum file bin, bool vendor_has,
+		    enum lookup lookup, int error)
+{
+	char tmp[] = "/tmp/selinux-lookup-error-XXXXXX";
+	char admin[256], vendor[256], path[PATH_MAX], other[PATH_MAX];
+	char out[PATH_MAX], bin_path[PATH_MAX + 8];
+	const char *suffix = ".local";
+	int rc;
+
+	roots(tmp, admin, vendor, sizeof(admin));
+
+	snprintf(path, sizeof(path), "%s/contexts/files/file_contexts%s", admin,
+		 suffix);
+	snprintf(other, sizeof(other), "%s/contexts/files/file_contexts%s",
+		 vendor, suffix);
+	snprintf(bin_path, sizeof(bin_path), "%s.bin", path);
+	if (file != ABSENT) {
+		put(admin, suffix, text(1, "admin"));
+		assert(chmod(path, file == READABLE ? 0600 : 0) == 0);
+	}
+	if (bin != ABSENT) {
+		/* Not a compiled file, but it is not read here. */
+		put(admin, ".local.bin", text(1, "admin"));
+		assert(chmod(bin_path, bin == READABLE ? 0600 : 0) == 0);
+	}
+	if (vendor_has)
+		put(vendor, suffix, text(1, "vendor"));
+
+	snprintf(fail_path, sizeof(fail_path),
+		 "%s/contexts/files/file_contexts%s%s", admin, suffix,
+		 lookup == ADMIN_BIN ? ".bin" : "");
+	fail_errno = lookup == NONE ? 0 : error;
+	fail_all = lookup == ALL;
+	hits = 0;
+	errno = 0;
+	rc = selinux_policy_resolve(path, ".bin", out, sizeof(out));
+	fail_errno = 0;
+
+	if (lookup == ADMIN)
+		assert(hits == 1);
+	if (file == READABLE || bin == READABLE)
+		assert(rc == 0 && !strcmp(out, path));
+	else if (vendor_has)
+		assert(rc == 0 && !strcmp(out, other));
+	else if (file == UNREADABLE || bin == UNREADABLE)
+		assert(rc == -1 && errno == EACCES && !strcmp(out, path));
+	else
+		assert(rc == -1 && errno == ENOENT && !strcmp(out, path));
+
+	assert(unlink(bin_path) == 0 || errno == ENOENT);
+	root_dir(admin, false);
+	root_dir(vendor, false);
+	assert(rmdir(tmp) == 0);
+}
+
+/*
+ * Have the kernel refuse every faccessat2(2) of this process with @error,
+ * as the seccomp filters of some container runtimes do for a system call
+ * that they do not know. Returns -1 if that cannot be done here.
+ */
+static int refuse_faccessat2(int error)
+{
+#ifdef __NR_faccessat2
+	struct sock_filter filter[] = {
+		BPF_STMT(BPF_LD | BPF_W | BPF_ABS,
+			 offsetof(struct seccomp_data, nr)),
+		BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, __NR_faccessat2, 0, 1),
+		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ERRNO | error),
+		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ALLOW),
+	};
+	struct sock_fprog prog = {
+		.len = sizeof(filter) / sizeof(filter[0]),
+		.filter = filter,
+	};
+
+	if (prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) ||
+	    prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &prog))
+		return -1;
+	/* The C library may check the access in another way. */
+	if (__real_faccessat(AT_FDCWD, "/", R_OK, AT_EACCESS) == 0 ||
+	    errno != error)
+		return -1;
+	return 0;
+#else
+	(void)error;
+	return -1;
+#endif
+}
+
+/*
+ * Every input in one root or in both, and next to a compiled form, with
+ * such a filter: as without it. Returns the number of cases, 0 if the
+ * filter cannot be installed.
+ */
+static unsigned int filtered(int error)
+{
+	int status;
+	pid_t pid;
+
+	fflush(stdout);
+	pid = fork();
+	assert(pid >= 0);
+	if (!pid) {
+		if (refuse_faccessat2(error))
+			_exit(77);
+		for (size_t input = 0; input < INPUTS; input++) {
+			run(input, VENDOR_ONLY, NONE, 0);
+			run(input, BOTH, NONE, 0);
+			if (input < 3) {
+				siblings(input, false, NONE, 0);
+				siblings(input, true, NONE, 0);
+			}
+		}
+		_exit(0);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	if (WIFEXITED(status) && WEXITSTATUS(status) == 77) {
+		printf("No seccomp filter for faccessat2 here, skipped.\n");
+		return 0;
+	}
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+	return 2 * INPUTS + 2 * 3;
+}
+
+int main(int argc, char **argv)
+{
+	const int errnos[] = { EIO, ELOOP, ENFILE, ENOTDIR, ENAMETOOLONG };
+	const int refusals[] = { EACCES, EPERM };
+	const enum lookup lookups[] = { ADMIN, ADMIN_BIN, ALL };
+	/* A file without permissions can be read by root. */
+	const enum file last = geteuid() ? UNREADABLE : READABLE;
+	unsigned int cases = 0;
+
+	assert(argc == 2);
+	compiler = argv[1];
+	(void)selinux_policy_root();
+	selinux_set_callback(SELINUX_CB_LOG, (union selinux_callback){
+						     .func_log = log_callback,
+					     });
+
+	for (size_t input = 0; input < INPUTS; input++) {
+		run(input, VENDOR_ONLY, NONE, 0);
+		run(input, BOTH, NONE, 0);
+		cases += 2;
+		for (size_t e = 0; e < sizeof(errnos) / sizeof(errnos[0]); e++)
+			cases += one_lookup(input, errnos[e]);
+		for (size_t e = 0; e < 2; e++) {
+			cases += one_lookup(input, refusals[e]);
+			/* Every check is refused, e.g. by a seccomp filter. */
+			run(input, VENDOR_ONLY, ALL, refusals[e]);
+			run(input, BOTH, ALL, refusals[e]);
+			cases += 2;
+		}
+		if (input >= 3)
+			continue;
+		/* The file and its compiled form, either one the newer. */
+		siblings(input, false, NONE, 0);
+		siblings(input, true, NONE, 0);
+		cases += 2;
+		for (size_t e = 0; e < 2; e++) {
+			for (size_t l = 0; l < 3; l++) {
+				siblings(input, false, lookups[l], refusals[e]);
+				siblings(input, true, lookups[l], refusals[e]);
+				cases += 2;
+			}
+		}
+	}
+	cases += filtered(EPERM);
+	cases += filtered(EACCES);
+
+	for (int file = ABSENT; file <= (int)last; file++) {
+		for (int bin = ABSENT; bin <= (int)last; bin++) {
+			resolve(file, bin, false, NONE, 0);
+			resolve(file, bin, true, NONE, 0);
+			cases += 2;
+			for (size_t e = 0; e < 2; e++) {
+				for (size_t l = 0; l < 3; l++) {
+					resolve(file, bin, false, lookups[l],
+						refusals[e]);
+					resolve(file, bin, true, lookups[l],
+						refusals[e]);
+					cases += 2;
+				}
+			}
+		}
+	}
+
+	printf("Default input lookup errors: %u cases passed.\n", cases);
+	return 0;
+}
diff --git a/libselinux/tests/test_label_read_error.c b/libselinux/tests/test_label_read_error.c
index 4a1f317412cd..1afd0f2fb3ab 100644
--- a/libselinux/tests/test_label_read_error.c
+++ b/libselinux/tests/test_label_read_error.c
@@ -146,9 +146,6 @@ static void run_case(enum fault mode, enum input input, bool newline)
 		{ SELABEL_OPT_PATH, input == EXPLICIT ? other : NULL },
 	};
 	struct selabel_handle *handle;
-	/* An optional file that cannot be read is ignored, as a whole. */
-	const bool ignored = mode == FAULT_READ &&
-			     (input == LOCAL || input == HOMEDIRS);
 	int error;
 
 	assert(mkdtemp(dir));
@@ -174,17 +171,13 @@ static void run_case(enum fault mode, enum input input, bool newline)
 	if (mode == FAULT_NONE) {
 		assert(handle && faults == 0 && errors == 0 && warnings == 0);
 	} else {
-		assert(faults > 0 && errors > 0);
-		if (ignored) {
-			assert(handle && warnings == 1);
-			check_lookup(handle, "/early", GENERIC);
-			check_lookup(handle, "/etc/shadow", SPECIFIC);
-			selabel_close(handle);
-		} else {
-			/* A partially read file must not be used. */
-			assert(handle == NULL);
-			assert(error == (mode == FAULT_READ ? EIO : ENOMEM));
-		}
+		/*
+		 * A partially read file must not be used, and an optional one
+		 * is not ignored for it either.
+		 */
+		assert(faults > 0 && errors > 0 && warnings == 0);
+		assert(handle == NULL);
+		assert(error == (mode == FAULT_READ ? EIO : ENOMEM));
 
 		/* The same files load once they can be read. */
 		handle = selabel_open(SELABEL_CTX_FILE, opts, 2);
diff --git a/libselinux/tests/test_optional_files.c b/libselinux/tests/test_optional_files.c
index 3ffd5e641c34..3ae24fa19705 100644
--- a/libselinux/tests/test_optional_files.c
+++ b/libselinux/tests/test_optional_files.c
@@ -18,9 +18,12 @@
 
 /*
  * The .homedirs, .local, .subs and .subs_dist files that selabel_open()
- * looks for by itself are optional: one that cannot be opened or read is
- * reported and ignored.  A malformed or invalid entry in one of them is an
- * error, and so is any failure of a file given with SELABEL_OPT_PATH.
+ * looks for by itself are optional, but only one that does not exist is left
+ * out.  Any failure to look up, open, read or map one of them is an error,
+ * also if the caller is not permitted to (EACCES): a relabel must not go on
+ * without the entries of a file that exists.  A malformed or invalid entry in
+ * one of them is an error as well.  So an optional file fails like a file
+ * given with SELABEL_OPT_PATH, except when it is missing.
  *
  * With SELABEL_OPT_DIGEST, which the default handle of selinux_restorecon()
  * sets, each file is read a second time, which can fail after it was parsed.
@@ -58,6 +61,28 @@ void *__wrap_mmap64(void *addr, size_t len, int prot, int flags, int fd,
 	return __wrap_mmap(addr, len, prot, flags, fd, offset);
 }
 
+static const char *open_path;
+static int open_error;
+
+FILE *__real_fopen(const char *path, const char *mode);
+FILE *__wrap_fopen(const char *path, const char *mode);
+FILE *__wrap_fopen64(const char *path, const char *mode);
+
+FILE *__wrap_fopen(const char *path, const char *mode)
+{
+	if (open_error && !strcmp(path, open_path)) {
+		faults++;
+		errno = open_error;
+		return NULL;
+	}
+	return __real_fopen(path, mode);
+}
+
+FILE *__wrap_fopen64(const char *path, const char *mode)
+{
+	return __wrap_fopen(path, mode);
+}
+
 static enum { REREAD_OK, REREAD_FAILS, REREAD_SHORT } reread;
 static const char *reread_path;
 static size_t oom_size;
@@ -199,11 +224,15 @@ static void compile(const char *path)
 
 enum problem {
 	NONE,
+	MISSING, /* there is no such file */
 	MODE, /* no permission to open the file */
+	OPEN, /* the file cannot be opened for another reason */
 	STAT, /* the file cannot be looked up */
+	STAT_DENIED, /* ... because that is not permitted */
 	STAT_OOM, /* ... because memory ran out */
 	STAT_BIN, /* ... but there is a .bin */
-	MAP, /* a .bin that cannot be mapped */
+	MAP, /* no permission to map a .bin */
+	MAP_ERROR, /* a .bin that cannot be mapped for another reason */
 	MAP_OOM, /* ... because memory ran out */
 	MALFORMED,
 	BAD_CONTEXT,
@@ -225,11 +254,6 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 	const char *const base = "/probe\t" BASE "\n/other\t" LOCAL "\n";
 	const bool subs = !strncmp(suffix, "subs", 4);
 	const bool digest = problem >= REREAD;
-	bool ignored = problem == MODE || problem == STAT || problem == MAP ||
-		       problem == REREAD || problem == REREAD_TRUNCATED;
-	unsigned char *digest_value;
-	size_t digest_len, files;
-	char **names;
 	struct selinux_opt opts[] = {
 		{ SELABEL_OPT_PATH, fc },
 		{ SELABEL_OPT_PATH, explicit ? file : NULL },
@@ -255,19 +279,27 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 		text = "/probe\t" LOCAL "\n/x\t" INVALID "\n";
 	else
 		text = "/probe\t" LOCAL "\n";
-	put(file, text);
+	if (problem != MISSING)
+		put(file, text);
 	if (problem == MODE)
 		assert(chmod(file, 0) == 0);
-	if (problem == MAP || problem == MAP_OOM) {
+	if (problem == MAP || problem == MAP_ERROR || problem == MAP_OOM) {
 		compile(file);
-		mmap_error = problem == MAP ? EACCES : ENOMEM;
+		mmap_error = problem == MAP	  ? EACCES :
+			     problem == MAP_ERROR ? ENODEV :
+						    ENOMEM;
 	}
+	open_path = file;
+	if (problem == OPEN)
+		open_error = ENFILE;
 
 	if (problem == STAT_BIN)
 		compile(file);
 	stat_path = file;
 	if (problem == STAT || problem == STAT_BIN)
 		stat_error = EIO;
+	if (problem == STAT_DENIED)
+		stat_error = EACCES;
 	if (problem == STAT_OOM)
 		stat_error = ENOMEM;
 
@@ -284,8 +316,9 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 	faults = warnings = 0;
 	errno = 0;
 	handle = selabel_open(SELABEL_CTX_FILE, opts, 4);
-	assert((!mmap_error && !stat_error && !digest) || faults > 0);
-	mmap_error = stat_error = 0;
+	assert((!mmap_error && !stat_error && !open_error && !digest) ||
+	       faults > 0);
+	mmap_error = stat_error = open_error = 0;
 	reread = REREAD_OK;
 	oom_size = 0;
 	overflow = false;
@@ -293,18 +326,12 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 		assert(!handle && errno == expected_errno);
 	} else {
 		assert(handle);
-		assert(warnings == (ignored ? 1 : 0));
+		/* Nothing is said about a file that is left out. */
+		assert(warnings == 0);
 		assert(selabel_lookup_raw(handle, &context, "/probe",
 					  S_IFREG) == 0);
-		assert(!strcmp(context, ignored ? BASE : LOCAL));
+		assert(!strcmp(context, problem == MISSING ? BASE : LOCAL));
 		freecon(context);
-		/* A file that is ignored is not in the digest either. */
-		if (digest) {
-			assert(selabel_digest(handle, &digest_value,
-					      &digest_len, &names,
-					      &files) == 0);
-			assert(files == 1 && !strcmp(names[0], fc));
-		}
 		selabel_close(handle);
 	}
 
@@ -335,26 +362,33 @@ int main(int argc, char **argv)
 	for (unsigned int v = 0; v < 2; v++) {
 		for (unsigned int i = 0; i < 4; i++) {
 			run_case(suffixes[i], NONE, false, v, 0);
-			run_case(suffixes[i], MODE, false, v, 0);
+			run_case(suffixes[i], MISSING, false, v, 0);
+			run_case(suffixes[i], MODE, false, v, EACCES);
+			run_case(suffixes[i], OPEN, false, v, ENFILE);
 			run_case(suffixes[i], MALFORMED, false, v, EINVAL);
-			run_case(suffixes[i], REREAD, false, v, 0);
+			/* The stream then reads a directory. */
+			run_case(suffixes[i], REREAD, false, v, EISDIR);
 			run_case(suffixes[i], REREAD_OOM, false, v, ENOMEM);
-			run_case(suffixes[i], REREAD_TRUNCATED, false, v, 0);
+			run_case(suffixes[i], REREAD_TRUNCATED, false, v, EIO);
 			run_case(suffixes[i], REREAD_OVERFLOW, false, v,
 				 EOVERFLOW);
-			cases += 7;
+			cases += 9;
 			/* There is no .bin for the substitutions. */
 			if (i >= 2)
 				continue;
-			run_case(suffixes[i], MAP, false, v, 0);
+			run_case(suffixes[i], MAP, false, v, EACCES);
+			run_case(suffixes[i], MAP_ERROR, false, v, ENODEV);
 			run_case(suffixes[i], MAP_OOM, false, v, ENOMEM);
-			run_case(suffixes[i], STAT, false, v, 0);
+			run_case(suffixes[i], STAT, false, v, EIO);
+			run_case(suffixes[i], STAT_DENIED, false, v, EACCES);
 			run_case(suffixes[i], STAT_OOM, false, v, ENOMEM);
 			run_case(suffixes[i], STAT_BIN, false, v, 0);
 			run_case(suffixes[i], STAT, true, v, EIO);
+			run_case(suffixes[i], STAT_DENIED, true, v, EACCES);
 			run_case(suffixes[i], MODE, true, v, EACCES);
+			run_case(suffixes[i], OPEN, true, v, ENFILE);
 			run_case(suffixes[i], MAP, true, v, EACCES);
-			cases += 8;
+			cases += 12;
 		}
 	}
 	/* Only a handle that validates its entries looks at the contexts. */
diff --git a/libselinux/tests/test_readable_fallback.c b/libselinux/tests/test_readable_fallback.c
index 4a0e2c21fd86..753806fb21e1 100644
--- a/libselinux/tests/test_readable_fallback.c
+++ b/libselinux/tests/test_readable_fallback.c
@@ -11,16 +11,6 @@
 static const char *suffixes[] = { "",	   ".local",	 ".homedirs",
 				  ".subs", ".subs_dist", ".bin" };
 static const char *compiler;
-static unsigned int warnings;
-
-static int __attribute__((format(printf, 2, 3)))
-log_callback(int type, const char *fmt, ...)
-{
-	(void)fmt;
-	if (type == SELINUX_WARNING)
-		warnings++;
-	return 0;
-}
 
 static void put(const char *path, const char *text, bool readable)
 {
@@ -119,13 +109,8 @@ static void run(unsigned input, unsigned mode)
 		assert(utimensat(AT_FDCWD, path, times, 0) == 0);
 	}
 	errno = 0;
-	warnings = 0;
 	struct selabel_handle *h = selabel_open(SELABEL_CTX_FILE, NULL, 0);
-	bool denied = mode == 3 || mode == 4;
-	bool optional = input != 0 && input != 5;
-	/* An optional file that cannot be read is reported and ignored. */
-	assert(warnings == (denied && optional ? 1 : 0));
-	if (denied && !optional) {
+	if (mode == 3 || mode == 4) {
 		assert(h == NULL && errno == EACCES);
 	} else {
 		char *context = NULL;
@@ -149,9 +134,6 @@ int main(int argc, char **argv)
 	if (geteuid() == 0)
 		assert(setuid(65534) == 0);
 	(void)selinux_policy_root();
-	selinux_set_callback(SELINUX_CB_LOG, (union selinux_callback){
-						     .func_log = log_callback,
-					     });
 	unsigned cases = 0;
 	for (unsigned input = 0; input < 6; input++) {
 		for (unsigned mode = 0; mode < (input == 5 ? 7U : 5U); mode++) {
-- 
2.56.1

