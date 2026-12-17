Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797542166;
	b=DNnnw9XDRbBx4NuiESzuEADvBmGyioPmnSEvzJtuF7Wn7hJNb5a1IDorcm6i2EgFM6TY
	 F29qdb5yEyXd78bjplJgJvTAvSbq4wWREl+QHvGf3Voy+yIqZ7jbvMfbH6wQqWn760zst
	 wtNhWkzz5SbJag60Dwi4mjQ9RvVIe2UpaShq7444jbdkH890DrqjsYtABFwW4P4jaXu9/
	 /lJkFOR6ffzw7+S6xDazef8FEGC9d/wrq+a+UdBeUpwHt3kU/Savn3K5mhUqtEYaK2nRE
	 QzvIplAVtMowikdrBJ8MtNs9A2S5k5KNaZg9hEm3wbGbujFuCLrvixhBr43mZUro/Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5oF09t1L7smBfnKNerg3G14JuDwYoWV8dT+Nu9xwnGU=;
	b=fy2jXe8eBcwgVwT4FvWbC1lKuu6RCfaNH52fAEBvY9qEquI0AnLEDLUy1qiqaWgA1F1j
	 8107l2ysDFZI/QDtv67/K46mZ0iI9qsFfhUjMZvx5yjZfxOvfix2Sz74BstWXfL69r1TC
	 lmgpdizUHF3jU98Nqnp6odK5SPEMUomfMPbvFMbmuaZsO0tuSfB00XkiHOorjhqfHinkO
	 zSe0HNN+72tFtyh4HVjZP8FZ2CJR5+CxOtGmkVX+eyUSIDwOaMUgPFHYFTD00Sw7aVeFa
	 nPtPCu5lvuzyeDcQSI0Y4TMsJ6b63liemSsbx29Ro7zZaZAHbdWTxhtL0eNzezOliHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8fI+N1S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA0B606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 21:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8fI+N1S
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b503e2a87bso14267007b3.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 13:16:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797542165; cv=none;
        d=google.com; s=arc-20260327;
        b=KjuCzJRXXCMiVvtCGxWD3AgWZ1gmwLW/opvDXs4fAgJy10/RigNCNMMfyaJkIkzlE2
         Y10TndZdnJS1KaCdwkPKRcDhuYBIthBZ9F8GClcKkeFMJzR60DYF/o093Y+yI/DX0Gm4
         cAKcgOI+gcEgxXtOdM2b7JYhaEgA3aJFsJQOUZWtfnnXzlri+RaAiZPngnxnsC2sm5AX
         7TjPo8O95zAYlygk1Snn0dr2P933W5L31M63EB3YAHwoEnFSiNDdFtXxO68k58gD8PMO
         JQGsymueaLivlVyJuxF50WQ6bwpEE0iVnS0ocZW9vJoFKsfd931f1C/OKDcSAbIlgdb5
         joow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5oF09t1L7smBfnKNerg3G14JuDwYoWV8dT+Nu9xwnGU=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=M375B68UknzqvGFAl17ObsfW8SYRNMgMRe2J7Fj6Y8FTOKRcLtSWdvbfyb+vkjyyOP
         MPqTFj4uqntLYT1rf60vDzXhfIxDE0Lb1xVV9aeEKbZOG+IpLsTx1T+tEqoirzLFtSlI
         KEbm9NY2KJwglfSUKxKeTik5kFSp65LBOEUeEN7DH2Zp0XxIE0Ay/47IknckXcDlzx61
         IrLGKq1A48ixq6vcnwBygakijap/9A3eclWK3O4SnaBYCFyouvYE+XUtGXgpUDjwYrbO
         OG1JbqK3mjCXExuVFbwmDBdRz4TeACE+/+cMyqjHLJ6t5RHVC4CLYgN8PeSDW4LgFhHq
         r01g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542165; x=1798146965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5oF09t1L7smBfnKNerg3G14JuDwYoWV8dT+Nu9xwnGU=;
        b=D8fI+N1SCgvf7fA/EzQBTqQYmkyWp//eIwB0CKz5thSg0utM4XhbgF67ygZD9RKiLP
         mWpQ8LAb1GeNFpWI3lh+/AqOcYIDibME1cq9b/mLFR6JmjWnuZ70NbgYFsPrKnd8BpgP
         gVZcjaLpW8CmVfibk+lMznPDv+PeAMxJZ/eur4HaoRYygKFb4haaFgAf4yIUArCeClCM
         tc1PB1/+r9FCChrov/whki7FToMbWt515MrdiE6IsAJ37r/00Z8q+o2wXDMO/8fpjKsZ
         oOEQ2eB1V+WXSY7zw4ksnJ9xTuQQEceWMegTqgkrz2naV6ZWHcMPB1CzA99JFR8SNihx
         y8WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542165; x=1798146965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5oF09t1L7smBfnKNerg3G14JuDwYoWV8dT+Nu9xwnGU=;
        b=hQO5lpPtFRwe7fLWLCGWhoP13gXM8J+mC3UxwpI9M+pmIs/GEBXvdCxQpblo+8ox26
         VLq6ibO4eVyI93tqT4+AfedEbnlACPe8nN+SV/7HBz/7eGj4wUWjzQy8qnvOIz2fk/Jq
         FeMYLF7S5HkLe3nO9UOXh0vIq4o2SQvViEV69LT9oZVn3bGdh5ol19AIMMwFBWiNM1UP
         q1kU2Ymj+uLzUFflt8Yl2iay1v7X0r8nYZRRRXJXEsXqZrr1nC/m0cfe2ZrFLpjeqayw
         efnUhphorsQAY1W+QU12UySrge46y94OLFwacMr/6r3Xk/IeHr/aAThmUsUusaS3Q6A+
         17jw==
