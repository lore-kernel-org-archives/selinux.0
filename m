Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798592487;
	b=DPuChEFS/XEGwqsZP5XzSBFOzV6BITgYJeZlAqkLjZgMvO/GREKu1HGzM+L5+dWKByJ9
	 9CarqzwGpzMOqXl5D+c4cYVUoFkcOK25Cv5vW4S8DprSZ3gAkX1BWJQT4O7A7yRxrMJHZ
	 5zj5IffDGcFXgd1FjMvDVMzKrS/+bigrgFg5lEEBTFMoqMNGwln90qyVjvVDLAfwWDWdu
	 UVOBePIARw0FbvqMuMwDrEAW2aKpynFq2J4Hcq7QSiR5Q6bFPc345Q/QVTsyBak1+FiWb
	 AbLmddd40jBHVLWTuTODNnxJFVmLPDPHxQuqCmFKsI06USSuw4kPK7rPPGyKpkYg0zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z8WdZznnZGQbN0vCCgOeSg0zVrgpvloAVsBOXpWNBI8=;
	b=S10nLZyuY3tMciE+0Z0Of7Jm8g2Lg5JXfV2MWiEQfgCZ3ySJwhFo/QjLrP+Wdi9+5BKZ
	 ihwF8WcDScYT7s2VUVNqx0wdvRYV4UjSex35zM9ndjUVARccjyN+rf+ZMgWQHa4fyaK3W
	 16kj8Ppt9VaFF6VssvM46qYJ6yNls259HIuT+WJNIxqEiJEvwKLQk44TxXvr6B6v3EMBS
	 ijhNfCqZnln8wOTkP6xfBpUSry2PWOuv6IrkfWiJmzug6g97eJZVOXxmPKwJHoG6T38un
	 UO2SrMVgOyQ93sSqn0Npm0Yb7zsblr82I+/8yin3HVdRIc9aX+6jLKdz8SllYq7SiqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4ilc2SO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39402606A684
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 01:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39402606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4ilc2SO
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7e7436bbeso55235407b3.2
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 17:01:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798592486; cv=none;
        d=google.com; s=arc-20260327;
        b=RHVgB/ofKU04xqbvB7aROYmrQsse2pg4tkxCfmMVdzx+tMUdojNRdcrkI8Ii1Xc5kq
         vtpXbu9TY64y8gK2fwGB39cwjX1gXLNcNPJQu0Wz+2jhq7mGgUv+9kh6unmuvPKFiHB8
         oS+KSVfO/CyvkxrNoE4r9XcM3pFMq9KJIHs9+CWxdg0dDJllGA3YIP4N9A0bauYJGtzH
         wwZhytH/8ckcBFmI8ZEXOE8KvEUHQ6rVN80Bew0LeC+WRIki1gIVoPqZ2VX/h72N+0mf
         cwqpjAE7FBt50sjI7yk2P9snmSnsEoF4xP0+gOfU8SjmTjVnFUkKgrI22ZVcvjwXLQor
         hp7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z8WdZznnZGQbN0vCCgOeSg0zVrgpvloAVsBOXpWNBI8=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=WsRmgCu5CgdyXztcyUxVgSns//MJIVU9shJszI3RNY+UXgcBNiluGhBitm5ul1A0rk
         7M+2AZpfdfi0pZBb0+C31j/1NJtBHeA9a4HKqdb5a6I+N1OOD52UpJDJdb0uNIj9J/4s
         Yfx/n6ZnLWNtwt8GrLMSlKIXbU+mdCvSF/CjwhWyawcqQUvBYCRoDOw6xGAcrjqckV/c
         GNJ9hPr2Ib3nz/9xUn0/3e4YDc6SiWsxDSw6ajnBPXplCyfRkzIEkXik85UVocTwPs1Y
         59OhoxgWmdWvz/pWwxHMQC0o+0lv9/dytdKYq127uAaEng8BNqMxdykQRS0/Uouh3RUh
         voiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798592486; x=1799197286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z8WdZznnZGQbN0vCCgOeSg0zVrgpvloAVsBOXpWNBI8=;
        b=j4ilc2SOpHc2+XRuYoGuRsu0zxn8UY7mfJchfm36CvS/tJ6X4VDHdoZ8TpkiJg7Yu2
         8qRLrqEu4xEZOrOkSvUxRsTao+wqDVbey5o4kPVK9bXDYodCwloFsuKs7aDlgsqyGF+6
         LhiPH6oLpck/fMW84BwFiTM12vGbcWcuzQvHUK5+6EeuiugFFX0Ijp9pBrEdt61mwAH2
         wCrWMCGsJ6SIZHYAwJvt9XbnlpvE4c/kS22k1AcTdVwIr7GaEdhqttVgmKOJMRlXBduU
         9Sogo7eJr/1jUCwVe4G+vzVfUeoV2kexXA6C7+I0OawZHZjOb4/kuK0XzlNAuZ9A5Ev9
         73WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798592486; x=1799197286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z8WdZznnZGQbN0vCCgOeSg0zVrgpvloAVsBOXpWNBI8=;
        b=oWtSiXTK6+Nss3FOMfI9YhkWYZ5rnyAnNiOOrjlNjiZ7oiLLl5Bw8NYLcn1+O/9UpF
         3sEHqeyefw9n88NvbaBUIE39GMg1RTeQuYyPMorWwPJRS3T9GGZkBMev5XY13fajkU0A
         m8NdXh0vESex/T5IfOVUEeyzAMAyveNkQKh2B/ANVsRb8zwrrz68uVLw+ZGt4UdpnXxp
         r3NX8jXsRKvC4tK2TW5WZHK8Lr1uWs8wiZFGDRPF4rFdCBLSgbFAG4F3Rdgn2LUe1/tq
         RUbIxgPKnrQbgU5mQKgrhF5cAiLllpdzvFEHJGb2D8Zbr0Ug6ldVVExj2Rme1QnVscVI
         /xOg==
