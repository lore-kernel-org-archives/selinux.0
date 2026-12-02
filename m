Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217975;
	b=jZISxwmeB2Hb19yvWX+yt7d01DGhQglfdJmDpUD4HE8WLuv6C0ADu8C6N0IZZyvHtxy7
	 0KDjD2Rp85u/CGjuiH/2DokLVHv8j+1ih1Al8oRDr0AS+KqkmyquWzizuOpijelX04zv2
	 9VXnfstBV6LLk/UuhtdIerk8UqjR1tkb5YwiS5rx/g0zMSEjKbvglhY2E0oFBgCJQNPBo
	 N75KtsEDD0rSuNQ9lvwYR374SfMyIj+eY9uI+YlhsyqyzV8rlBSEmv923rv2Dw7mkmGim
	 bhdP0dwxqYtSRaSrRQoel4pfpF0Xykv4ucMPizmjIT+qJxaoa1vpWTKQygCEWMB8iEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Na5HNxUrbHfw2nZRU2EnvvwULgGQXCIbPZNpVK27Oh8=;
	b=2AIT/QHi8u8jxk4+3b7QcQiEZO4PrJhc+rSmgZIJmYmYib0hZqwdaoWZSAaX71DTA4pX
	 iBRPQpV7dhdFvXlYzvnmk5chM1s0BSFt9LXEwOVF6rWQ0F4JNz4qfbMsu/a4w1kXer8PJ
	 HJK6ptAwA9wexWFiVsDmGKfcTyYok9YnaD6aYXyl0XJt9BIOCYnhI00dZysvTAD9VIhm1
	 fRE3wJaIK1CHZO7DHIZ7OCOMTjSBL9w5U1kuFSexv2VuyX6oIjMUjLMfnOwHVe0+QqJFg
	 lDd+iJlsJDLyVlatWZtFUElQiHQSjacv/S0pHfiuvJAInC8DQ1uB+ee1ygCiqt/lDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/EBa7eh";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F7E606A325
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F7E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/EBa7eh
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93a40a9a01aso1598341985a.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217974; x=1796822774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Na5HNxUrbHfw2nZRU2EnvvwULgGQXCIbPZNpVK27Oh8=;
        b=e/EBa7ehSwWhHExcz3GwasXx0rGactjIXDMW/ydU2fcCFFo++u1wR6pPMwJtsvVShQ
         ITVg0VimI9An+n8GR8BbJwPrUmM2VB4pyipCjsGuFqrcc6RMROg1z44CikHpS9dxnwc+
         Hn7HjvNQFEqTW4LXl1LhAj7v8uLK1F/6JWfXUfDcqjGQQpncFtOr8n2zak2EbbUV2EkK
         K9GP3w8umw/6OqmiZG0WFwKxPjQ0RcxJsAny6XW4erSz7gaqzhtJ6R2ib9JSon5t2nJW
         LL+Y6Cieeya2BS+FlPMb+bgaUqhL5/FdjkRCuR24Ms4eUunN0HJk/YqqcI7x/NHe1DRJ
         MImQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217974; x=1796822774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Na5HNxUrbHfw2nZRU2EnvvwULgGQXCIbPZNpVK27Oh8=;
        b=oPc2rl2vsHJCqu7sI83zdvn/zRaXGklN4GwWcq0pgt4mPJdcqW0XZaGzwS+VN6JLxe
         LAc9tAkY528S6ai1uk03T9adGBO5RDxkgiFE6dnvMv8RlQh3bY4sQzmzH9DY5cCfwQL9
         oKzYyP3332La50Mlwir94nRhJovgs+W0VAtAuSwYV8fVOKn8XVhyU69oay9tDqNG4ZKz
         lC3GDv7wKP6df27G6hRFutC8Wpgl3ZtyJ7QQ9xB4e4nchkypmmfYNdjaE9x4XrXm8bL8
         xdWsNL4ytdmy7e0QSHF2RzL2mCMF2V9Qfmc59xhzi83DY2Er1tNeYRKiwZj3M81AaAtp
         8mjQ==
