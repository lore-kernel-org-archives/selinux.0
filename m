Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217982;
	b=NmrWZ+9oU2j0YNRVtPv1OiIWGIBPATxNw5HDhtu3JWjEW2abrl5W9FkbRxsQrohAq2qW
	 daeOrIWcGbUbrKQpApiVbXHUfoK1VJVx2aL5tW8FoGmBqUCKDJzx6Sqlh4JiZGaVUJ1g1
	 HnP7dMSvZS22hIb8Ck5YJS2lzvJJXn+c5AJCEGDix0rjv793L8GyPBWq5tOoUosu5ssri
	 ympZP6iWnoH7r7vGtsgfJmkhPPjixM0JOoZtYen1TxV1+ahMQf10BnGAO2pqaa1llYz5k
	 nxE5terlW0aaOdwgLYFeu2E7DL2VPf2QndFlgRA09y1mk+w8PXZusd8Ma3ypl/INADg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Wce2ZthpGajTGKdlLN3ZMG/+ynf+NFy8kWZkbOk3OM=;
	b=BEOhjI07JnHhDrVK/+w5HmRSEeX1ntfTvGeJlYs74uGY5RnUdVf1CqywFzkYYPIxipLc
	 jHYxzyOCKXGTkrvXF7ecFxe/A2GgzQPsFzkVxkLCcaf2rEYxyju8sjW7wZF0Dgw732vFT
	 mJYEnFIGt7ZY/WdjfX45HcfrJHBjHFqkv0cJejv2mI+zvPAyiBM1EdmEdl1ISPO4PfnrO
	 X2yJvdNIwRmdSXXnHDfH0lK/xhJxGShq43Fi69R7kf1sJdvAk8iPPu7+S9M+t6TUGTBMa
	 3xZXjHPQNpjU1sI2kHYARso35yJD9/vXkGJBUs1EeDTCRXuRlmBNum0NX1cXWI3GKxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnnokRrE;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FB2606A32D
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95FB2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnnokRrE
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94959217274so1295044885a.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217980; x=1796822780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Wce2ZthpGajTGKdlLN3ZMG/+ynf+NFy8kWZkbOk3OM=;
        b=mnnokRrE0C6fAm+1mBbQ0nAgcdzVOpVrBb1O0PYe8b6xf9jaXx1jq3C4WzyM6cq6DP
         6p2zUONPzeNGPBjLmiIWl/kOqUG+e8PjJpL8smpaGFHeD4419QnTYYH/BkE1sRG+Sj5Y
         w0EX0djrSvRn9K4JiKvyLNDGkeG3e6rpksbPcYGxaJS5RFkWy3Ayi7xFWYquZTNjyt99
         iebfNfeIbWi1FAhqfhXW+EtU9m1Jj4yrJtQRJS6VD0yZYxgTTITYikKedF6757QI3UAd
         Ybgw7j2Gv6VyVqCZWhYFwiYN6YU1azjpy9X93W1n6loDrnJ62cEWxETgiF/Pj7sJqGCM
         +ziQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217980; x=1796822780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Wce2ZthpGajTGKdlLN3ZMG/+ynf+NFy8kWZkbOk3OM=;
        b=OSUEaun67ktouq+YoG1bZ+2VythpJOXMWXzl1O3lXWNxsScRCzLlfB9NwxduevfMRH
         13yeaNVyjVSLwnzHErohlGpeoLvNJrOU0F7Kqgk3jOKw1kZ93hrWcuHkHedmpR5QoGGg
         0xGozO3+MmDc2cwNuAko6AoDDrd4mCDV/JGqJkSyUuYps8CB6ZL6jenWimndr0MdjL54
         5e61lSuvI1UTgZsdB/B6XHH8jFFpeCIyJKX12mzW6ju2yJ3Lod7X9iTVpcCFL6AyH7O9
         6U8skqniZUY/3OjnoOaYfnInxW3JW3ijumpul/1pg0iH+FTGYAtUrFscjVdmLdlC0kPF
         tOog==
X-Gm-Message-State: APuU4Z+KsftZZuP5G4Hf+4drz7yNNzCOzyh3Puht1CpwXOg1CEGD+cfN
	kxSZD585EheY3gC6G2+kCd+tMndk5Qzkqlfg8ALJXULhoDFxNEmABnkZh42pKF5G
