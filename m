Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217978;
	b=0xHBhd78AcAQvSV4YirzEbQVLmGrcILwFNajrauMnVm/well/6H9wstFZgskqnFMQRKg
	 EUod4hsTH/PEJpEqfPNfZ9S1AwxE9YITc7PCqUtYKdkudMEGGZQfD0AqGSXwbd0mn5s8Q
	 aoMCfRkXLHs3EdkrRkJ82m8WnxSZSt/vBxBDv0miQI6QIhnd+Q+xS5LnC0M/uBVEPzcWA
	 ZcMFbzDmQF5qPhgVTG7QcUJ6hWUbE3uaanHDE+ku0NNtlTIeNWGhuGuKsimJ7nOshvFzS
	 eP9ApeB/82pCkudZWC7IfH+pc+wh7ZvCIH4uiGv7q1h5nQyu6BhDFtSwx0h3b3r6/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bgDDBbTygRpgl1rB4iA5Z4myxceijLscLFq8jGGJAm8=;
	b=iVpM71eLgEwmuFWAtKda01Bg2fXg9x1IYB+lobijXPndTnby8zKcaJipU4bbdstAkFSZ
	 oV2VkYT2dUBh6p00LZNXlStsIBg+iwcGQ/IAnezicg7dejYMc698MojHNlbz2GGeZNOIu
	 Onsm+g5V3tYVtrELimPSiLL9vKqXweDsPIf4R3VAp6ML9GJTWTzowvfqa7V2Twsq50vBf
	 NsPbZZc4rPuIUJ6P12sBsIn6eHJqX4rDFmTMz2xHohneh6eQDsKQasR1EIgBs3JH04+r6
	 UoXzS30dVJsHa+TVd2Qul3tlFBlw/3BarPX+chKS6aY5MMpFfgE2N6bJKJGGriCDE7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zdk3piTa;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B9A606A327
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B9A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zdk3piTa
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94a08e4f95eso616201885a.1
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217977; x=1796822777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgDDBbTygRpgl1rB4iA5Z4myxceijLscLFq8jGGJAm8=;
        b=Zdk3piTasWSGqi752NCMHdU31drS0MnVmk69+FgiUHVSb6+/K/187OsNVEmfh/qP+K
         HZUDHmcXJztusuRdriCzY7sikWtIzyrIcCbeR0jPl3Y6vcZbt2UL06n86XKf/9sS6we0
         t/xMKJNwUxZRbBUS6NkxqEA7NVCmosBh6V3IOUfUZKqmg2hNBuNxuAJaZdnqHyhZUJuH
         v1/KO1l6uWZPWi5wqCaGZW6jXZm9sr/Q33QH6TY33kurMKBZ4Y+pzp6uwtJqXqTPpVbo
         LhdyopzKShSrXsmNvoJkrfgXLCscJGlBvhGUT+sZPlSujqG5FIN2w4y/NcLlOrpPd2M/
         MMVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217977; x=1796822777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bgDDBbTygRpgl1rB4iA5Z4myxceijLscLFq8jGGJAm8=;
        b=kJqli8sqG3tmxPbp6Sz0m8Wxso313ynSoR9s1PRT7qsDL7G6f7BnLNdWhiIUC/kHza
         pQSV66hv18Jmst341B4pqdaKbRA7doA5yZbppY4lz9LnEUZV2JYYA0revyW/DTIc0TnZ
         foKip1TSiFSFgRD9wFlXuIfBnzltOVyfvYXZs+5apTNPAmLm/s7eXRuLdSlFBIOOg6Jz
         hGl2bVek415J96JK8FRch3anxA5zLNbLqR+1FhSDu6yJGNIb4nb59tMyBW8NpnETw9zD
         odz/jWHlM/u6Ow2V0+DaXCluwfKjmbJc08GXGHfDxjX6M3nqOh8nwchNE6dc6ZL5iuSe
         1VPw==
X-Gm-Message-State: APuU4Z8fmXv3SDBACcypYl6k2NfiVksTQAc6oGWaF8R/ySqT5iRvm7JP
	2YHA9McbZYAeNoVfXQNIEJr7XmdOPWaH66bXQy6bvl1P2NJdNdOxKc77LDcC9lu0
