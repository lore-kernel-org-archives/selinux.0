Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755059;
	b=kAaJuBl5bcWLiaRFRsEm2a00jRpYtiu8Ifx67UbJD3uOj4iJwSRhZ4Ek+/hUTzEXUJcZ
	 2VboZxrSJlUQ/MzqkhI4CCkpYD0jieKZSqhMUvMCtA9+2qbaz4GRk6kcjAGJenJZHGRFK
	 XZyhaJEe7CFILwQtlF218vR0uFeovYVXJx1Ji935Qm4xS+nLzUcfjS1vnf7LJqa9BkQ/A
	 pXA9oCjPZvo4jSxHH8BXwLEYslF058zER1Mi3XnGGuWtDfjC3Jx15f1MXYFUzZ7+HXakw
	 Ql9iZpe7KwqQuwVpAy2jaXUxebfTaCuxbFdJW/S7ZabyVQLhLUlD/YJ61a0MSmf790A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755059;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SUDL0wIM8ScRHdpZDt1n+/3LGiShk2B4/y5vhtrjwKo=;
	b=uyk7d7O7bw7hTGVdFrSh4mD18jLNCyX4a2YUA/OynUWL6XC89zhwHR77OSqQOdw3dzXN
	 93Mv9RtK3G62f6nx7s3b95LFa1dCcae+2eKQ6gPe+B+7yjL4IiphK2xalBF7begJa8ELB
	 tB02p6pTgPFfbpWUjNUxSs449mg5mRauP+6d7s1qCD6RFBeHE+ET6FGJe0FaoBHD0qpre
	 /utP4LMG9lKiFcg4Z8kVqCt0SOgyaz/DIX2JV5TSizFOym83W56DBb3yRPUGkHE+fBRM9
	 V40OKumQNESRc7aMaZQg2ldT71ZbqO3l3+PH4fcuXwNDdvgDnscdOue6+9psqY3lZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZwIMJ41Q;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="GdCjk/kK";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C879D606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 18:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C879D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZwIMJ41Q;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GdCjk/kK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796755058;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SUDL0wIM8ScRHdpZDt1n+/3LGiShk2B4/y5vhtrjwKo=;
	b=ZwIMJ41Q0dcLBWtmI+Ogpbc4+70YCzlaCYc0zWo5qiTz2M+d+99UkXdg16SYzH7+YDuWS1
	Obz7zzgWuHFt2vQrt/Vh3kUF1werLHl+rAVKN1mf6oXlwZ0cj2uq0sTVMY/0jO8ONy+wE/
	IECdZ2vFOl+st7ESfwqsrYAUa+YBOw4=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-75-2oNHDJjBMIyFdplEJ9zpYw-1; Tue, 8 Dec 2026 18:37:33 +0000
X-MC-Unique: 2oNHDJjBMIyFdplEJ9zpYw-1
X-Mimecast-MFC-AGG-ID: 2oNHDJjBMIyFdplEJ9zpYw_1796755053
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so447205e9.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 10:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796755052; x=1797359852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SUDL0wIM8ScRHdpZDt1n+/3LGiShk2B4/y5vhtrjwKo=;
        b=GdCjk/kKGA97ae0STZRQQPQhLl6B/pKdVWM11Nv3pzGMQOj4wUP575TWlbjinQA0HH
         1+Po3AAd2xQCSnuyfHZzYf2s304GiuYCWKbCtwrFsXdfgDKqOPSRg3x/dk6u4JC4NHnn
         W61PZtc+mSSilyzwhOLEqsnZAQ+iKUJM3ewm1Nsr5IWumW+4/5dkZMdPtNiGJVWzEczG
         GCkFVNIxuu5Jpkb2ab/HhJWHqYpdmUjDRBAa3+3J0nlv8/bNXfoyI2WsVeXrrPNYsnPh
         9J1y4aIfGYBTFaUWbE0NDnfP7GjDz5s/uKVfIA7uu7DTiLry47MVJ34CBPM2FcLkn+84
         gTmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755052; x=1797359852;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SUDL0wIM8ScRHdpZDt1n+/3LGiShk2B4/y5vhtrjwKo=;
        b=y5BlKIk5xAwB5vbk2B4lztu4C09V4q8Wcc1sMQ+qJhPeVe3og2rp/Mh+lTMaEhxLUH
         2QKczE20x6IfQiFvj4WAiGA1UoylORncZT/yv2lmVfg7zpRc8wulrLXTs+ZwgYXKqIJz
         8i1C3CiiLakbEilSFdpzw601woxCTO/1ykPhAl8h/tIiMHoS6R/R0vGHC7xIAaciR3Kw
         Z7X2XlX3Mi0K0hdqlp8zVVwi32MBx62/xRu97tysAR9B0IywtDo/So4EbKuCMsg0nLrq
         ewtHrNDjz3tTomoC++49J86oiEz7MUBLJYDHAaxYCMzajlbn4VaWoMEEJBpb2J9701cD
         XX0g==