X-Gm-Message-State: APuU4Z/5wkIOQyUZk2K24DSq136P8wMZKGRWxNTVOMOSh1risirb8zGz
	PpEvyE+x1d8gkXY2tNTamx2mbBoOVaw9lwFThJCL/fFX9JvgcrMP1oUOMeCpzBX4
X-Gm-Gg: AZFdTZfvtgKr2Q2GQxiHZzhozFp1RVsj2GXsdEtBvInmA1snRhvNJXONcH9soL/Y4lU
	XH01a/fvUsQ1eTCEs1AGd7uxYAPua8MtyZaRFKJSbyzal+trP12vg8iiuEFybH6Vb8LGcF4QIM0
	GHDfzehNDzbDXCt4clcHk1XeXng66BbSF2rNqLQSOHcysX44wmsBcfFkE9Ev1My/kiUhh0u9cbI
	J2JCo6mlp3P8msF6NPtl1d9TJ9nqCrpKERMmv7/77juTum1ttJsA9D1xqKinR/BLlqZv9tscIwZ
	CRs9CcIBTCWWYlndIiw6w1G+EJra7ZcyGiuiN52X+VlSk8j3FRjlAVbMzc4ViiDBPrLzK/eUO5P
	oXmDn1vdlDQlKr93fCJUmCH6EnPeyqreyMld11Bki4W0zcx1qvTfVxYH/+53hy3kqvoNh0D0XVr
	/CZ8h9Nbl9oeh7HaR9B7mrMaQem9a9UbzbVo2itYIsTHrEFw8xqK3yLPQsA+Vab5vFy+VWjhzco
	Itq4VuZ6T9uEBcvilt7UKc7Vo/IeiMa1AhIeJ6u48JqybIn+BnwH3RmjFoCH48QPHsXlVg6ppkm
	dZ3aRsnxpOKIyqqoJnkRYjdQNlRTOk6oT+Qv3QKaFgzw1eKNtZNNUye59BZ+yca70JfO7iNBFQr
	1G+e6Nk/J+Mb54gLjdLyzDn+gvu7llDzgvkM4R6Rq0dYoPElRp0Ls4v3POEbZmznRzJBQg6Osy8
	+SxChc/GL4FTBSVoRqnoJdWAyy4GetadxhdNs00zlAgDILUw==
X-Received: by 2002:a05:620a:460d:b0:949:698f:8beb with SMTP id af79cd13be357-949ba8192cfmr7222571085a.5.1796217974299;
        Wed, 02 Dec 2026 05:26:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:14 -0800 (PST)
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
Subject: [PATCH 02/19] newrole: verify that the fd refers to a tty
Date: Wed,  2 Dec 2026 08:25:31 -0500
Message-ID: <20261202132549.117317-2-stephen.smalley.work@gmail.com>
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

Verify that the opened tty fd refers to an actual tty before acting on
it.

Reference: ANT-2026-HU8VQC8B
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/newrole/newrole.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index a1b5e582..fdf8ee1d 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -757,6 +757,12 @@ static int relabel_tty(const char *ttyn, const char *new_context,
 		fprintf(stderr, _("Error!  Could not open %s.\n"), ttyn);
 		return fd;
 	}
+
+	if (!isatty(STDIN_FILENO)) {
+		fprintf(stderr, _("Error!  %s has been hung up.\n"), ttyn);
+		close(fd);
+		return -1;
+	}
 	/* this craziness is to make sure we can't block on open and deadlock */
 	rc = fcntl(fd, F_SETFL, fcntl(fd, F_GETFL, 0) & ~O_NONBLOCK);
 	if (rc) {
@@ -829,6 +835,9 @@ static int restore_tty_label(int fd, const char *ttyn, const char *tty_context,
 	if (!new_tty_context)
 		goto skip_relabel;
 
+	if (!isatty(fd))
+		goto skip_relabel;
+
 	/* Verify that the tty still has the context set by newrole. */
 	if ((rc = fgetfilecon(fd, &chk_tty_context)) < 0) {
 		fprintf(stderr, "Could not fgetfilecon %s.\n", ttyn);
-- 
2.56.1

