Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660224;
	b=J7oFH7znQypW5nJ2ZMQKNdu5zJTh+KY6TAIyNkqvuDRqjEny+hXEITstmOWY1+KRmsu9
	 QIxSrT5tLfyClrGt7iIOCZd82KybhkXOu0qqOYVgOSPBMeYZFeE4mp/3DU+HB21g9tS/T
	 Uq6vDoPWySEOdugAPPFDjqYoPPhcCz9ps56Lf583kjnDBoedRfmaIc29n4ZaL4hnol8Zo
	 Fa1TAjiIslt1WsQuoIURtOyMLp122FgNqvyHiPChigYp7HERiL4ahms2rADpY4T8yna5T
	 cHyiLxQsYQB01G7jUB0++tlphiZI/1LyHLM1FV8qfLkiawKFHuU0eRSwf7x7+jC+5/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cLvt273Zb+8V8AHc/a0Kf9rPNDYkWjdwqPqULE5/DAk=;
	b=LIEEgeiiXtBHPYatxwU+obwZftNlmYh26KNN613tiJONwTU/rUnQSEzv/4/7D1I4vrXi
	 YIBCeE5gjEIMgD6io6TB0RGu2iPfYBW6MPcwTZxzyLk9quV7kkw7vniw8H6VuPyLrldym
	 Wcz714oDRiqrt0v8ukiBhsyiD69QUQV2C83DaxE/0uLcOiLfiy7pzfJJh/QTyTq6LQDM5
	 5r2TbTxD+zZA69mxODVXr2FFt3k9FfbnOGUuHlU0zAyZHKQv8GeYdSfhfoUirr/Nln/D3
	 glveFiz8e00mpTV435hpV8DlwjLRzJSK1YCU5Zh6WdeorRQfhxgDhEBliAWTb908CcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X04Joh8w;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD7B606A683
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD7B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X04Joh8w
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9248b332c86so72294536d6.2
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660223; x=1799265023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLvt273Zb+8V8AHc/a0Kf9rPNDYkWjdwqPqULE5/DAk=;
        b=X04Joh8wJ8ohn9pH6/8tZmMFSwgvQHLirlHHXZ7kbsXi4m55ZzIFeQd8iYAj0zTwth
         uycmFqIZXsTdCYHkfJHlTRdYon/n2rpoUfmAfo+q44Z1En+n4skFSnaN9Ok4XCyMmSjj
         i++ghztaz1G7ohtLdQfNQA/KJwcquWQVoNv3bNpkSKNZSNkyPw/OC/d9NiQxqrnhqnb/
         1pxbT/QZuPsM28yjkZrQDeavYBVXXMTdGYJFzadcu7Aoy4KWWDhnhRSUNSnnXbyIyRFD
         WZJkDBCxiuGkZofyZtSGNV5Hi6T0tbhZRXZ9HaXx8YYlz/fGL511zTTnrEJzeXgpbBcG
         z9Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660223; x=1799265023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLvt273Zb+8V8AHc/a0Kf9rPNDYkWjdwqPqULE5/DAk=;
        b=l70jVGXYbfxbGy8g1zBqfZLBllQQNzcqIIzeqGiPknIngPajXNtIBUD07IZsHYFwKk
         wK7D9LUBSzf4V568n6kXbHQpzmiS8AbDfvCS63fw+2o2X8ZcJoXw9iJS8eDjWa+Mh5ja
         2ZjqM6pp0aX2navwAOkKJlY84vAzrNdQLwCprbZanwoyoNl6nNrrL8H008TOhqSBtGR4
         WHsS/HqlgwbbKy/3ufT3awZzAxLlP+0ER1IcmHWmoHb/uyzsjI+0iMqOmij0neMGNIIc
         PqTicMh2gTFsPcv7HK4nOdzPhud0yLZ53iJyYk1vVk3yiSGEi9ucfo2D787/QEaRYhl6
         XjZw==
X-Gm-Message-State: AB4q+uHfgqsnOsITWAAATsNCYS09F9HEhxIzSeWfzxPVk3O4R7QBbGI6
	OJy5g887CjCFLYKEdWsC/0Ij+Gc1OuogDofzjhv/lWlM9JuWsMHCU2vx15g7VAv/