X-Gm-Message-State: AB4q+uF2SA8j6RPXXlM83znLII635muOFnrVUhaMwbh8+Valx1U3GIIG
	BwY1FtrTipZMBsspNJlOAKFA12pkYQec8zntqXeHLuaeQLnfGRZ23SYmlDen49mwaFbB6Cq2jj8
	VTUKp3z9taVaxQt+FzSMwykeJ+T8ZcU++IuG1
X-Gm-Gg: AZFdTZd2KGfXagyqUMdg25fSBeupODS7sQDWXHguo4t1XEryIM73EMefuVp8KmCU4XD
	avEGYc22hPVU2Rsz2hed4qqa74rbCggVHGJcAK4Rw4aSr+losrJ8M4hSAlwaVWMFeR7qREoi6RT
	KrHCbd8gb45xfzPhgcu5w6MiWJSUb/rlKT3gSO4gtrVOhb57dsARvX5nEkymX6KhAnPQGcEDno0
	0e6DWkhHLuaB0sWrZBquPxfN/D7HSduYnUGrw5Zoc9G3qlNX7KSlESEikOXiA8mKtqi1yuT7DLh
	c+AiwzhFniUqzEW/tMV1MdIb8i/eaKxgSnvcrkK4kLSK0lzEXZTplsxwhbIyTNPdJNtHi0/ouQW
	h35Hc0ISVBCFDJ2rIJG1jMsOqxlJT3U/lpGiOto5Q+2+Gpc/Ugy/sZHYy1N5nDs5TKStrt7NMLh
	iz60Df4eszoAUv7eQ5Dyr65X7PwqU9FZk1rmh0fJTmWnSIodpEs6Z5zQIbMzcILRYBltA+NnEQB
	yzPEYcE
X-Received: by 2002:a05:690c:a403:20b0:8b7:703f:ee80 with SMTP id
 00721157ae682-8b7d8a35140mr8969487b3.60.1797542165364; Thu, 17 Dec 2026
 13:16:05 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217203145.1943468-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261217203145.1943468-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 16:15:54 -0500
X-Gm-Features: Aa3M54qRZB8CblotnWnq1wwB5ODYyFDfvHU4M3vzT91jhAQ9Fs6nqiIhrNYXG78
Message-ID: <CAEjxPJ6qvvKmT=oxJfnLoLtgfGtuNtr7fnxdoDyDzvCTVhzuLQ@mail.gmail.com>
Subject: Re: [PATCH] sandbox: document that processes can outlive the default sandbox
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:31=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Without -M or -X, sandbox gives the command the caller's terminal as
> stdin, stdout and stderr and returns as soon as that one process has
> exited.  A process that the command forked can stay behind with the
> terminal still open, and read what the user types there after sandbox
> has returned.
>
> The -M and -X paths do not have this problem since commit 717463e8d514
> ("sandbox/seunshare: run the sandbox in its own PID namespace"), but
> creating a PID namespace takes privilege that sandbox does not have in
> the default path.  Finding and killing the leftover processes there
> would take a lot of code for little gain: the command can already imitate
> a shell prompt while it runs, and the policy may not allow the caller to
> kill sandbox_t.  Document the behavior in sandbox.8 and recommend -M for
> untrusted applications instead.
>
> Reference: ANT-2026-JEIOPY62
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This is merged.
