Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796323455;
	b=1iTdkSX/PBdmProgfeDaF7drnnV1Jl5OtpM39vu3e6Shc/3uAi8jQsEn3YQgauWa5OxE
	 lTl0ZoIhRKOXh9bSpfKW+4BO+/noKIe5uQcC6SjAp86C8wbNkouRHnwH3MdSFi6AWUJVd
	 /Sa+ukpX/QGACCwyxg6k9+jSVtuBq+smPdRzcyi8zss/wmyLdcW/E3cS4I4wFi6MQy2fT
	 GdKdvOZXH7jXEeNdNwdoxz4EnAJtTj1OIQ2xm9P3chxZDMhDKyK5WscNmfUWIa4FlpkS7
	 1axT60SyV1aLGyZH7TQKDBq0yK+6vRmUMht7htQNXnd2k4goAbT3Xpa3KDt0EZM32bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=bmptxfUzs2rx3aUWuOcxTTMbTvPEq+fzd3IoHTuAKpc=;
	b=E+pGF1hLt6qFpe/KgS5JYCJ51Ds6VChzaf4XeOD+b+FH0gNI6RX+1uErzyVmQoXSPYA8
	 dXZQ0SOibbheez7wlfHnJwr/o3uUq1GOUP+Jq2AaISCjT3EsmziTTUXgLB3zxeIJ3RNgc
	 gKV+OPmI9B21e5s7E/DljtKXhUVQDHdQdz0rtjgb1brrykTgnNXcLR/VlyUArq+aJZfAY
	 8F1tXXKvm5wSVgtTCOFEr1OAwi8vv5aXdIx2akLuyn2IlxKI22GdtwB300vM3tkLwa0d/
	 9ed7qN2sVuWzCHuJ1QCQ7FRqiouoSAHZLS6P58GgF+pg/uCERO2oNJD/I3Ex9Peud8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="At4/tsfX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B57606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 18:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B57606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=At4/tsfX
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d07494b0so14515297b3.0
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 10:44:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796323454; cv=none;
        d=google.com; s=arc-20260327;
        b=MXP7pa9Wra+GZ7QfaQyXIHJrjEL6H7Qi13wJE5MjwQlHEtkwPxCTTg3+cQSWSnDpCb
         h7Xpd+AHC7M5NhguWun0kDWN+Pr3SMEAFbZKuFgGdOVDqZfhL60Qkp1573UYROwpFfKf
         IgvgRDt14spmmqlWqVtg2/mEnEyq6ehyydqfu2gZsuty3FSqpEDHqn+1tDGSgor577TU
         duVeBmhbbP8iQbz8Fkjw/+kXsde7Gvro21tKMV5iacpaiTqX7k64kFe1xnwiP3EObPFX
         exMxjyfhFib+ICeFTYjObA90d3doVDL5xdzjHDUfWGsmhIFex40FSNtkqEPhD0r9cupS
         +Jxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bmptxfUzs2rx3aUWuOcxTTMbTvPEq+fzd3IoHTuAKpc=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=GLCvir/Mqd/LB8jU2lDXVCSHm3SZS0tT21E1iejuAQeAnOS5BrNAeeJcy0mynL/EJt
         D8W6SdiDh2t5hIKFfSL1EpkRgZe9hs0MqyDu0wv+NK3G3VUT/a1FmK3Yee24k5JK2phF
         1L5ORrj8GqVUlKOgF7wcROjsJHhAioI5rCsyOvStVJvn51OHzIn50ZmKgDQnoneeyas6
         5KWKhintrrwex3V4Aa3pjpQXFeiJJ+Wl0lqceSUFxx5Lb3nEL17DiQn1b/1WgSNb5T9d
         khRaW5vVyMTN4k2NGdlHcozoiLXCYmEkhXdzfkKO1bNNYHROt0DJSp0TWPd1ANE4IfPS
         e01g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323454; x=1796928254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bmptxfUzs2rx3aUWuOcxTTMbTvPEq+fzd3IoHTuAKpc=;
        b=At4/tsfX6b8DqVOCE7Pco8KVaXfTLxRDpMOrdUwd2Fgybzpou1Y15r4jG1SSvsFc4d
         duTkSUEPh9LnYaPr01YuDR3k/oeUDElSXbzsIVQpj3JjDmx/rFud4LPI6BoMHMQ15zaj
         LRP4w5MxOUCxbo6yy4UqoPUl+4QA3RoVBxk4CzWAK8WAgajBJzf/UqZs3KHbxdZXPlgk
         vp2YQa5FGXyE4R4xGl7uWosML/MtN0/uj/bMMR5dpskFjwjzHNT9vw9XZmLDHh/4DWhf
         Ha9buBGSlDbHqkdCkra/FfK2DNhcNql8U4lsdwVfvpzRFgW8sK/iNvQyr7ohurFHKwKF
         bTnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323454; x=1796928254;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bmptxfUzs2rx3aUWuOcxTTMbTvPEq+fzd3IoHTuAKpc=;
        b=1Ec9M+/VtPRY81kaJOJ/RHmyYuqvcTqOBZUqig0LlovOFRRsiHEx+5++6mqSp+clOj
         GvIh3JZBJioqPqRiBUqN7j2RJvCpToIspkNRmkzT8nR5EDVxs2Oup6eb4L2GgZppHJeo
         mt9ubYjVgtTAigPBh0LPGzpm2Qsp36L4ph0/BDRpzgWSqck47osseMSHT4yEJEWYh7Nd
         YnqziYDmMmPAR1229c9uKipsvMRpjDByRq1fujHt6MSC1clOD+JNCKfxRxsobuSuzTz2
         aZ3L2Dh/oFyM40e76yiDNTVzqYHr0crlRJF4AH2YvwMVP+3bE4yyVNyedMZcnAKesqA7
         6kJA==
