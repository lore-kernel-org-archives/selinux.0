Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492177;
	b=Pn7wXhLB5+WIRbDZNk013IbAQHaEZSZwLFnV9VzWQIses69HkQntIN1fvI+2du/Kqe25
	 aWX5FtR9JP8RBP9o95vCLkf0OCuet11/muX8doaUL6UWCDiHH1KBNQn/hJwIP9/nKgNSf
	 1s6c6+EsYlo3lnJirhLTgDKK0GvhKHWMlRh3RPm0nqlTdkTro0qGdGv/pnriLNcUcZha3
	 QqnyapiX9hBsyRlQOMrh4R6Y247YuSKENtEbKMyfKqDI2Q4AmhAxGiPh8Y6VTh9dwN/8y
	 BdgOg+jAckSNNRz6b5tO0rq0+7QK6lIKiPQwvl0GSfI4At2j4H/oFtwiGJ9T9MtOydw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vTI1dLKnZDBoXNR3E0cHJfq0MfrWrTrpA5mtSa2/z5k=;
	b=lzgB3x5xptg/6gwaXIzjdg0S9yMv6x3bknlB7kkNa4ezdA5PqAlsguORNpX81FBa06ZF
	 fTHvErArPZCWOQROYbZb4e6frA3eZ7j4FFPKKSH6M36U+l/FQtZBD7ZAgQcoFz6ps7weH
	 oD0y1Ck4SEywIZUOGUkqigISwGnJ1EyoNAZNkSOn0MLhPF5LDkS55ApfI2epzEY1l9e66
	 bwqgqoxD5fxQNzSzT8dDc4KHn6lkRbbK5CqSG2q82wrtHoQsbvKfmOKp8VfF3sVmEI+Ki
	 mKefMOVSR/RkeoqUVX0L7Q5rSrnggvUp5MzcxNnC55koOj5QrhELJxY+gHWDHCUasKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oo95pKo1;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F820606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F820606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oo95pKo1
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952968a0784so615016585a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492176; x=1799096976; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vTI1dLKnZDBoXNR3E0cHJfq0MfrWrTrpA5mtSa2/z5k=;
        b=oo95pKo1Ib8/gQfOoKARl1sl6bE65tg0pE9hAPCkS6wG8q3wa00pqUAcUu02JPcJr3
         wtL0AhglpRBqtMLnJFZLeXF7wu0X8yYRwNUSlIYaOM0sm+XNy3TNNjDIcYwa0e9OOQHU
         eRJxThKGtMb6Kd+2vcx+O2jnLb0qnr1how3d0N3dQrv99YIxPRJqcANppoqlLxXCeNQq
         yRQTLIT3FEBy3Bk4ImHjemvlCF9m6cg06QoysSH4ByaANpHBess68MjMcPGXhEvYz9zN
         mr8QYn3hJlZdlCiENQ4p2Q4jgi9zHXwIfOKgMijDPlfgNgHKuZAfAuLgwMsn+bxIZo9B
         u2Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492176; x=1799096976;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vTI1dLKnZDBoXNR3E0cHJfq0MfrWrTrpA5mtSa2/z5k=;
        b=fASzBhc5bOL5h1IbQan/Y/j4rWU3pNbtA92tRK+IqZEv+dBi6sWxZPbXdZ4BvY5BeL
         +1qfACyhX+yZj4CAQnsCJralmICuwYrA3WnbVSuPQx4bv8Ug7eoJ0z2k76+SQeAuoJvW
         AkhrosY6nvB6muex/2Lutu0EjNJ0ClldpX4GMgWuQ8rFtp2hHbWASw8kTnUVybkkRycv
         Qr3yqhTdL0WBP/fMmh6B0pTlQnhdNVetYkqbVGIteT5ofy7uVG7o1g5bVmgdBydVwRfs
         Tt+CuYlSi1nCows8vib3KjmHHobdIeHcV/VwN5rM3Tu3AH6f+zvXeQwySYoJfDBD9ZWE
         EKPg==
X-Gm-Message-State: AB4q+uHeWq7pcwl17fF9tM4oXfJNYX4Ia2Gs2qe7nN8qPbtHEDALbt20
	r/ptNsVL+rJlx7TFf4LdXrX+aDYM8UWwMagoES0wERMupiWzOpWbTh7/ZFr5BPQj
