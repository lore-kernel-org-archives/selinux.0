Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492061;
	b=OUerVzR4Z2XwcgMvDNACLbiGaFCjedsJoLb5gdv+WgBIZOuOL/51YvBdpSgK7dilWWZb
	 occDJh02BgsX1aQLM+Hon5Z7dLWDnpP/5+DZZN+eczoAH7P/EX3xxPZM4owQ/X11H88Ce
	 gGTh9ySVOlYe2EdBml2mCUgwhnMN5yU7d8Dpq3PbXDM/t8kj9mY3i5Lp4iUyDIleXvt/8
	 XOX+7DNtIpVzfFdoThlpOmLCH0/+peSlcBQlnb6TpKT1m9B4Dtb7hzI+b/wUmib7iwFwO
	 jzhdWk/1CWMta2xiF6R9E6/l6ZBfw+QXnN7pbEr8I61E7rh5Z3vkosTv2xo8h4g43kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4s4heqhbTg8LXjJujEs1eCmjRFoACcT99S5jUErDYbE=;
	b=r6Lgz2Ph6Iqh5Rf3vRhQ9DwdYDGOMrVLn+lsGNCDsB6ntXjqPW4Tp4eGUxcE4fo/CBeF
	 3Y3HmZXpThaCzV3Vw+O9H/H6HMkrwOQSKhJ5mzYtX6HPFKqmlUcmT5FbpSp6e5oV3jE1B
	 An31YobilPN0Cj0uAn8GmzHrWCzgin9z5N0g0+1p5mrcLO30xncZ3y7QQrgqvr+BsX28g
	 JoHlTwjHYOPAAl6dydu4zanwnq/nFN+70HcY8kJ3+rQpH2Ieci+0rwbcaHAIexpculUYS
	 60+LmEIlIFSLYKEticiYanlsik4jlfNphCCp2s3qz0JYWdHYdapKrDuH/MhKslpLyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBqBxAIv;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E37606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E37606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBqBxAIv
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-954564905e3so687937185a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492060; x=1799096860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4s4heqhbTg8LXjJujEs1eCmjRFoACcT99S5jUErDYbE=;
        b=eBqBxAIvMYcdEELwzzvOQKAtKiN/r3modE4UUhFHGckwT8IjkgJFV2iXrreITQrV4Z
         eN0izVn14Qjjx/PwjpXZIJKkSBCwph5CrLob2t7iMqeBCRGR1C14YTat4fsBf0yzYKSb
         gmqA8PO7oofk4P9O9dPwcZxMFanlyCz8Vk+YuCFRQb+Oh4sTGIQi1epxb4zzn3jgXnuz
         xP4ttYTsewqQlNdpqxtRDf5TzSlM9XepXWdvA/yn+Kozs1ALdPZ6sbVYIX7T16bZK8NL
         QVqmUkfiifCkSKARmJM45r9ZQCQaZ6ia5abqciVndCXzOBhOkzjC/HKjsvJqTbBvbiuD
         AWJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492060; x=1799096860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4s4heqhbTg8LXjJujEs1eCmjRFoACcT99S5jUErDYbE=;
        b=EFvQEMjJpGSmwhwoWPMX9CB8NEw+oYKTc870gDxPb/0mD4kziI47JPRqDawz9y5bkb
         kMo05VR9/mzjdhsN6WsFEMqKnqi4vPvLfWJ5GXXqR36vZPpSsaqFq3cPdyRXmGJeY6Ck
         c5jdUSi+etiKVCXyR3rljQUHLv9UTrtgZDdiye/X5isernASghShJvZS1TPnes8xlIdc
         NQjQGbpiUSdMG/EGL6YC24t7X5Sjh3QDSXwUcn5e+LpgD3t5g1f5/a+7vEHjAHJyLTJm
         jMB3hJDx7SvA8XBpzmOsIGGJj+11JiWIA68JWKgEqPH4NfvQsY7K/dxswTCugenKgW13
         8THQ==