X-Gm-Message-State: APuU4Z8O8CSWwnsQA4C77HwaXHyFC2hHpKgsX6UPMf1ZLh8QZmp87Dzu
	8rnXvtyrmsHB4VPntixTXyD1orgBLr5eefnXs//BZJItU0E8gomX5CoOvzbBHVnRdOhQolTa4zQ
	0HZZaomGHmy+v+e58BvChEF8pxpd8nE8JR7QG
X-Gm-Gg: AZFdTZfvjnIoWlCfzGc3jFMc5NgBfElie1HJ21Pi06mMXjWI8ogaFPHOvmDa6un1RXl
	p5Z7Ah82GMcjZWZ10OSfXAvpeKj4tvQI+hmNJQcK2xHMjRMf5zEAIO4jycRQzGlI/Y+tUbruxkf
	9gXpj3RIKTI31n6YspX9PzOXqRyIM56dY1fFcrRI2yStquHBkYpyvFlTqrQytHYx6bWUWmsTv06
	fnbkfpU06+4J8FFC8v49iPSsNusJPwHz19yrLVf5xnMuDcLGwdVUIcqniYy8p2W1Vt8qylZL176
	VK1/PBhtkEmoAALiIO9YeSr9PPGOEqpNIIXRH1hepiq0KsJGIaMonyCpOupcXlC9ipIflu1mvtn
	C9Bv7JxDOvUvxZEhju4h1O0luFGgsdS+wLE7T3aHulCiFtXDD2bOa0OvDz6KjCIbfsn0NQm5hoy
	LyBen6WFpmCjUq2pI5E+oXjMurTZAZEE3Ngi4ESDOICVIAFnSKNk9GoQBPhw==
X-Received: by 2002:a05:690e:140c:b0:67d:f3eb:9e71 with SMTP id
 956f58d0204a3-67ecded7f75mr1631729d50.13.1796323453645; Thu, 03 Dec 2026
 10:44:13 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201090354.86511-1-jjanasek@redhat.com> <20261201090354.86511-18-jjanasek@redhat.com>
In-Reply-To: <20261201090354.86511-18-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 13:44:02 -0500
X-Gm-Features: Aa3M54oS8OOmiyIlR3jghnQoy0EivYSG_8Fdaq6dZR4QeaeAK12aAUT4SFtX0i8
Message-ID: <CAEjxPJ54H-Q+Ywq4ZAxUvTn0N2uEcsmw8RMc0YOhcck6CKiKOQ@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v2 17/17] libsepol: add symbol map entries
 and umbrella header for new public API
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:04=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> wr=
ote:
>
> Add all new public symbols to libsepol.map.in under a new version
> block. Update sepol/sepol.h umbrella header to include all 20 new
> public headers.
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/libsepol.map.in b/libsepol/src/libsepol.map.in
> index 8785cff1..cf12c154 100644
> --- a/libsepol/src/libsepol.map.in
> +++ b/libsepol/src/libsepol.map.in
> @@ -300,3 +300,416 @@ LIBSEPOL_3.11 {
>         sepol_kernel_policydb_decls_to_cil;
>         cil_check_neverallows_against_pdb;
>  } LIBSEPOL_3.6;
> +
> +LIBSEPOL_3.12 {

This should be LIBSEPOL_3.13 now that v3.12 has shipped even though it
didn't require a new libsepol map version.
