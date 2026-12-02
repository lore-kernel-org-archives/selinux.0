Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217980;
	b=5s2lr6NPD40li++DVaF9DhplOnFBKvWppn2LSHlEq6LTfP7gYfmyFN2OIqS/Oz+sy7sR
	 +fcRi+OcuEHUXVEMW8jssyQLm4Nkbz2KiHWqTSmqxsNSVAwlM5BiHEqNLkJBSikHh2r/p
	 gh3cXiueb496E1qybokpwsWNBSIenilxHc9G90LD2REkh8/VPS7NnOdjQySvE8u77I7UX
	 MyYkSqfbe+PgvNJwWyZBAH7fR110qYNRcZ/IQn02CtvLS4QGJtVeMcUAHa4CvExOJOAy5
	 AuHKse2ml25mZK+S6GYDYm8TMxap32SSpwsMcl4UXOlYxnXGZYI0ZnNW8XMo06PANiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w3Z5e4ztEKfLM8gD6+Lzs/wNd5SqJ5RS0a80nmMAi+M=;
	b=4xDOG+L2xx2nsBfsQiemTt+FEiFGR5K6SKnx7S/RktNtQ9PfDMJwEqM9DNaKHTkJ3eLh
	 hctpNtyt4kPc1rN2qq4KcjcQdnov32abZejFj1XVLUmjT3rDQyE8zR+S4uobghBMzk5Dl
	 BNrk3ZirWA+JJdbYNTyu0YrnGkbfRpgHCLdefhc6eLUp2zrciC461i6vjiulu6DTUjxkp
	 h+utj06wXRgu3Vz4BA/v6oaI+KhQMKYnVhy3ku2BIjKhJ/Sk4Ensehfju5Ydkb61pLb/g
	 T3DabdbH/pJA6lRw/kV89yfCW1wZqK9c/fKtGFgvZS2xuZuLiDid0nYkraE4zXY+P8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mOz/4d0P";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E6C606A325
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E6C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOz/4d0P
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-930c0f9c1b1so1377007485a.1
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217979; x=1796822779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3Z5e4ztEKfLM8gD6+Lzs/wNd5SqJ5RS0a80nmMAi+M=;
        b=mOz/4d0PEQDA44Kxt+/TpdulR67XRQ6UAwsoYBjfGIHi7VIL5wdGkDz1+IsE2a0tbn
         Rv+/qSJOaVVq9/SEJgjidM4fmhzItg93tXx4tyhJu3RXo2bOtOvX+BVkZXcgKY/HihFZ
         TWqpeqfplgfHyNfREEG9uJwcwmpQLCnAuNcxcwPe9NaIIVgt67W98PmASoJVhAMCkMsz
         KOpHcNQrubYJymmsbLS2NRM0it02vDvWnwhz720Y2bBYZslpfRfAl51kO69L10MclwCr
         NynXR4wr5sJ2qJUuyVjNll7xh039+k1YGqZhNLXchMkekUuvfeRJ5Z5PEFeSgnOjO6/f
         Akng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217979; x=1796822779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3Z5e4ztEKfLM8gD6+Lzs/wNd5SqJ5RS0a80nmMAi+M=;
        b=vD95d+cqe/0+2qQr7qGxxxnXtXvxOmRqGDKjh0QdDpVuAGo5B/E87Pt/+UGX9gDBCw
         +E9L0IkCEWReX0wMiF8zOavvaIxAPp9mmW0qdqAxAet1L+b9Syuxodjp4Qi8pmvWIlrh
         LsExU/R1A2NHRi5GhfQinAUkWaXzdDvUVdPDTZNnVEFKq2PW2pmtCrirdSUg7DarNbz4
         L6MMa8tJyHn3F+0g8OT7W69Amxz3/oIjaz58CdtLTnQBXDqjxYBaaR+WiaG6cyoBAYs4
         6tkxOh1RbH7FxC0frTvtaHzf2iZk4/7S24mFPohO9ZXKL7wk+8eGg9AnGZEJsZWAzthl
         3mRw==
X-Gm-Message-State: APuU4Z8QVK9TW0TuZtsQEYbS1iqaG4ypVCwg6O/iL3m8QK30ebzxF7gU
	9YIfrj0oshcr1hBkVYQG1H+WcvtVbOIVNQTJj45nJS0yjkMKlxB8sPAZ80zDZkOs