X-Gm-Message-State: AB4q+uGMHtlo71p2CsE6OB0vAeQUYqiwm8yIyV1U6iwENRSeZr3rQBWA
	Kj43ntNIusqXpdt1vAVqfOlvTvfMWiRwxwG0eSYFHmYMUIi+tomTQuG6M7vXDyOH
X-Gm-Gg: AZFdTZdlh0Vh+SpAw4hORUx87PdXVKDELsmC90JH2qTA1GW3Zu49n5qBFPznMHyUqTa
	nKVF6T79Ev86Tp2xRW8vn60Ht1MlxoiHU3yCHRNtN1mQUH4I5NjAxHkdNBnnGzEn3GHk375Hmxb
	KsyP2852XRSXf6+mR9ReRZFd03VFRZlM1ja2AGquINiosPjxluBTkZfsq7TIdNtUXYkPIZ79H+o
	tLu6tQ8a3ntRlZOyPcFbuBKaN3OCGkhEaFAxtbtNpYPmp9Dz5w1Rkr7H5MSi9pYwEtYgQtr/CEz
	TNyGIlmqaDeAm74bi2i/zVAR8EYVJsJzu2ULDRyEvykZqW+4NMZQmPQSTqYH6vt+c+eU/sciUEg
	c5IvYTAIe9NdJo6cWWLcRBkui9233sAo/PD4C9lV8QyFL0t6YazVkxK2Ep5Gj6kPAdLF4eFsweJ
	+Hwj5irzJeKmX4dEgNQgQsBcwGdoiKwilYrRQoZ42w58ARhHB9iMt9LqXcKPkEPPtX7BsAh8nhJ
	qGECXodiF/XnXmg61SwoFOEWBKc7qKwfhfJ9KviGADKgj8nVn+onslc2Y1egwq5mFzQgyFU8yOa
	ZtRRFiEyqI5ou+znqqU0ifMmm9Gjr29H+rPRBWwrgwk9ZZEG+FvAqcs+PReo1MSBlnWGceyb6xM
	vOEzsoyYBPSDXPGC1sHmCW/y3syasPkmztRd2At7EH7RUNqlumHvTWuCssAWJvcPdlLEAEw6Y10
	NXI2erHrTPsWzxIvaKB9U92KEKYBfDhdM+BO2ikcqBlbxkyF+tl5ct+hDJOaK9nrHwIYsnug==
X-Received: by 2002:a05:620a:448f:b0:93e:746e:235c with SMTP id af79cd13be357-9562b3666dcmr3620818785a.15.1798492060305;
        Mon, 28 Dec 2026 13:07:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 052/423] libselinux: say how the exclude list of selinux_restorecon is matched
Date: Mon, 28 Dec 2026 16:00:03 -0500
Message-ID: <20261228210648.3758819-52-stephen.smalley.work@gmail.com>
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

The directories of selinux_restorecon_set_exclude_list(3) are compared
as strings with the pathnames that are relabeled.  With
SELINUX_RESTORECON_REALPATH those are canonical, and a directory that
is listed by another name, e.g. through a symbolic link, is relabeled
all the same.  setfiles, restorecon and restorecon_xattr add the
canonical names themselves; tell the other callers that they have to.

Reference: ANT-2026-266CFNBX
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/selinux_restorecon_set_exclude_list.3 | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/libselinux/man/man3/selinux_restorecon_set_exclude_list.3 b/libselinux/man/man3/selinux_restorecon_set_exclude_list.3
index 373deecf83df..24b9fa0f6108 100644
--- a/libselinux/man/man3/selinux_restorecon_set_exclude_list.3
+++ b/libselinux/man/man3/selinux_restorecon_set_exclude_list.3
@@ -19,6 +19,13 @@ a pointer containing a
 terminated list of one or more directories that are not to be relabeled in
 .IR exclude_list .
 .sp
+The names are compared as strings with the pathnames that are relabeled.
+With the
+.B SELINUX_RESTORECON_REALPATH
+flag these are canonical pathnames, so a directory is only excluded when it
+is listed by its canonical name, as returned by
+.BR realpath (3).
+.sp
 .BR selinux_restorecon_set_exclude_list ()
 must be called prior to
 .BR selinux_restorecon (3).
-- 
2.56.1

