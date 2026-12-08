Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765833;
	b=YAy4B9DyRWO7M9z/niWWsWTC65KBROuAVozMw5wAVBbf2EVRMOQ/SIEMVXqS4IYZm5n+
	 ZQTTow16+KRPs8Fj1bmZp28wjnBkHc0sep/zDU5CdPUgKWnE6Wy17B0jkYdKRLldwTALJ
	 Hfegi+xFOhlHaJBWRhbGGTQv/Nj+4I2ZfYX7WJnYASjVCbT+GGAISOA0Y2joQ+Y+ze4g+
	 EP7PTmTiSyZURJgthsGBk7X2nx8bPnb3UH3BJXPlRxTkKbb6aJOsmtOsBBOTDZQSv8waA
	 bglP5z0is7y64DjOD+1A/LplNFG8i5z4UNWNlNcr7Wwa+FJ/7gQTbB0KEGUb2X/Ws+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
	b=mj0Gb5BtvtWM1OAcU7Hy9gQOc3LRMDcIKcTinVM7tEUgRFxJzYklORLB+KepWXXCu9bp
	 7BpTfZIhWuKT1LzGvHJ+FUNoXYXlv/Ihhhd1yqcKoMFYmk1ZlPJYWVHpmVzkJ+H1/Hdg3
	 yJUZQX8/lTz6eYTOi3ZNiFJhFTpH49ChE3u3BFmykTKMorIKp7r1prgPx/da6JUIHLmbB
	 8WbTIPCKkJss3gBHM0G94BsE9wdHdfRDHlHkOx2UctdvtLUqZHRk16UY5vFNVYUGMIKwZ
	 59fhZLdSNDPDr0C8IrGF2VnW36CdcX13f5CObgcrm76gTGwcgm6ZFT4AhGJyJ/i5r9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="IyPLt/Xk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16313606A336
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16313606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IyPLt/Xk
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso2044055ad.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 13:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765832; cv=none;
        d=google.com; s=arc-20260327;
        b=ENqvEQFDzqv7eJIEaaBlZf2lpN2yXeuHCccIvngAuSLfRtESQ5q4GOQDgb8REa6LEJ
         aqMHn5trgGxQRbAeAbzAAG9VOfMtk8fRy8DTUGRnJG0VusCLkbYFh/HVANyZPhYquqZ7
         JUiKZ2imcr569kUOPUuijtKlFWZYOAlY2kCWfLTBer2vWgzad0HMi3FCzpwVGQEjmhR+
         0SFTurZraLJV0GgyqdX46xDwbp9jY66iLEbdyvPSIP2vN9mJAALX7cBqutUowTZ4VHVi
         1o9hnniQ0xc2ot54oZPHsAsuDbQmu7xNDLOPAzJM8cEyoawyqBAqxA2BoVfPdsxD9+7Y
         Y3nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        fh=Iu4wKT62XRea6il5WG/RLz0bGgBEfg50o8A/kqL3bUk=;
        b=LWOEjiE3KyuqYcCrcl1qAKTsa4Z/tKp+qntciHbkjiNpyQyWFLTWXz+YdveAG1GIHh
         YUCR4M0sbEuVZu7SVqR3KLLyIQzp8eWD7/Ufxe9qA+y/MZQflpUTF3ZQygkrE9inYAMq
         DubgNaisQF3H4i9OOR8oet4S4WaMmz4SCcVD45jatoxzPS2/QG0l3qRX0Oc76xG+W86G
         ocz1i2ZBJmYVirbNiVzC9maxgU6O4V9oUjN5Jl4oChyehY8w78WamPwYH0EvuCWfQJdZ
         hxtRNx0B5KkCXx7PHZyjpa/1Yl0UFnn7g9HsKPe1wsY35iYX5Xq22MtjljeRZfAsE+Nz
         5k7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765832; x=1797370632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=IyPLt/XkbFncc3z5CqaiXhMaoLvcXYfSaeJ+5FwLNgP1bHOMA/hSndNmNax9RYzl/t
         IvTf1x37vV5tnpfTuCHKzY7AilyS+4ymUp4pTiLmGFFOWNIzNGX8ENnio6p9f6OInsKi
         jdHGc5OJ6ShJe1+vQhB5DdQ9hiLtuKc6Ui7KEKcPMh8k4slVeNrzvobKkPr0ix9B9Y/y
         mUlyMXnnAmoe6qFrxon7a5Av4j1bCBIbNZw+5DTMbIdrDtvFeWyM3WVsxwWRJ7b2TgAX
         YvtEqkcyxhLPZtklb/TzFkYR4KJ9FZjxHk7OFFCj15dj0LsR5RARK8oOiO2OudynQADO
         BtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765832; x=1797370632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=jzlTOSoRtBBK8s+o4pirZfrHGQs3+8eUspeWU2J83ag8B0qI2Uw3SJMJ8NyfynJ/b7
         IA+xjtKXpXE88V7XmnMGbYph3xPAQTUFtHN3R3XjFurYiaMTVLCyNuIE4/q+9oJI8R8J
         SMeqxCqatgWAm6g6BzW3Y2+q7bZp1DP2WvLXNvK3vbjX7CVcIR4CApHcZee9u8AvG2mA
         /+xlHrxUHN7hR4Qry2fBekdXuNGOA5EzkkobEhRzDRYEAgNIkJjTPxYVD+AoPTN3DjRS
         zPUnd3r9yJlY7qeBvbljpZGjZfMKn6G0+OugkpjL5fbs+ArL8LeqM8rVGQ9GOAVpilpG
         2k1A==
