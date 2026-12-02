Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217984;
	b=kbJIFT4n5cCVNLkIpUObLmL3zLDD42zUTim62SHgdLiyHs4MLBCMKMhTofzeejO0G6LP
	 5teT+ecqrCKqkLW3d1/4zRrXsdcfluXz/U2IFwJW3oxxnJZip1UYgpiBcFGswWLk31j73
	 f/c7P7JvIUz9fwEbQpJK1QFLR72KjD0A+V2LFfiUTjXe5fBjWi1w2li2clinIiZceEh9C
	 64lr1PDRllZvJ3pGcITPNAICOBWELyghfUsUssmZOG0eZgTE6MJMTFltAL08CSc/8mF1K
	 Y387SxTmvGG31zbFx2s5sYbnc1RsJTqx137qJy9SsCNLpCQUOaHA0kO9LjowKU6msNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ZlSQSoORTPJHvR4pvdRvV+KEIpIEsg59EaHJmgF2VA=;
	b=kCnmsO/IP+rqHaA2UsaJhRK05oh1GHxZ8rfsOv6iz6odR3tqcydgybJdQgl0hSooaxTE
	 v+CHaxlmSBqopDfbKqYMFGiWLzgsZpbzFz9eROVE04ZbIOHg0qUOBUCz/CqzU5xwM+9SY
	 w1ZDH6SWGVzAnrS7HpLRQFIicHfPQ4CNqw0sV8ALc2H2BSxzx4iGZm3qPElTAbgLrBnC+
	 iqWQVNO1Ulei0mTAi2v0fHkP9t08WKarR2xt87AgHUwAogBRn6SUVwHpRvNKzuzgIyugn
	 VBcb4tkMz6+oexXMQhUhZADrnes9ydcIGME3fg0UzoGOdOTxZQPfeSSxcWTmIwvjv9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ46+fGa;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0794A606A323
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0794A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ46+fGa
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949dcf80821so931150885a.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217983; x=1796822783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZlSQSoORTPJHvR4pvdRvV+KEIpIEsg59EaHJmgF2VA=;
        b=CJ46+fGarfZ+siY2Sv/E0fR2r+r+ATyk4nAHgY1QwwpFdDbUu2B/j28CHEWyihFVOE
         q8iBvrZG2W04XGdIlg4sUkDZ0IgPV4AapkzbZnDphK/Z5LC7gJQICcnfoRO4rdKtaSoD
         tIwtT3uTWmHHnXRPukNOJPoAs1r5z3qZqI1hFg4TV2WZtA8digNZlmTcyvbthodPYWb9
         bMGnf70S6S/lBIvAGm9ySPJAwDR8a77BtSGb1zQLXO9u9jpv8UTOHE8KZBdTvHj+X/Dj
         fQy9Fk00Mu7+RcQbW7mLbI4u9+ltPdM6vA1u/6oM1tG0NvWG3Y+u/nirW7RQ2yDz9sW/
         rv/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217983; x=1796822783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ZlSQSoORTPJHvR4pvdRvV+KEIpIEsg59EaHJmgF2VA=;
        b=2H9Av7Eiz21txvhMpSg8SvGL3BsTLU/eq6AMt73nt6WZ/4ndVtfIRLktt3IUH0OCDD
         PfWEdSbpPVTdhO6jDHDX2O7vuYGaj4s3rN71HOJrhhSmFrfmob6NFdHaNhWfLHCNDwPH
         2KhDdQljCxw3a7RBeOCj1lsPPUrtWJyCc+V2XAtF6iDJXxQkw21FL/0T57CpwEIuzgbc
         DjuZyC3c5ovojTIFVdNcWT2o5pQwj3DMvOGYpB7+v/pkfLvWz84jYKXrejUvrwQCZ8NU
         PNidbd+4fnB5X+ti87QHgGMtnCA3l4jbw30b4lxIZ1NBMYakriwqJGezg+J+df3u9a1w
         vLoQ==
X-Gm-Message-State: APuU4Z9I+9MLFJ3U8c1aQE+ODMOgL/hAs7a1xUsN/Mivk5X5xEj6uToJ
	Du8eOQkzrjCAGGVPUHyKlr1rjixmC0eAS05brPzImDnj9U/qhwafTSD6k7T6JrA0