X-Gm-Gg: AZFdTZdcrG+dR+Wi/o72TBGv4ks8/cFyzbMry0lM9MrFIvw0vNJByLkdi7yJ74Em9xO
	ZkstjQowdr1ccatETR9GpOUQcCrdvjeYArHaSTdJtLAcJ4aqMA6VYDTLEG4eTorgt4cuH6v6vpC
	U3XcMQ4py4haJTZSHB12m0iG5mgyUCHoeCeK2p0WKfHt7hJBH5bn6oVden6bq0ZiRxts6EuDgsH
	QmNPnQ2vslHpG+5uk0CaLJ0HJuGWYfWYeU8yKjaBw/+xw8YqUIDkD273haFpwXu5zUiK0hvNPuh
	u/1QICj3nWIFqothCWvRJte1spVo2Ej6Oack350iaTAtCiWy5wQm+kh0LW9LH9K7kQ7rEh+QB67
	Bq/kh4d4hbjDfxPIBha+ewqczLytb4H125t2g5T0dWKDw9AKyj1zfS4fCrIIkic5ry4RhUpSlpJ
	Wn+BI4HH23LnXrIMrtUgvHFM1gVqe83WMZU4jWGr3PIjG8g+sXo2iU5G34V17R2XJzNQzqkhjig
	M29xKCFEDUG3t+DDfJPZu3scBhg7BLPVHp0KtANBQYH2y1tyJNwKB25t068x/7109zuLM7ryPTN
	eNWmMYp8aLA+96yj61KPHk/OWqFpwSqKVgKWFahS4oOaukINVTC8td6IPXJIYnWZWZVwWLl1kzi
	vGy05NqT1mFU7GrKm+CtFBN2cXecZI6XSNRBAKJbenBPh3tdRDRlHxv7EUYib3zo++LeYrox5v+
	f+eR3oJvSdeisJSiontNEvHB8tCeS4Yj6pJSjg5eeWi8sdMg==
X-Received: by 2002:a05:620a:2b85:b0:93e:722b:1f79 with SMTP id af79cd13be357-949bab1bf5amr7045608985a.53.1796217977226;
        Wed, 02 Dec 2026 05:26:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:16 -0800 (PST)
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
Subject: [PATCH 07/19] sandbox: do not follow symlinks when copying files into the sandbox
Date: Wed,  2 Dec 2026 08:25:36 -0500
Message-ID: <20261202132549.117317-7-stephen.smalley.work@gmail.com>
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

Do not follow symlinks when copying files into the sandbox.

Reference: ANT-2026-I2JZURRB
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 65 +++++++++++++++++++++++++++++++++++++------------
 1 file changed, 49 insertions(+), 16 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index cfcc0b61..e3cc054a 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -88,25 +88,58 @@ def copyfile(file, srcdir, dest):
     if file.startswith(srcdir):
         dname = os.path.dirname(file)
         bname = os.path.basename(file)
-        if dname == srcdir:
-            dest = dest + "/" + bname
-        else:
-            newdir = dest + dname[len(srcdir):]
-            if not os.path.exists(newdir):
-                os.makedirs(newdir)
-            dest = newdir + "/" + bname
-
-        try:
-            if os.path.isdir(file):
-                shutil.copytree(file, dest)
+        subdirs = [name for name in dname[len(srcdir):].split("/") if name]
+        nofollow = os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW
+
+        # With -H or -T, dest was writable for the programs of earlier
+        # sandboxes and any name in it may by now be a symlink that leads
+        # out of it.  Reach the copy through directory file descriptors,
+        # never following a symlink below dest, and create it anew rather
+        # than write to what already has its name.
+        def copy(src, name, dirfd):
+            if os.path.isdir(src):
+                os.mkdir(name, 0o700, dir_fd=dirfd)
+                fd = os.open(name, nofollow, dir_fd=dirfd)
+                try:
+                    for entry in os.listdir(src):
+                        copy(src + "/" + entry, entry, fd)
+                    shutil.copystat(src, "/proc/self/fd/%d" % fd)
+                finally:
+                    os.close(fd)
             else:
-                shutil.copy2(file, dest)
+                st = os.stat(src)
+                try:
+                    if os.path.samestat(st, os.stat(name, dir_fd=dirfd,
+                                                    follow_symlinks=False)):
+                        raise shutil.SameFileError(
+                            "%r and %r are the same file" % (src, name))
+                    os.unlink(name, dir_fd=dirfd)
+                except FileNotFoundError:
+                    pass
+                fd = os.open(name, os.O_WRONLY | os.O_CREAT | os.O_EXCL,
+                             0o600, dir_fd=dirfd)
+                try:
+                    shutil.copy2(src, "/proc/self/fd/%d" % fd)
+                finally:
+                    os.close(fd)
 
-        except shutil.Error as elist:
-            for e in elist.message:
-                sys.stderr.write(e[2])
+        dirfd = os.open(dest, os.O_RDONLY | os.O_DIRECTORY)
+        try:
+            for name in subdirs:
+                try:
+                    os.mkdir(name, dir_fd=dirfd)
+                except FileExistsError:
+                    pass
+                fd = os.open(name, nofollow, dir_fd=dirfd)
+                os.close(dirfd)
+                dirfd = fd
+            dest = "/".join([dest] + subdirs + [bname])
+            copy(file, bname, dirfd)
+            mtime = os.stat(bname, dir_fd=dirfd, follow_symlinks=False).st_mtime
+        finally:
+            os.close(dirfd)
 
-        SAVE_FILES[file] = (dest, os.path.getmtime(dest))
+        SAVE_FILES[file] = (dest, mtime)
 
 
 def savefile(new, orig, X_ind):
-- 
2.56.1