X-Forwarded-Encrypted: i=1; AL+hErHfWZpsisnX8ZDeZMi0KujUedp3abSPXuMoKInsWde9k7ajvtafApEfqPQiLnqLdSmxerzQPeTX@vger.kernel.org
X-Gm-Message-State: AB4q+uHym6k4BEbnJ8pNmRaBiMtXLvSb8Gk64u0rT3BE4d99Dq2POH+n
	GzjU1cweGmCyEsPnCOqULnsCMjK4AWYQK9A8RKZSKMDX4LXH4kfdIB9JZvY6rcEF5U3zdFsIbrs
	LJiRDzzaDTdN/gjgoGy8JZYbmIZ7p5FNxqaVw0nDC
X-Gm-Gg: AZFdTZeycSwX9dykhsNMjzEaTUaGiZ1Okpf3lMj+157q59l06lTpu/YQ5FuVdO7qsfu
	5zTP/AamwBuvbs79/plApflf+JO4lmfgGIVexGktz91ML4heHpQnykgSi4nvlG8zVIVoa+Q8Fzh
	xiXz9fGNU2k6lo5sfiophdzLOlmci/7Iuv2/G1fVdOZ4RAx6ntG2NpISoVvx9RX+NOnBDUIChrW
	1jltiOmjGllByuEZu4cwfyTW81OQXiqaKkznbbau64Bb4f0cx37p4TjMxdPqZRI50u1Dpq/CLxQ
	AhnbD89abffrvQwzNuVz1gr+/6xzhQ/znIiTdHkUh/4si7Ythw2gItV8lPpCrbOkqVYfYvqBkX3
	d0AeI8xuBo4rQEW8CnaCQSnJJk1J0jZA1GHY+QwV4+eO7hxHLk+3SKmH9Q6uta93fwMbg
X-Received: by 2002:a17:902:f291:b0:2f3:ff8d:10fa with SMTP id
 d9443c01a7336-2f42c58b877mr3098845ad.36.1796765832386; Tue, 08 Dec 2026
 13:37:12 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com> <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