X-Gm-Gg: AZFdTZfdMOV6PTZzIdZ77Fg4RW5fZkjor2YBveaj1vzj3pyW0exKmQyZhFHx0TAbgT2
	tTSyQMe6lX64HrR000nVI0llMnWvk3/fhbAdZ9Fp9m4Kh8cqVGMzsforaT3vWE4ulhprK3YsV0n
	Ii6DbV9zvl1fmE4Wd3czVXWNiexUQ1c1Kjx92IupM4XcYBq03csvZmqasRa38zXcWfOjL4xduCq
	UMuqyyydgFaW11R6dVZ0PmfxwgscRFFp+MIUCfRYxOyR7321U+R+ucaiccKXp936v/GgcCnwOM9
	WF/mjMNhfhIoEXSRozTEsbYBSTLLPXypaKS89GgS2TaJQ3TtqhJZIPFONH1oayqGCjLZFH9rqRs
	xrm4+elOnjPlvVR/C8gXLA/s40xI/nJbP0WoDArY8alRD+WAiQ7VINNrbEm3TcHncq/rYK0dh9S
	/D80EgT3IOduQch3AE5LzizBx990z6vtlYFjxz2xuDPCv+cIWuT8ylxLL2s1dpfyv1hJ/BEo5il
	H5G7RASXjbsNmorZcg6xfcxOI8xiUOpckzmNGWxIFA00mZkaeIujh2Kou4e/cDfE+zBzU3wjoS7
	txCzHGOs4JQlF6+JYPcZjItl38IiB6tO9uxHhdMHsEW/5aHHtpUwwXbpFhxrPkQGBPrgGDTp/je
	07vAx75Df1ibSsuvYvMmgKSsbl/wMrs4Mm8985IMzr/brRP+GNAMKVMf+w19B1OIK7u6yVZvwzt
	J3HqDdvbQ+D8tzdL5g6UzlSoa3+Y7kJpo4/JjmIMEqRczepQ==
X-Received: by 2002:a05:620a:2843:b0:949:a139:2f26 with SMTP id af79cd13be357-949ba823976mr6378522285a.7.1796217978903;
        Wed, 02 Dec 2026 05:26:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:18 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	jsegitz@suse.de,
	tweek@google.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 10/19] sandbox: read the copied source through descriptors
Date: Wed,  2 Dec 2026 08:25:39 -0500
Message-ID: <20261202132549.117317-10-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
References: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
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

Read the copied source through descriptors.

Reference: ANT-2026-J8Z4MCZ1
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index f62c5b8e..c9a08b55 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -96,18 +96,30 @@ def copyfile(file, srcdir, dest):
         # out of it.  Reach the copy through directory file descriptors,
         # never following a symlink below dest, and create it anew rather
         # than write to what already has its name.
-        def copy(src, name, dirfd):
-            if os.path.isdir(src):
+        # Read the source through descriptors as well: acquire the
+        # selected name once, then reach everything below it relative
+        # to that descriptor, never following a symbolic link.
+        def copy(sfd, src, name, dirfd):
+            st = os.fstat(sfd)
+            if stat.S_ISDIR(st.st_mode):
                 os.mkdir(name, 0o700, dir_fd=dirfd)
                 fd = os.open(name, nofollow, dir_fd=dirfd)
                 try:
-                    for entry in os.listdir(src):
-                        copy(src + "/" + entry, entry, fd)
-                    shutil.copystat(src, "/proc/self/fd/%d" % fd)
+                    for entry in os.listdir(sfd):
+                        entryfd = os.open(entry, os.O_RDONLY | os.O_NOFOLLOW
+                                          | os.O_NONBLOCK, dir_fd=sfd)
+                        try:
+                            copy(entryfd, src + "/" + entry, entry, fd)
+                        finally:
+                            os.close(entryfd)
+                    shutil.copystat("/proc/self/fd/%d" %sfd,
+                                    "/proc/self/fd/%d" % fd)
                 finally:
                     os.close(fd)
+            elif not stat.S_ISREG(st.st_mode):
+                raise shutil.SpecialFileError(
+                        "`%s` is not a regular file" % src)
             else:
-                st = os.stat(src)
                 try:
                     if os.path.samestat(st, os.stat(name, dir_fd=dirfd,
                                                     follow_symlinks=False)):
@@ -119,7 +131,8 @@ def copyfile(file, srcdir, dest):
                 fd = os.open(name, os.O_WRONLY | os.O_CREAT | os.O_EXCL,
                              0o600, dir_fd=dirfd)
                 try:
-                    shutil.copy2(src, "/proc/self/fd/%d" % fd)
+                    shutil.copy2("/proc/self/fd/%d" % sfd,
+                                 "/proc/self/fd/%d" % fd)
                 finally:
                     os.close(fd)
 
@@ -134,7 +147,11 @@ def copyfile(file, srcdir, dest):
                 os.close(dirfd)
                 dirfd = fd
             dest = "/".join([dest] + subdirs + [bname])
-            copy(file, bname, dirfd)
+            sfd = os.open(file, os.O_RDONLY | os.O_NONBLOCK)
+            try:
+                copy(sfd, file, bname, dirfd)
+            finally:
+                os.close(sfd)
             mtime = os.stat(bname, dir_fd=dirfd, follow_symlinks=False).st_mtime
         finally:
             os.close(dirfd)
-- 
2.56.1

