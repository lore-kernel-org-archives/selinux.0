Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747933;
	b=d16x9K/AczoHJPQP/GxqHHC1w0AQbchCTZkBrW+yPEP0+ZbBe7bY9CpX5VCdB8avW75o
	 pIE4lTELqOOq/nGvcXEvo2MHiXXz7G/OHCc9nSftVekNS3Ylc1SnH0ta/fsd5zpx2zP2Q
	 fmh6ECpHkwwnYhzuIwjavlu+2XzwlHNPf5PuP25emJ1LgiqR3wFoGhvdB5ELKnT1am/b7
	 ItMbTZCADYY08jiMuCp2QLAMg7llidrQGhOsIKhuWGXe4l4SNzXYIauh6O6pbyQf6DKCL
	 e3M2gxQGgxoniUj15aEoN1nhHjf2I5Zv7f3jolqnPehLh/PS854NPFkalHVDzr2VVYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hgLMhZ4RCU+LicMCLVnsDbU+BG1u45lZ2gErNDQ4KWU=;
	b=LzRhmNk3q/+ybYFCpNsnnSdfrK2CtAv8L1pEEmK202GP2KhCRXNkU1JuqUVzdYKfCgsc
	 h1gVRov4NyUJx6bbShHQJ+GAbpFlUqiz3ex2ytspUkKUJwRn7v9/gNrXlLvOg5xj4Zt08
	 sOggluQr2og6FlkmMmBIQFxIcgOSBEiUqtat9VGm3/OKPjklMqADJ0Xk6sv8BhHIGNydS
	 REeXqNLxW62ZesGwgW9kvaRhf/GYlwEgsJKglOqbhbzlDAwafIZwZxy0u0dtz5Q50B1Ep
	 3FQY1fYoA0Qz+OUPMybk/yLG/RJoMqT0fphi6MwRdUoT/4OST6haU962+5h5VAuCYnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ug6O9vPN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE93C606A32D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 16:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE93C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ug6O9vPN
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67bee1f693bso16129d50.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 08:38:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747932; cv=none;
        d=google.com; s=arc-20260327;
        b=qABRdoOQsz2Eyv5xwm6p8/PgbVsRT4oFHEj9QdZB0+QAMc8wcNUEjlD4f3B9EDGFAQ
         edcDIf+gGLHycQft/uv8GgL4fmYISKokX9tvWFXdCbjMqixpCviAGil/Tsyl1QFuTdfm
         sbw45K2o3W3hn5Cj+BCrMJizhhXKmSzIuQ0qvxTmx8+JW6ESQO1ThN2WwwPbH58C0F1U
         f+JSoe4sF1+b3rl6dxzF6I5rhdXqSlDHtMZyM3BZy5f8Dy94rY9kGrHrUqcZD/7L9grB
         kn+bIcpRJ34Z6C1uoNJghGaMWay8xUq+O18ryXLjKuK06BvnxmlQcE7njm8FPWMvID3n
         ldhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hgLMhZ4RCU+LicMCLVnsDbU+BG1u45lZ2gErNDQ4KWU=;
        fh=XCM8fo7IfM89sTn06SjGxcUqBXOhXzH4qY9c7awlrP0=;
        b=eHs9PhEo80PViqWUgp8Z5xrv6KksNveVydSE/KdJfg9JVNMc+6u/iUvQPlp4wAfD7d
         3QzIjuqoT0CFhAw7BY9gq9atuJtly0bspaPw8w+U/LGnbrVZJ2wmLf1psRpiq/vlPv5B
         bG54k9oZZ1SSw5Xec0oETubt5hPaRVBSgpf0/KzSlXKvNMOD5JNiGaXge4gbEZkFyifv
         0+PTQOxzURH0KadwM2jjlzivWxpMYjL5kOpMHrNLo5kusszFnDws3kI2aKUbKGxpg9Fk
         cTqCLkwujVycRUMmZv2FIxJqXc/Ck1dp6I5zK8o8yrqGCOoazMfJ8v0o5eK+5+dS7aFd
         3gYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747932; x=1797352732; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hgLMhZ4RCU+LicMCLVnsDbU+BG1u45lZ2gErNDQ4KWU=;
        b=ug6O9vPN0qg/CkQkB+gIRiOsrDuvErxpDLNTbdm2IH8niBlYQDBPXt5eAdjSminM6d
         DFiQYVxwaDZt9PTGkRGjVJ8htGEhFJpceaEYoU2waFLMVrj7LqzlUckcpFLUplIv4U/o
         P0gItZHt7y9qnnPHyJ9VrmOd2vCiuFkSBe6bTX2u3cnMKiE+71IWsRxu0lU27IMaJkaP
         bs3bNpSOW/pXNF2emIHEhuPzgIo06mGE1kYguaHo7sim+hHIGspTXNn6Cq52kbI0UXQH
         tnKOZzumd/AqOHf4cGGdFixVB2fcTpRD4gmo91y+LzMwkU0eFjJOYIozoG7KyW1VR4+g
         l/DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747932; x=1797352732;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hgLMhZ4RCU+LicMCLVnsDbU+BG1u45lZ2gErNDQ4KWU=;
        b=w6BuWmlebAYF58/jPlxysxgtlBYyShaVX+VUDmhc8GOfuGUjjzoPq6xfUqP98TzLlm
         BDFl/e7vl5ElD+iCDMLzj/5uTaKVpzmZ0Nl/qOq0aPnrasP0pyR7EKOiUHutmpfcUkjf
         TozWEpepPvL/z7w4cwYEjqiGArO/LxbuzcdtmcmCPTxnITfg/RGszLAJ7L7sepz0pCRJ
         /oCHBRJY+PocjdqME/j+suicliZzyUUlP8K4mp+g7o9QAUjGdg0NwGqExOCa2RDqm0Hj
         /mTwinZ/7cWcACZEJX7YWDSq1urclGK1Ul48clcWMPFuW+Eg580PLLigMNQQfI5OLDs2
         gnNw==