X-Gm-Gg: AZFdTZeQ13XRERd23LDOYiAneEDB+AUT+lMwFS0T7o2mEZei+0YbOBvhJRLWT0dAhpf
	/NoV4Fz+Cx9AsYS1UVrui0GrOUhgDO38Z++IUUts9cIhpz2fLBZD5htACCYKa3tTlyAUPR65MjQ
	QJcvTNoPvNAajXoBHZvfm1/wawrhugGiYzDLoOnDhSa2x9diM0nW1EvXYdDuMhA98rvyOD2YiSZ
	TLDQiktFoAHg6U/ds7X5Brkv0G/EsXMqWePEHVD5+omYilbc/6D9zCfzxcwyPlJ8o3M1MLBV5t5
	Z4/5btYz4Ablb9Fa/X2Jrjv2qavAY+wZVecmlKnpEbTV4IOtI3w7nXmBEiP/bcLm0zw+oR7D/LV
	7MYMA9QDkTTO8wifwcOlh+mMMdr9ZJqJWFViuA3IlgpOgeinL/kU1BsTPkBtHNub+ymGMaQt2XD
	7UIwWTZZEvVSIx4WefKbBmL5iMCF34psHbvhC5o0KWdy9zhAy4Z3U+bvD4gPJoHDRM/6Gvx1qRg
	G/KvKWLAv0GorP25FL6ZHx7MfFLx11E2A+iA35PBpwpd0e0gkWqDHyFjLYaZ44Qae4YvIcVPtDl
	R5snq93BLszNAcdsXYpLPrTfZEEr0LtYuU5oAWbZgVJjGxheWizyOjXwh+mBwMTNsjfQokWtD5T
	8GkYSma87Q6X45CO99RhMtjVcVk1/Hu84YdecfzDVg8gf+sH3bO+B/9wZxhef6Ei0EZkbB0tbKl
	SfKtLgNs9I42lBGPTUgFNokkbL2caoqJeZj8qlPb39uRRjo2I=
X-Received: by 2002:a05:620a:6607:b0:93f:2c95:658c with SMTP id af79cd13be357-949ba99c7cemr7182586385a.14.1796217980550;
        Wed, 02 Dec 2026 05:26:20 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:20 -0800 (PST)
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
Subject: [PATCH 13/19] sandbox: do not follow symbolic links when saving changed files
Date: Wed,  2 Dec 2026 08:25:42 -0500
Message-ID: <20261202132549.117317-13-stephen.smalley.work@gmail.com>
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

Do not follow symbolic links when saving changed files.

Reference: ANT-2026-RAW8PF0H
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 41 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index 6120f6ef..cb954d97 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -89,6 +89,8 @@ def copyfile(file, srcdir, dest):
     # Only copy what is below srcdir: compare whole path components.
     srcdir = srcdir.rstrip("/")
     if file.startswith(srcdir + "/"):
+        # open_nofollow() accepts no symbolic link in the path of the copy
+        dest = os.path.realpath(dest)
         dname = os.path.dirname(file)
         bname = os.path.basename(file)
         subdirs = [name for name in dname[len(srcdir):].split("/") if name]
@@ -190,6 +192,21 @@ def create_file(path):
     return open(path, "x")
 
 
+def open_nofollow(path, flags):
+    names = [name for name in path.split("/") if name]
+    dirfd = os.open("/", os.O_PATH | os.O_DIRECTORY)
+    try:
+        for name in names[:-1]:
+            fd = os.open(name, os.O_PATH | os.O_DIRECTORY | os.O_NOFOLLOW,
+                         dir_fd=dirfd)
+            os.close(dirfd)
+            dirfd = fd
+        return os.open(names[-1], flags | os.O_NOFOLLOW | os.O_NONBLOCK, 0o600,
+                       dir_fd=dirfd)
+    finally:
+        os.close(dirfd)
+
+
 def savefile(new, orig, X_ind):
     copy = False
     if X_ind:
@@ -211,7 +228,17 @@ def savefile(new, orig, X_ind):
         if re.match(_("[yY]"), ans):
             copy = True
     if copy:
-        shutil.copy2(new, orig)
+        # new is a descriptor of the regular file that open_nofollow() found
+        with open(open_nofollow(orig, os.O_WRONLY | os.O_CREAT), "wb") as dst, \
+                open(new, "rb", closefd=False) as src:
+            if not stat.S_ISREG(os.fstat(dst.fileno()).st_mode):
+                raise OSError(_("not a regular file"))
+            st = os.fstat(new)
+            dst.truncate(0)
+            shutil.copyfileobj(src, dst)
+            dst.flush()
+            os.fchmod(dst.fileno(), stat.S_IMODE(st.st_mode))
+            os.utime(dst.fileno(), ns=(st.st_atime_ns, st.st_mtime_ns))
 
 
 def reserve(level):
@@ -594,8 +621,16 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                 if i not in SAVE_FILES:
                     continue
                 (dest, mtime) = SAVE_FILES[i]
-                if os.path.getmtime(dest) > mtime:
-                    savefile(dest, i, self.__options.X_ind)
+                try:
+                    fd = open_nofollow(dest, os.O_RDONLY)
+                    try:
+                        st = os.fstat(fd)
+                        if stat.S_ISREG(st.st_mode) and st.st_mtime > mtime:
+                            savefile(fd, i, self.__options.X_ind)
+                    finally:
+                        os.close(fd)
+                except OSError as e:
+                    sys.stderr.write(_("Could not save changes to '%s': %s\n") % (i, e))
 
             if self.__homedir and not self.__options.homedir:
                 if self.__options.shred:
-- 
2.56.1