X-Gm-Message-State: APuU4Z92rcZQP5vKRQCLJUUy9iiWEj1dIPGmr+nOkKAM4Nm6PN2h6xDp
	QcCf5J0uD8xckypiXlScYoWJ/qGgPXwOou0Yt81H8tGn7/xGOozdku/ggiv9+RaAo32RHOXoby+
	G00chFQUHl8+RtngaBRTo4uhKojvH9DiEH8i1+QPJvoMkbvwD13HpIkL/Iqc=
X-Gm-Gg: AZFdTZddtE+tl5R+BQsJBXlx4qF1xOPbLBwQzTHFbdb1+dMgcMgzQBrKaDfRkBd7NHT
	2/1lkoTFEOKkVcurc2HAR3a7tHC9rmryTyedCCzX71pBkkCyyNNZ9HxlNxWATyIgVJMkbbNn5EJ
	pcULdcHHpv65f65qU5Gj0c9azODLv+BbyZf2exgUajfAa6mqSWc9Ua3wplbC14SpD47HuIdYO1H
	ylYxQLFOh83sT8EDQSipQ4JHpuumGRwV7NFINzmqIur4as8oV52ZGXIh+Jto83NuNL36VQnEEFN
	9S1bYrMN/0pbXWfA0LYYJ4jf0kuTF9vQLlLhER9eZMLMHB7OBHG5LMDFM9mlnpHRdF4FYsmlQiU
	LyWWM09XfNzmHmPpCOVZsFHQNrsb54mitiobe7dHgHMNC5+CwXQkOFQJfmdWVan3KqMVmkg==
X-Received: by 2002:a05:600c:524f:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc0ed3522fmr4348215e9.17.1796755052596;
        Tue, 08 Dec 2026 10:37:32 -0800 (PST)
X-Received: by 2002:a05:600c:524f:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc0ed3522fmr4347945e9.17.1796755052199;
        Tue, 08 Dec 2026 10:37:32 -0800 (PST)