X-Gm-Gg: AZFdTZcK3jsWZhTgxQM503VJC2YP3u9Q8CVANGN/9nOB+UoLERVGrwZwfMT15ZO123t
	vI0UXqDN9yPEFcXwlsqSC5TXdF2jLEiTJ4GdNhQ7i0t9L9gGM3JSTtoFsH2MOlB6py49q3nlvkZ
	v2ojHtcWRHEVRhAt6AkyoDFkxPBI+8B32nE6V9vyGxIjT/ecuFDQ70BCva8r+EW307bjQQdCfp+
	1pMBnX4U2mXkczMRJC6fJMkw4C/0BYtZyBYbUMbsPV1/unA/ZGaC+nMPKG86+oOTDLbmriWLf9+
	De2evOSH7Ym+VwJXuXfXZviWMXob5IJsCx/txqeX2Iz8iUIZ44kJ1EMJvEi+pSTJE2cnSmCUagd
	haeaTkssdoZ9qVPaHOPXhP8A1wK9u3HNXvF9Lr6xPQ9hE09FCRSwnduCGrgPtqULWcU5Y+WOcCp
	6gpU3gSqW8FJ0nFHKkCn2+xiBU0vxXoEGPxrvsvrx9sMicSWV7G+n4kFurUxGuyu1ZEuYPC+3Xn
	pycMYjL+IapYizpkiBivdelRJSGehRKpBfdheNC28QRRhU0O81p4O2iHy+bEN/Gltb9pmBJ8ojP
	2IUlQQI43YeSl9CLSsPNzhHLLywvJSIysuttc+imynf40ZgZJFvw87XIm4uu/miG0R7+ReqD1YU
	PEduGN4nI6W4rytTCnYXq/GHM5ONq7GFuAHsToxeF0Zu6/XH4zetYKQZr/rYkpIOPFzJRgKN6LM
	MF/DvIKsUOyPqDqlJO2nxpkEd/uOr8lsZ7J8ctJrA/WWm1yN3QcpbvkRR0cXaZmfXxwZkd
X-Received: by 2002:a05:6214:3117:b0:924:3ced:f3b5 with SMTP id 6a1803df08f44-9249fb6d516mr484590716d6.8.1798660222511;
        Wed, 30 Dec 2026 11:50:22 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 02/37] libselinux/utils: link sefcontext_compile with libselinux.a only
Date: Wed, 30 Dec 2026 14:47:32 -0500
Message-ID: <20261230194807.4107545-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

sefcontext_compile uses functions of libselinux that the shared library
does not export.  Commit e88914849490 ("libselinux:  build
sefcontext_compile with static libselinux") therefore added
libselinux.a to its link line, but after the -lselinux that every
utility gets.  Since then the program has been linked with both: the
exported functions that sefcontext_compile.c calls itself come from
libselinux.so, everything else from the archive, and the objects taken
from the archive define much of the library a second time.

Two copies of the library in one process are not independent.  They
share selinux_mnt, the one variable that libselinux.so exports, and
the shared library calls the program's copy of an exported function
unless it was built to bind such calls itself; but each copy has its
own static data and runs its own constructor and destructor.  That is
how a change to what selinux_mnt may point to made sefcontext_compile
abort at exit in 3.12.2.

Give sefcontext_compile the archive in place of -lselinux.  It no
longer needs libselinux.so:

  $ readelf -d libselinux/utils/sefcontext_compile | grep NEEDED
   0x0000000000000001 (NEEDED)  Shared library: [libsepol.so.2]
   0x0000000000000001 (NEEDED)  Shared library: [libpcre2-8.so.0]
   0x0000000000000001 (NEEDED)  Shared library: [libc.so.6]

The other utilities are linked as before.

Fixes: e88914849490 ("libselinux:  build sefcontext_compile with static libselinux")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/utils/Makefile | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/libselinux/utils/Makefile b/libselinux/utils/Makefile
index ddbd24452f84..2799c0c0915b 100644
--- a/libselinux/utils/Makefile
+++ b/libselinux/utils/Makefile
@@ -45,7 +45,13 @@ endif
 
 override CFLAGS += -I../include -D_GNU_SOURCE $(DISABLE_FLAGS) $(PCRE_CFLAGS)
 override LDFLAGS += -L../src
-override LDLIBS += -lselinux $(FTS_LDLIBS)
+override LDLIBS += $(LIBSELINUX_LDLIBS) $(FTS_LDLIBS)
+
+# sefcontext_compile uses functions that libselinux.so does not export, so it
+# is linked with libselinux.a, and with that alone: a program linked with both
+# has two copies of the library, which share selinux_mnt and little else.
+LIBSELINUX_LDLIBS = -lselinux
+sefcontext_compile: LIBSELINUX_LDLIBS = ../src/libselinux.a -lsepol
 
 ifeq ($(ANDROID_HOST),y)
 TARGETS=sefcontext_compile
@@ -53,8 +59,6 @@ else
 TARGETS=$(patsubst %.c,%,$(sort $(wildcard *.c)))
 endif
 
-sefcontext_compile: LDLIBS += ../src/libselinux.a -lsepol
-
 PCRE_USERS = matchpathcon sefcontext_compile selabel_compare \
 	selabel_digest selabel_get_digests_all_partial_matches \
 	selabel_lookup selabel_lookup_best_match \
-- 
2.56.1