X-Gm-Message-State: AB4q+uFlTnLlcFB0Xmyk/2qC1zcwzyBZyCKgn7H+VWy9/iSnAxEf2vOI
	LL7WmUzGCI3qliYJTA40KczjUYgdONec6qEOVmTpobITT16/vUfpWKTjdDWrJPLHFCsTZZ2c1w9
	snBiNHdSlCd+ZBFfzMjFH4+oDZy9kOtBrdu3e
X-Gm-Gg: AZFdTZejrZFDq9Bt64/NZ6wU1P0gAiJA8MMRRq6mftqGCjXHMKdom3/X7bP5x10a05r
	dH/nqFS4t8HpIn//sdkyfIEyhvzV7kWmn9z8N91k8eNCwcP39uA+Y5GqxM/wJMuHJiIaWiTQjFK
	OiMDOCiqYSfL2ImrfAaneHZI3Dx03FiFs3JYgW/fZepB9bzZMeJO1DfcAYtVk3KusnEICPuChV9
	AyFfa3RPeqiqaRITX2jAcnINlyxri0x0wQh658htggGfl6vomyKFql6F1Iv7pA5HYURVtrD8OQ6
	Wb4Ml2Cxw3H6LljsVQm27XvPh0OsDdNUH3uw9cHy6IsuQnkcBXlsZ8b2idYoBLX7EcRRxoVz33A
	gKWtkqW+1rr6a3ewcRP6yjitDKh7CUrJUn665qHC8OGANwzWJ/xszq+dkmhE24lDmodgYkUvYf4
	Eo7mYnhh1EG5lDCFkAqAm8Dx6AHOBLTybjqPr49HveKqK4KIkUghTJh1nq7CFS/SIZ3JlFPSJT8
	3kNW3xaOQ==
X-Received: by 2002:a05:690c:a654:b0:8b9:263e:3563 with SMTP id
 00721157ae682-8b9263e3f97mr38785477b3.4.1798592486119; Tue, 29 Dec 2026
 17:01:26 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 29 Dec 2026 20:01:15 -0500