X-Gm-Message-State: AB4q+uFKSOJl8dCTVYC8OU8EcuFmBICWHuNcUyqxKwnsheYkYkCL5SRe
	Afi+305F6mjRKQsHji53/Ckc/nyKkv86lYHq8erwF6081JC/dd+LWbizWPHpSNSdbOy8ShTpsvP
	7ypgx3jhAkBwrlJkHRNpKn/D0fDMRcRODbtoR
X-Gm-Gg: AZFdTZchX2AWu0QeUgb442tOiGCJHxMcJYCW6k8+T95MngyX0qYWoo3Yr3YmIFI761I
	HDecbfjCV22yzmZlUj+fW8VnmV8WzUBB57WaSmEM/w6aA5SEhhnZC4ksleZRmD5q+Ya6LG45dGE
	queTwafash42HJ5EFkTJHDAwvsBnYB9pRRIadO2dJ3neA8VFYrbgoTG6mk5ZCE9dDrDOJNVYDpz
	FGbvMkSj0bZQ1gOGT1dpeCD0S2DMQ0MYiUdC5nLn8KOPV+ec+efGd/qZNtLBuQcN7Rc417HRwgX
	k+nEDTC/zk90OXwGm/vNOVuPknpTwIrYmpGnSsxRRzozbA/LpvwbbjkT03l845SV+eUTjRuUbwb
	IJY238EFWX/85e5jU/a9hnJKvYhYpSb8GbvMmumWd4cl4kG99xi9NbAqFCkjLEMkHdTxFfKTwp4
	MwzPZx5uH9YapkPnBdROCb9QHZJxolQev79Rd+XyLmfZkYmKGMGcIuVnGhy6fD+Y0SwCQduQIdc
	il9oSM=
X-Received: by 2002:a05:690e:b8a:b0:679:cc49:55cb with SMTP id
 956f58d0204a3-67f72482055mr6918456d50.99.1796747931865; Tue, 08 Dec 2026
 08:38:51 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
 <20261204222139.1488541-1-vmojzis@redhat.com> <20261204222139.1488541-2-vmojzis@redhat.com>
 <CAEjxPJ4Vu1TwUcfYjV-WDJLasbO71k8LQ3y=0aStNohGV+xOaA@mail.gmail.com>
 <CAEjxPJ4LUMabL=hpR49rdNQL3d3HxdCOKm091haPZdqn-_+PUA@mail.gmail.com> <a44a5b10-634e-43f6-b73c-a424236ac2bd@redhat.com>
In-Reply-To: <a44a5b10-634e-43f6-b73c-a424236ac2bd@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 11:38:33 -0500
X-Gm-Features: Aa3M54oYWeukJOkPo_GxHVsxpPpg98hH46KK02mizyTF6aL0CdqHGclJbN9gyXE
Message-ID: <CAEjxPJ6AKHBXC9Dhn8zGKg4Fp2nMLFKyBhQDMPr18OEHcu-z-Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] libsepol: resolve type aliases by their last
 declaring block