Received: from [192.168.0.153] (109-81-34-49.rct.o2.cz. [109.81.34.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e6460asm62772975e9.4.2026.12.08.10.37.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 10:37:31 -0800 (PST)
Message-ID: <5a0d7853-cd84-43ee-8a19-1c0ebb984bd0@redhat.com>
Date: Tue, 8 Dec 2026 19:37:30 +0100
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] libsepol: resolve type aliases by their last
 declaring block
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org
References: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
 <20261204222139.1488541-1-vmojzis@redhat.com>
 <20261204222139.1488541-2-vmojzis@redhat.com>
 <CAEjxPJ4Vu1TwUcfYjV-WDJLasbO71k8LQ3y=0aStNohGV+xOaA@mail.gmail.com>
 <CAEjxPJ4LUMabL=hpR49rdNQL3d3HxdCOKm091haPZdqn-_+PUA@mail.gmail.com>
 <a44a5b10-634e-43f6-b73c-a424236ac2bd@redhat.com>
 <CAEjxPJ6AKHBXC9Dhn8zGKg4Fp2nMLFKyBhQDMPr18OEHcu-z-Q@mail.gmail.com>
 <CAEjxPJ4BpjmTD5oRR5Zdsd9=n0+mqz4cpdf+3X=CSn2Rj+PaGQ@mail.gmail.com>
Content-Language: en-US
From: Vit Mojzis <vmojzis@redhat.com>
In-Reply-To: <CAEjxPJ4BpjmTD5oRR5Zdsd9=n0+mqz4cpdf+3X=CSn2Rj+PaGQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/8/26 18:38, Stephen Smalley wrote:
> On Tue, Dec 8, 2026 at 11:38 AM Stephen Smalley
> <stephen.smalley.work@gmail.com> wrote:
>> On Tue, Dec 8, 2026 at 11:16 AM Vit Mojzis <vmojzis@redhat.com> wrote:
>>>
>>>
>>> On 12/8/26 14:50, Stephen Smalley wrote:
>>>> On Mon, Dec 7, 2026 at 12:15 PM Stephen Smalley
>>>> <stephen.smalley.work@gmail.com> wrote:
>>>>> On Fri, Dec 4, 2026 at 5:22 PM Vit Mojzis <vmojzis@redhat.com> wrote:
>>>>>> is_id_enabled() checks the enabled block's declared bitmap to decide
>>>>>> whether a type is available.  That works for types and attributes, which
>>>>>> may be declared more than once and are made available by any enabled
>>>>>> declaring block.
>>>>>>
>>>>>> An alias is different: it cannot be declared more than once, not even
>>>>>> with --multiple-decls, and its declaring block is kept at the end of the
>>>>>> scope list.  The only bit the current alias lookup finds in the declared
>>>>>> bitmap belongs to the primary type, set by add_aliases_to_type() when it
>>>>>> passes the primary's value to declare_symbol().  That records the
>>>>>> typealias statement as a declaration of its primary, which is wrong: it
>>>>>> lets a block satisfy its own requirement on the primary type even though
>>>>>> no enabled block declares it.
>>>>>>
>>>>>> Resolve aliases by checking the last block in the scope list, the
>>>>>> pre-5db3451844f4 behavior still used for classes, bools, sensitivities,
>>>>>> and categories.  Also stop recording aliases in the declared bitmap in
>>>>>> declare_symbol(), so a typealias statement no longer masquerades as a
>>>>>> declaration of the aliased symbol.  symtab_insert() keeps the declaring
>>>>>> block behind the blocks that require it, so the last-block rule holds for
>>>>>> the required-before-declared case.
>>>>>>
>>>>>> Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabling types")
>>>>>> Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
>>>>>> Co-authored-by: DeepSeek V4.1 Flash
>>>>> See the alternative patch series from the oss-scanner-provided bug
>>>>> fixes related to this bug.
>>>> An updated series can be found at:
>>>> https://lore.kernel.org/selinux/20261208133927.5978-1-stephen.smalley.work@gmail.com/T/#t
>>>>
>>>> Let me know if that fixes the problems you are seeing; it appears to
>>>> pass all tests for me.
>>> Yes, it does, thank you!
>>>
>>> There is one variation of the test, that you proposed, that still fails
>>> (a pre-existing issue - also fails on 3.11). I found it accidentally
>>> when comparing the new patchset to the one I sent.
>>> copy_scope_index() only recognizes an alias when the datum's flavor is
>>> TYPE_ALIAS. But checkpolicy leaves a base alias in the shared‑value
>>> TYPE_TYPE form (flavor == TYPE_TYPE, primary == 0, same s.value as its
>>> primary) whenever the alias is declared only via typealias and is never
>>> itself required before declaration. So it's a really narrow corner case.
>>>
>>> cat > "base.conf" <<'EOF'
>>> class file
>>> sid kernel
>>> class file { read write }
>>> type primary_t;
>>> type other_t;
>>> allow other_t self:file read;
>>> optional { require { type missing_t; } typealias primary_t alias alias_t; }
>>> role role_r;
>>> role role_r types { primary_t other_t };
>>> user user_u roles role_r;
>>> sid kernel user_u:role_r:other_t
>>> EOF
>>>
>>> cat > "req.te" <<'EOF'
>>> module req 1.0;
>>> require { type alias_t; type other_t; class file write; }
>>> allow alias_t other_t:file write;
>>> EOF
>>>
>>> $ checkmodule -o base.mod base.conf
>>> $ checkmodule -m -o req.mod req.te
>>> $ semodule_package -o base.pp -m base.mod
>>> $ semodule_package -o req.pp -m req.mod
>>> $ semodule_link -o linked.bin base.pp req.pp
>>>
>>> Expected: semodule_link should fail with "req's global requirements were
>>> not met: type/attribute alias_t", because the only block declaring
>>> alias_t is disabled by its unmet requirement.
>>> The optional form is wrong the same way: req.te with "optional { require
>>> { type alias_t; } allow alias_t other_t:file write; }" links and expands
>>> to "allow primary_t other_t:file { write }" instead of dropping the block.
>> Thanks, I'll look into that; also see my other just-posted patch which
>> fixes yet another corner case (but maybe not this one).
> Ah, I needed to re-link checkmodule and rebuild the module again, but
> with this patch:
> https://lore.kernel.org/selinux/20261208164252.26358-2-stephen.smalley.work@gmail.com/T/#u
> it does seem to be fixed as well.

Thank you!
And hats off to you for reviewing/fixing these so fast.

-- 
Vit Mojzis
Sr. Software Engineer, Security SELinux
Red Hat, Inc.