In-Reply-To: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:37:00 -0500
X-Gm-Features: Aa3M54oQWLI2kT0fA5VcihjQJeV0x059coQjZHZFc4LAXIQBXjbZ8lO2rGtbJwo
Message-ID: <CAHC9VhQYLnBMFKHxnc29sOuMXbujCHX=v4UXx3nF0nB9iiT3Yw@mail.gmail.com>
Subject: Re: [PATCH v7 11/20] digest_cache: Populate the digest cache from a
 digest list
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org, 
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com, 
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, 
	selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, 
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com, 
	linux-integrity@vger.kernel.org, pbrobinson@gmail.com, zbyszek@in.waw.pl, 
	hch@lst.de, mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com, 
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com, 
	lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net, 
	Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:01=E2=80=AFAM Roberto Sassu
<roberto.sassu@huaweicloud.com> wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
>
> Introduce digest_cache_populate() to populate the digest cache from a
> digest list. Call it from digest_cache_init() if the inode is a regular
> file.
>
> It opens the file, adds a file/digest_cache pair to the digest_cache_file=
s
> xarray, so that digest_cache_from_file() can retrieve the digest cache fr=
om
> the file, and schedules a work to read the content (with new file type
> READING_DIGEST_LIST, so that it can be mapped to a new hook in IMA; for n=
ow
> handle it in SELinux and IPE). Scheduling a work solves the problem of
> kernel_read_file() returning -EINTR.
>
> Once the work is done, this function removes the file/digest cache pair
> from the xarray, calls digest_cache_strip_modsig() to strip a module-styl=
e
> appended signature, if present, and finally calls
> digest_cache_parse_digest_list() to parse the data.
>
> digest_cache_strip_modsig() does not verify the signature, it just preven=
ts
> parsing from failing due to the unexpected data. Data verification alread=
y
> occurred during the kernel_read_file() call.
>
> The -ENOMEM, -ETXTBSY, -EBUSY, -EAGAIN, -EINTR and -ENOKEY errors are
> considered transient and cause the INVALID_CLEAR flag to be set in the
> digest cache, so that dig_owner is replaced at the next
> digest_cache_create() call. The remaining errors are considered permanent
> and cause INVALID_KEEP to be set, so that dig_owner is kept in the inode
> mark and the population is not retried.
>
> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> ---
>  fs/digest_cache/Makefile         |   2 +-
>  fs/digest_cache/internal.h       |  26 ++++++
>  fs/digest_cache/main.c           |  37 +++++++++
>  fs/digest_cache/modsig.c         |  67 ++++++++++++++++
>  fs/digest_cache/populate.c       | 131 +++++++++++++++++++++++++++++++
>  include/linux/kernel_read_file.h |   1 +
>  security/ipe/hooks.c             |   4 +
>  security/selinux/hooks.c         |   4 +-
>  8 files changed, 269 insertions(+), 3 deletions(-)
>  create mode 100644 fs/digest_cache/modsig.c
>  create mode 100644 fs/digest_cache/populate.c

...

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 3f4a6ddee322..f294a47586e9 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -4528,7 +4528,7 @@ static int selinux_kernel_read_file(struct file *fi=
le,
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
>                          "New kernel_read_file_id introduced; update SELi=
nux!");
>
>         switch (id) {
> @@ -4565,7 +4565,7 @@ static int selinux_kernel_load_data(enum kernel_loa=
d_data_id id, bool contents)
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
>                          "New kernel_load_data_id introduced; update SELi=
nux!");
>
>         switch (id) {

Instead of just bumping the BUILD_BUG_ON_MSG() test, we should add a
READING_DIGEST_LIST case to both selinux_kernel_read_file() and
selinux_kernel_load_data().  In both cases the code would be just
three lines, looking something like this:

  case READING_DIGEST_LIST:
    rc =3D selinux_kernel_load_file_file(file, SYSTEM__DIGEST_LIST);
    break;

... you would also need to add the "digest_list" permission to the
system object class, but that's a one-liner in
security/selinux/include/classmap.h:

  { "system",
    { "ipc_info", ..., "digest_list", NULL } },

--=20
paul-moore.com
