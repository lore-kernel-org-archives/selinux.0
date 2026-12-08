Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746619;
	b=pCijXiRfoXsWsS5tiEq57HXPcnadFWzHKHBlrSHBkimbv9TQzhdkPwtdertE1T56AtWP
	 q93AfELndr9bp+hDM4oMZgREcRImYZ1MrBuAkTZDHsCMf0Spq3EnRcfKpXoYmBge8xTXI
	 Wpb1MP4p0o24hzk5XYnF9JeK+56cY58WiVK0xNOWr5H0SrSvas8QuVXFbOFM/iMtYylkm
	 iNxWG+whmFJSinq0CZbJirm4tl/zg4YR5jEvSuGyvjjnQwY8Ynsw28KOn8UQjvp/H/TO8
	 bG+G9JPcbWaTbr0dPVZDR2uWkh4q7ySDdOroN9P0f4fj8WZKYXj0zVUAf4XjuCMK+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746619;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1Bq/KcQ+jBwR+QuGkeNC6MADZgsO9YS3Xw5Rju22iaM=;
	b=brnPKNS88/0w51i7SgAsAu+unF1G0ehryt+eZD5xdrOyYTmmnVHGsZvJgjoqPaVULkWa
	 xaJ4BsAY51bLhCUdjyHHwM7LFmvr7uhzJQzo+es6vN9dx2IDJBO3SC4dBDYhuMC5XoVNZ
	 m2WOsemY0l7phv1IAgsXqqBjo2ChGBIbOyNHQK2iTgIhO7rNqr1GyG1DihOhCFikV3vYV
	 k+Aua//SWEdK4/uXhygm7W9F3BrgvE1/t1/ohO8nGLu+G5lVq1yqBCnacfXRtZ4vnv04D
	 grQdPrXXDK0zLUTc53tQNg4Ki9wZIhzJAYtgl0z1xzjWue9S5tawyvqjqJSmPUVR9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RMqgqp5v;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ew9w96yZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A886606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 16:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A886606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RMqgqp5v;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ew9w96yZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796746618;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1Bq/KcQ+jBwR+QuGkeNC6MADZgsO9YS3Xw5Rju22iaM=;
	b=RMqgqp5vdjSIZ2pMmWBnLyd048IWA7vmVryUFV4+0nPFbgG1C1Yvbx9lMBCL0erk00gJSr
	EeIem3oAbM/l30Dd0BRrw7uMsxyFmRmHS1DRDxIz4teidGcZ6q2CjT+m+NIsIkGC9KlpcO
	4hDbRgLdyw9QA9usNuehNWwUrs09EUs=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-354-BMDa8CVdObeORGsI4SQWLA-1; Tue, 8 Dec 2026 16:16:53 +0000
X-MC-Unique: BMDa8CVdObeORGsI4SQWLA-1
X-Mimecast-MFC-AGG-ID: BMDa8CVdObeORGsI4SQWLA_1796746612
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb6bac1e84so32055095e9.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 08:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796746612; x=1797351412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Bq/KcQ+jBwR+QuGkeNC6MADZgsO9YS3Xw5Rju22iaM=;
        b=Ew9w96yZ8Ewwa7cx3TFcBOlS4tnxo7qf/48nU5h+j00V/EqjMGtDUIplmzBtWjJp5V
         vhQU8IF3jkF5kIJ78cC4W9GQcCcRMnAWgYGRVBi4SoTf2eCneufsoHMkMHiHRBwsqFAf
         p5HQ/I870LjH2X72Plgh/enKa9561+3P/QYjiJf45wIDpV26h+OwUac1yO/rW3l2mzuM
         X7d9bnCC3DsBQOlXWfuni3yR94RqgIhKEaSrVUSEPs9iZZrO3Z7rADueJrRKFpF3ILfY
         VuWhbRY09EZEwNGWEtlz7SIxKCIqbUz1S4fNxc0DBFP4cXDgbghMUIic1gMuifDOljDP
         RXfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746612; x=1797351412;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Bq/KcQ+jBwR+QuGkeNC6MADZgsO9YS3Xw5Rju22iaM=;
        b=y6gXKnxjN/z7OvsZ5T8MaUW+r2qp9ShRwgAIKDqO/AVqjx4De2nu3+m6pTbFRNo9rT
         gN8xxtQRgs0Rfkcfmn4miTCpAQK2tQ2UySLiez1KOBrBZ/pmaiKjCftMtouOrYTUAe3r
         AOsoplGT7XfQj1zkeRP+zQoh2FPRFbQWl0joDblEgf4HYmNc7Y1fj38mGhsmpw8Rb2Qs
         MzxvAvCxPuMcFcWRwTMVocdCtPGgGvimrpG8Hk1sQutPqagiM7nZrshW2aECXq3LnbNk
         tr3PCyvSwStc4+tdiVKM1Ss70ssh1MernI+f60x2n+soFPuo9vOlo1gNk74TvaXrqBE5
         u2cA==
X-Gm-Message-State: APuU4Z83CfA2JVa5kjWhnXzLAD2Gqb/7eIwb5p5ZARJhFp9OUvjMAuhk
	E+1YWyMBTSKMqK3FvsuVRJWgmkKN64PVs7rvOJ3SKmBW3ClhEm4uKjSHYuORmZCpRyVJSLojvLR
	QrI/PeHA2L42TbNoyoVmfIKLu1mySmaAOBbzhVO0BpwKvdO+wKD8Yj2N0NAI=