X-Gm-Gg: AZFdTZdi6i8GbdC00cX+1p9V6fh8Rk2RIbx0BwB0p+3UgavJltYt420gfwUpautS1fb
	jbnigJcA4BOAIZiy7Of2xUlLf7+HAQJWfnkJRtnsJkTdAwILIXI6nkNfptntbhWyArk42ytdVXT
	EXnK+59D8LNCh+TzXIZ6UThjAZ938ySjbWNe+fUCGa3+JmC+lwjKwUtEpkmM1nRv9YCbxeYdvWw
	b9ekKIGfy1dirNjuSJHD+twjQe0rt4u3yEblJJY9Rr4COILbUHNo90JO33OtrdUJuX52L5Pc2oM
	bBbJfuytVz11n0GqQ6H769fDzhP8nHxwftcnEHt7RQsPXGsXNXBwktRrRSMY/4Auraxii4ss+Jn
	ETNS8ePcSIXWQ1mnLISFlixooyUh0dYiJbhQirtZ/kGbSmzcfY57qzlqW3Y+NMguqaX+TaHrIzq
	TPpSqfuyWT7qEaCXaToeV5Su40YDde+xQT3Cx+W192yhQlN7b+J3cyEl7jAvXI6pq3FV5RRpLdP
	3iO1nBOjf2UaXF/hpdZIP/0aA4vGdLw8JZ3f/jJq/FSKvqN3qlqQGA0rYC8gfT4OscxXwthAtPX
	N2NMMpvAq3A8UHeIJV3FyrdlBuUq/LoaqNLb52/Cfac7gEelpelzWlPEEnbtTaT3NsF80NT3/Z4
	tgQleqy5jf2fSCKseKZLcgo+Xx4i1FD85ee2+7QayEfuyfTgu2RoL6jEnjMCyi2VtFWeCjj6m4Y
	WwLBC7eenEI/OACuVUI/pOm26Vfh0Ra8e4niVnzfJgWe/TRw==
X-Received: by 2002:a05:620a:171f:b0:93f:1dbf:6cec with SMTP id af79cd13be357-949ba9f9892mr7029138485a.36.1796217982962;
        Wed, 02 Dec 2026 05:26:22 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:22 -0800 (PST)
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
Subject: [PATCH 17/19] sandbox: keep the level-reserving socket alive until sandbox exits
Date: Wed,  2 Dec 2026 08:25:46 -0500
Message-ID: <20261202132549.117317-17-stephen.smalley.work@gmail.com>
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

Keep the level-reserving socket alive until the sandbox exits.

Reference: ANT-2026-OZ2MEMCZ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index 1d775b6b..94fa91fa 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -248,6 +248,8 @@ def reserve(level):
     sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
     sock.bind("\0%s" % level)
     fcntl.fcntl(sock.fileno(), fcntl.F_SETFD, fcntl.FD_CLOEXEC)
+    # The level stays reserved only for as long as the socket is open
+    return sock
 
 
 def get_range():
@@ -267,7 +269,6 @@ def get_range():
 def gen_mcs():
     low, high = get_range()
 
-    level = None
     ctr = 0
     total = high - low
     total = (total * (total - 1)) / 2
@@ -283,12 +284,10 @@ def gen_mcs():
             i2 = tmp
         level = "s0:c%d,c%d" % (i1, i2)
         try:
-            reserve(level)
+            sock = reserve(level)
         except socket.error:
             continue
-        break
-    if level:
-        return level
+        return level, sock
     raise ValueError(_("Failed to find any unused category sets.  Consider a larger MCS range for this user."))
 
 
@@ -314,6 +313,7 @@ class Sandbox:
         self.__paths = []
         self.__mount = False
         self.__level = None
+        self.__reservation = None
         self.__homedir = None
         self.__tmpdir = None
         self.__runuserdir = None
@@ -542,7 +542,9 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
         if self.__options.level:
             level = self.__options.level
         else:
-            level = gen_mcs()
+            # Keep the socket open until sandbox exits, so that no
+            # other sandbox is given the same level in the meantime
+            level, self.__reservation = gen_mcs()
 
         con = selinux.getcon()[1].split(":")
         self.__execcon = "%s:%s:%s:%s" % (con[0], con[1], self.setype, level)
-- 
2.56.1