X-Gm-Features: Aa3M54ra9iq7NiaF1stlJRD339jBxSxzrfdHoqDB43T50W2Ut7IMJ7NWIpxg_zE
Message-ID: <CAEjxPJ7-Z0oLsW1kgL_SdAHPdBh90FDj_ztHPTt6cayNrN1R1g@mail.gmail.com>
Subject: Re: [PATCH 001/423] python: do not run the refpolicy makefile in the
 current directory
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 4:07=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> audit2allow -R -M NAME and sepolicy interface -c build a module with
> the reference policy development makefile, and both ran it in the
> current directory.  That makefile treats every .te file there and in
> the subdirectories as a module: it expands their interface files with
> m4, puts their names into shell commands, and keeps its intermediate
> files in ./tmp.  audit2allow passed no target either, so it built all
> of these modules as well.
>
> When the current directory is one where other users can create files,
> such as /tmp, a file left there by one of them runs commands as the
> caller through m4's syscmd(), or through a file name with shell
> metacharacters.  The caller is usually root, and never names that file.
>
> Run the makefile in a new temporary directory that holds nothing but
> the module to build, and ask for that package only.  audit2allow passes
> the text it generated on to the build, so that NAME.te is not read back
> from the current directory, and copies NAME.pp there afterwards.
>
> NAME.te and NAME.pp still go to the current directory, where another
> user may have put a file or a symbolic link of that name: audit2allow
> wrote NAME.te, and the build copied NAME.pp, to whatever was there.
> Write each of them to a new file in that directory, which is created
> under a random name by a descriptor of the directory, and rename that
> file to the name.  An existing NAME.te or NAME.pp is thus replaced by a
> new file instead of being rewritten, and audit2allow fails where the
> caller may not replace it, as with the file of another user in /tmp.
> Rewriting a file kept its permissions.  A new file gets those that the
> umask and the directory give it.  One that replaces a file of the caller
> is created for its owner alone, with no more than the owner had, so that
> a file that was made private is private from the moment it exists.  It
> then gets the permissions that the old file had for its group and for
> others, but only where these let in the same users as before: where both
> files have the same group, and neither has an access control list.  The
> same mode bits can let in others elsewhere.  A new file takes the
> default list of its directory, for one, and the bits of the group decide
> how far the entries of that list apply.  The file stays with its owner
> alone then, and also where Python has no os.listxattr to look for a list
> with: the tests expect the wider permissions only where it has one.
>
> Without -R, checkmodule and semodule_package wrote NAME.mod and NAME.pp
> in the current directory in the same way, through a symbolic link that
> was there, and read NAME.te back from it.  Have them work in a temporary
> directory as well, on the text that audit2allow generated, and copy the
> package to NAME.pp as for -R.  NAME.mod was removed after the build and
> is no longer written at all.
>
> The mode of a temporary directory keeps other users out of it, but not
> from renaming it, and putting another one in its place, where they can
> write to the directory that it is in.  Create it only where they cannot:
> in the directory for temporary files, or else /tmp or /var/tmp, if that
> directory and each one above it belongs to root or to the caller and
> can either be written to by nobody else or has the sticky bit.  The
> name that TMPDIR gives may itself be a link that others can change, so
> the check yields the canonical name: open that directory once, and
> create the build directory in it, open it and remove it in the end by
> that descriptor, not by a name.  Use the build directory by a descriptor
> of its own as well, as the working directory of the commands and to
> read what they have built.  The caller need not be able to list the
> directory that it is created in, or the one that the files are written
> to, and the former may have the set-group-ID bit, which the build
> directory then has as well.
>
> The commands were run through a shell, checkmodule and semodule_package
> with their arguments unquoted.  Run them, and make, from a list of
> arguments without a shell, so that it does not matter what is in the
> name of a directory.
>
> NAME.if, NAME.fc and tmp/ are no longer created in the current
> directory.  A NAME.if or NAME.fc that is already there is no longer part
> of the package, nor are the interfaces of other modules in the directory
> available to it; run make by hand, as audit2allow(1) shows, to build
> such a module.  sepolicy interface -c used the interface files of the
> modules in the current directory in the same way, but the definitions
> of the installed interfaces took precedence over them.
>
> Reference: ANT-2026-9EP0F03U
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series was merged and included in the 3.12.2 release.