X-Gm-Gg: AZFdTZfnvQMCOVI74Dm0Rw/OCsLCVheR3KmAlEGtqsJZqErM21J8tm+1JNEkyvWdaW/
	E8V1W6PtDlQoXBUvcJr7Cj0rBXquOmSixtJ09EfpjJSCLWz3ytjWIZecoY03anU0KlFNwm5CSSp
	t6LJoI2cS8FGQ8kfTyG4sYwXKbiOY6IYcqe+R+j27tv0oqV7xFeStl+p6ala+AnkMc6eFMQtjNB
	+0Ifoh+kIhioFG+e1h+YAwgViqd8j+jLHZ6xIyjp/KpDRxscGDV8ERVgAGD4ljNvybEct7FcPH5
	IhB72Xa9MG5qNRn1OZYXH1UOvaldLcO7oJXpso5K8jgzsQFseutTEgXx0Os28mouwkbZQs3iZx6
	Tn68ZLTvhny+GIH/rhJ/+lf+p+nmZKRDdxU5KN5yUQFqgHoXqfNs1JWbM2Ri6J/UXZuufnw==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:d92a:6db6 with SMTP id 5b1f17b1804b1-4bbeb8bd475mr283638225e9.8.1796746611919;
        Tue, 08 Dec 2026 08:16:51 -0800 (PST)
X-Received: by 2002:a05:600c:3b0e:b0:4bb:d92a:6db6 with SMTP id 5b1f17b1804b1-4bbeb8bd475mr283637475e9.8.1796746611465;
        Tue, 08 Dec 2026 08:16:51 -0800 (PST)
Received: from [192.168.0.153] (109-81-34-49.rct.o2.cz. [109.81.34.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0eafce37sm521715e9.2.2026.12.08.08.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:16:50 -0800 (PST)
Message-ID: <a44a5b10-634e-43f6-b73c-a424236ac2bd@redhat.com>
Date: Tue, 8 Dec 2026 17:16:49 +0100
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
Content-Language: en-US
From: Vit Mojzis <vmojzis@redhat.com>
In-Reply-To: <CAEjxPJ4LUMabL=hpR49rdNQL3d3HxdCOKm091haPZdqn-_+PUA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/8/26 14:50, Stephen Smalley wrote:
> On Mon, Dec 7, 2026 at 12:15 PM Stephen Smalley
> <stephen.smalley.work@gmail.com> wrote:
>> On Fri, Dec 4, 2026 at 5:22 PM Vit Mojzis <vmojzis@redhat.com> wrote:
>>> is_id_enabled() checks the enabled block's declared bitmap to decide
>>> whether a type is available.  That works for types and attributes, which
>>> may be declared more than once and are made available by any enabled
>>> declaring block.
>>>
>>> An alias is different: it cannot be declared more than once, not even
>>> with --multiple-decls, and its declaring block is kept at the end of the
>>> scope list.  The only bit the current alias lookup finds in the declared
>>> bitmap belongs to the primary type, set by add_aliases_to_type() when it
>>> passes the primary's value to declare_symbol().  That records the
>>> typealias statement as a declaration of its primary, which is wrong: it
>>> lets a block satisfy its own requirement on the primary type even though
>>> no enabled block declares it.
>>>
>>> Resolve aliases by checking the last block in the scope list, the
>>> pre-5db3451844f4 behavior still used for classes, bools, sensitivities,
>>> and categories.  Also stop recording aliases in the declared bitmap in
>>> declare_symbol(), so a typealias statement no longer masquerades as a
>>> declaration of the aliased symbol.  symtab_insert() keeps the declaring
>>> block behind the blocks that require it, so the last-block rule holds for
>>> the required-before-declared case.
>>>
>>> Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabling types")
>>> Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
>>> Co-authored-by: DeepSeek V4.1 Flash
>> See the alternative patch series from the oss-scanner-provided bug
>> fixes related to this bug.
> An updated series can be found at:
> https://lore.kernel.org/selinux/20261208133927.5978-1-stephen.smalley.work@gmail.com/T/#t
>
> Let me know if that fixes the problems you are seeing; it appears to
> pass all tests for me.

Yes, it does, thank you!

There is one variation of the test, that you proposed, that still fails 
(a pre-existing issue - also fails on 3.11). I found it accidentally 
when comparing the new patchset to the one I sent.
copy_scope_index() only recognizes an alias when the datum's flavor is 
TYPE_ALIAS. But checkpolicy leaves a base alias in the shared‑value 
TYPE_TYPE form (flavor == TYPE_TYPE, primary == 0, same s.value as its 
primary) whenever the alias is declared only via typealias and is never 
itself required before declaration. So it's a really narrow corner case.

cat > "base.conf" <<'EOF'
class file
sid kernel
class file { read write }
type primary_t;
type other_t;
allow other_t self:file read;
optional { require { type missing_t; } typealias primary_t alias alias_t; }
role role_r;
role role_r types { primary_t other_t };
user user_u roles role_r;
sid kernel user_u:role_r:other_t
EOF

cat > "req.te" <<'EOF'
module req 1.0;
require { type alias_t; type other_t; class file write; }
allow alias_t other_t:file write;
EOF

$ checkmodule -o base.mod base.conf
$ checkmodule -m -o req.mod req.te
$ semodule_package -o base.pp -m base.mod
$ semodule_package -o req.pp -m req.mod
$ semodule_link -o linked.bin base.pp req.pp

Expected: semodule_link should fail with "req's global requirements were 
not met: type/attribute alias_t", because the only block declaring 
alias_t is disabled by its unmet requirement.
The optional form is wrong the same way: req.te with "optional { require 
{ type alias_t; } allow alias_t other_t:file write; }" links and expands 
to "allow primary_t other_t:file { write }" instead of dropping the block.

Vit

-- 
Vit Mojzis
Sr. Software Engineer, Security SELinux
Red Hat, Inc.