X-Gm-Gg: AZFdTZcWkBPMOGae/k1xXd+V4LJ+aa+/1PINg8e9RVHJnFMChLu5OBsjYOlTmrsBAxN
	MBLQUdobWcT6OaBOvj5vSSJgDVqxwHoyy930ovxDcD8fAXvjrJY+bL6a8xYraOlrMNCi5pdQDH9
	ufZjq2UOAjxPmE1otD5jPsfyv4zkdI5LsKcrAUx0Dl33LZxHL6+u2T1nnLHSlyLweNwFx9mzVIx
	0dVs7Ebgfgxm21cSUDohM1sxrtLH8lOEwU5KX7z6JFojEZYKtFGrA4Nfd2Zft8hoYwb6NgRwdco
	z9cpa11G0IGyU2fn0xhwADJxt6t8W9UU+TK/NUpOpQ7POaxobMeUmWtJLVHte3RFOuqDmcIt+V3
	yp+qmsARTRWl0FHiPVVVCfJFabSZ8LNyZPzkXBNqnmTNKt/HtbG55Z+wHcXNV6Eq3SN5Duq+Dn1
	6nPgFsW8YfJdg0zRP+JqB3rqxRwkq3fdWXJaTEdG+BwG2TjSQPTFOMojU0CZYzqHe5x9I86gUsS
	6uQe3aDL9OqSqT4gsucjZET4m37h/tThB0AXOOxuOgC0/ttr+9tRVxERwcETO8G+JX6RM+vYOcX
	AaSnVKvmBWV8QKAcDCnMg/25xNmbbolVF+iDdB5dWwex6IqB/VJRuTLCAprgyn3piBRelIFPzzX
	tJyuzDCH7o/F691LG3DUTtTcV34bl7qDWnh8+18GfBucdbJlvkFPFTgwooqXgGcnqqmdX85E5QL
	XomrQa+zzBzMX52WIxnfcFpnjHNPh0pmA9s/aT0QE+kxIK6bSjuP3mPSADAR7PJ0y1CoW/I9TsQ
	IwKWXZNpadqLs3iwg==
X-Received: by 2002:a05:620a:31a8:b0:947:3673:f902 with SMTP id af79cd13be357-9562cca5859mr3537670385a.55.1798492175706;
        Mon, 28 Dec 2026 13:09:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:35 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 246/423] libselinux: document that the AVC does not check the contexts it logs
Date: Mon, 28 Dec 2026 16:03:17 -0500
Message-ID: <20261228210648.3758819-246-stephen.smalley.work@gmail.com>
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

avc_context_to_sid() takes any string for a context, and so does
selinux_check_access() for both of its contexts. The string is
translated to a raw context, and the raw context is put into the audit
message without escaping, with spaces and with what looks like other
fields of the message, also when the kernel has rejected it as a
context. The callers are expected to pass contexts that they got from
the kernel or that they do not mind in their audit messages, but no man
page said so.

Say it in avc_context_to_sid.3 and security_compute_av.3: that the raw
contexts are logged without escaping, that they need not be the bytes
that the caller passed, and that security_check_context(3) validates a
context and does not encode it for an audit field.

Reference: ANT-2026-OAFUS2E2
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/avc_context_to_sid.3  | 17 +++++++++++++++++
 libselinux/man/man3/security_compute_av.3 |  4 ++++
 2 files changed, 21 insertions(+)

diff --git a/libselinux/man/man3/avc_context_to_sid.3 b/libselinux/man/man3/avc_context_to_sid.3
index 4586b999322a..64637852f90a 100644
--- a/libselinux/man/man3/avc_context_to_sid.3
+++ b/libselinux/man/man3/avc_context_to_sid.3
@@ -24,6 +24,21 @@ returns a SID for the given
 .I context
 in the memory referenced by
 .IR sid .
+The context is translated to its raw form first, by
+.BR mcstransd (8)
+if that is running, and is not checked: the result gets a SID whether it is
+valid or not, also when the kernel has rejected it.
+.sp
+The AVC writes the raw context of a SID into its audit messages without
+escaping it. White space, control characters and text that reads as further
+fields of the message go into the message as they are, and the bytes need not
+be the ones that the caller passed, since the translation can change them.
+.BR security_check_context (3)
+tells whether the loaded policy accepts a context. It does not encode a
+context for an audit field, and a caller cannot encode one itself, as the
+access decisions are made for the same string. A caller that takes a context
+from a source that is not trusted has to reject, before it passes it on, any
+that it does not want in its audit messages as it is.
 
 .BR avc_sid_to_context ()
 returns a copy of the context represented by
@@ -70,4 +85,6 @@ Eamon Walsh <ewalsh@tycho.nsa.gov>
 .BR avc_add_callback (3),
 .BR getcon (3),
 .BR freecon (3),
+.BR security_check_context (3),
+.BR mcstransd (8),
 .BR selinux (8)
diff --git a/libselinux/man/man3/security_compute_av.3 b/libselinux/man/man3/security_compute_av.3
index d777f1c28281..bf255d93de50 100644
--- a/libselinux/man/man3/security_compute_av.3
+++ b/libselinux/man/man3/security_compute_av.3
@@ -165,6 +165,9 @@ translation.
 
 .BR selinux_check_access ()
 is used to check if the source context has the access permission for the specified class on the target context.
+The contexts are translated to their raw form, and the raw contexts are written into the audit message
+without escaping, also if they are not valid: see
+.BR avc_context_to_sid (3).
 
 .BR selinux_check_passwd_access ()
 is used to check for a permission in the
@@ -209,6 +212,7 @@ other than the class and permission mapping; see
 .BR string_to_av_perm (3),
 .BR selinux_set_callback (3),
 .BR selinux_set_mapping (3),
+.BR avc_context_to_sid (3),
 .BR getprevcon (3),
 .BR get_ordered_context_list (3),
 .BR selinux (8)
-- 
2.56.1