To: Vit Mojzis <vmojzis@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:16=E2=80=AFAM Vit Mojzis <vmojzis@redhat.com> wro=
te:
>
>
>
> On 12/8/26 14:50, Stephen Smalley wrote:
> > On Mon, Dec 7, 2026 at 12:15=E2=80=AFPM Stephen Smalley
> > <stephen.smalley.work@gmail.com> wrote:
> >> On Fri, Dec 4, 2026 at 5:22=E2=80=AFPM Vit Mojzis <vmojzis@redhat.com>=
 wrote:
> >>> is_id_enabled() checks the enabled block's declared bitmap to decide
> >>> whether a type is available.  That works for types and attributes, wh=
ich
> >>> may be declared more than once and are made available by any enabled
> >>> declaring block.
> >>>
> >>> An alias is different: it cannot be declared more than once, not even
> >>> with --multiple-decls, and its declaring block is kept at the end of =
the
> >>> scope list.  The only bit the current alias lookup finds in the decla=
red
> >>> bitmap belongs to the primary type, set by add_aliases_to_type() when=
 it
> >>> passes the primary's value to declare_symbol().  That records the
> >>> typealias statement as a declaration of its primary, which is wrong: =
it
> >>> lets a block satisfy its own requirement on the primary type even tho=
ugh
> >>> no enabled block declares it.
> >>>
> >>> Resolve aliases by checking the last block in the scope list, the
> >>> pre-5db3451844f4 behavior still used for classes, bools, sensitivitie=
s,
> >>> and categories.  Also stop recording aliases in the declared bitmap i=
n
> >>> declare_symbol(), so a typealias statement no longer masquerades as a
> >>> declaration of the aliased symbol.  symtab_insert() keeps the declari=
ng
> >>> block behind the blocks that require it, so the last-block rule holds=
 for
> >>> the required-before-declared case.
> >>>
> >>> Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabl=
ing types")
> >>> Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
> >>> Co-authored-by: DeepSeek V4.1 Flash
> >> See the alternative patch series from the oss-scanner-provided bug
> >> fixes related to this bug.
> > An updated series can be found at:
> > https://lore.kernel.org/selinux/20261208133927.5978-1-stephen.smalley.w=
ork@gmail.com/T/#t
> >
> > Let me know if that fixes the problems you are seeing; it appears to
> > pass all tests for me.
>
> Yes, it does, thank you!
>
> There is one variation of the test, that you proposed, that still fails
> (a pre-existing issue - also fails on 3.11). I found it accidentally
> when comparing the new patchset to the one I sent.
> copy_scope_index() only recognizes an alias when the datum's flavor is
> TYPE_ALIAS. But checkpolicy leaves a base alias in the shared=E2=80=91val=
ue
> TYPE_TYPE form (flavor =3D=3D TYPE_TYPE, primary =3D=3D 0, same s.value a=
s its
> primary) whenever the alias is declared only via typealias and is never
> itself required before declaration. So it's a really narrow corner case.
>
> cat > "base.conf" <<'EOF'
> class file
> sid kernel
> class file { read write }
> type primary_t;
> type other_t;
> allow other_t self:file read;
> optional { require { type missing_t; } typealias primary_t alias alias_t;=
 }
> role role_r;
> role role_r types { primary_t other_t };
> user user_u roles role_r;
> sid kernel user_u:role_r:other_t
> EOF
>
> cat > "req.te" <<'EOF'
> module req 1.0;
> require { type alias_t; type other_t; class file write; }
> allow alias_t other_t:file write;
> EOF
>
> $ checkmodule -o base.mod base.conf
> $ checkmodule -m -o req.mod req.te
> $ semodule_package -o base.pp -m base.mod
> $ semodule_package -o req.pp -m req.mod
> $ semodule_link -o linked.bin base.pp req.pp
>
> Expected: semodule_link should fail with "req's global requirements were
> not met: type/attribute alias_t", because the only block declaring
> alias_t is disabled by its unmet requirement.
> The optional form is wrong the same way: req.te with "optional { require
> { type alias_t; } allow alias_t other_t:file write; }" links and expands
> to "allow primary_t other_t:file { write }" instead of dropping the block=
.

Thanks, I'll look into that; also see my other just-posted patch which
fixes yet another corner case (but maybe not this one).
