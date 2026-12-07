Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796665108;
	b=QT3zVLBSqwwuwiZbKznLSXDGJw8JCGcD9rQkxuBkVlDpkwc59UYfBVMtv1Cqg0aTizQ2
	 xWYnYPm3uOJFAhflX2pFIhRBxFFwkekI9qFkMA4p9TgBfRSQM1wIjw9h03SfLuUj0OADY
	 dgWHAas9zTSHqkN+baD3mxdLAhvyzyEx4eomY2NWubwZt2ohing0/PNqrd3+viqsk+OUx
	 sGzpWK6uVn7T9XnqTn8tTlChBQuZIm34El7U3OOrAPD3Edk1OJkPZ7+AnquzZD8LP22mg
	 bBUHU4ML4PKpfC8MFrkhcp7ml6oCFX+XLrH6rAqUoLcuPuZi1xe7Hd0x+xQlDZF/5qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I4Cbj8/bEkJm+px4GhyJ/C7o9sq9v8X1xvO97RHnsho=;
	b=mjRjCzU0LTDneG2eolxnc5SguysfrPh4wLOkliXkTRtibFIbD0EYn2OAGAovSwJSmnUI
	 lTaxj07vK67XkBqSOb5aYxT4ZMGCUDKGb6GIPdy6KpWjHh88CZ4zvi8busPS3i2zl+ZvJ
	 zXDPuvIc4EYVF1DcKO3xZVwUN9sW9cVSzCBBqFG4RNpyC9ywf1l1ccfFVcTTAhCdMtRIL
	 pOvZi418DRKtV7Y0TiQVYBXJnhnldI4gbk8BlfhC3lMnumdloIQw4rsrZiZd9OgcB5R4Q
	 qbkcO02GmW542MI9Pg4ot11H4Bvsc2SD3ZNFdqF5KQLG+1twFw2Q5k9Gm93eKCtIRTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5L8vfUl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9640D606A32D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 17:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9640D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5L8vfUl
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db3a48dc6so3297557d50.3
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 09:38:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796665106; cv=none;
        d=google.com; s=arc-20260327;
        b=gnGMZ5vKyLn7XMzWzHE1BsipzAtXTpbhUTAnXPbEovDC6grTA71LWReWstkHq2LmT9
         SIRbgkiL3+P6zgrlpGj9OWmXt4Dq8XHw2gg1ZhruVI9cuaqnDe3++basjerlT92uFQpe
         T96/AWNXbo6EwdTVgegFo8YgxNyKb1HF+7Je7S9gBkc7DL8V1Z2sraKXKaNGDT7UuB3N
         Nrc6NektJjssTYRXI2WrJa93X25+TyK+1jcm+rbRM6ue8gVB1HEOYOOddAVSNgpmQLX9
         i+J4sZzV9LX5c1vEgyIWmzx1SL873LOt5jnTgw1xVce91dlljPmk1tJFFrI3BVc4K/dB
         Xdig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I4Cbj8/bEkJm+px4GhyJ/C7o9sq9v8X1xvO97RHnsho=;
        fh=VzrZSc58pDe5Qzyd9q6FbyUSmxWXPASW9vCo+wYnk+o=;
        b=B19LscUp4K7EjWgempGjyhx0KI3O5BI5iIJLWPx3v8SV24cWMLOH3oilnU1yEjc5ha
         pEfyAmD0rRlDb1YV+O5lbpiiWgmJtvd7sja1ttXXabj+lZ6C7xC9i4pqWJW8j8w6v8t0
         RzNcSXxp7WoJCv6ehTfIwQIozCQICUuplFmtF4Kzk5NBIhJZh7bCqcFNzCgcmEKSlXBO
         KO9SsL4I5NovZZNqF2LDxwqvWEpDEH4M1ZOP1PFh40+sEUlE0fYbFvEVo+rChX5UH91T
         UCgaMe3KEdB7zTDqa3SvjQU0NrrbRSmwW9hwaliO+wyf59e49kOswQyw30PpgOccrHAn
         JG3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665106; x=1797269906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I4Cbj8/bEkJm+px4GhyJ/C7o9sq9v8X1xvO97RHnsho=;
        b=t5L8vfUlVRwWwVHBznii4Sk/ZnI+CyoSEfLxBPwhYzWzmIvXvlpr3RgcauPg+13X6v
         KDd6yMrKAmHQi1MBudTnEXogd4Vp/AB2nO4t2sLTPmEMPkuW9EPUMdeYiiQ4BYCAfKSD
         KKuRFw2Q7tlfwEPl44ogEAQsrwJuoK8MVqLCSfkE/hEGPqdoKMdJPvTWrIx8C65xGe/M
         qSBUUFO/iw33PqU3bnVUhvQeLR82rM4djNgfeplUkM6aMgvhj7ZMcrvL/+pLJePTteWK
         643trlwUCRH8ub0NL6OoGh4bsayKUOorF5Polqn0wH8QIlFRNygg0q7cvZ0VJ2kHdMCp
         8I4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665106; x=1797269906;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4Cbj8/bEkJm+px4GhyJ/C7o9sq9v8X1xvO97RHnsho=;
        b=SNJ90mb49DjFh/HCCJfuQ4oCWD7TUJXXj6avUEhDhxR/5Sp9UtaTHaMuR8AbHA3uf3
         EVh4B1mbKqzrZhhsDuoK14OCHI6s9Zx1EjxZHtpiyZbBOrVDY/Tdgj1/J+saoLUhunZ6
         xAujl60xPsBMKiEGFTue/PB+9fTwy6r/ft7Ac40EdX5nMfKem/nLlEu//7oFek2DpbP2
         pB37/F0Y6PI60KC6SKfix54S6MYt/wrR+nwYzrcylZ+3H/gxV10sTGOXzM2GF3du4ZYA
         fpZzNsEsuRke4h5AdsTe70OoHN8Z4eDDXH9eqAEd4HceW7LMV3DTWf+WT1n7YzPshkbC
         5sgQ==
X-Forwarded-Encrypted: i=1; AL+hErGoSnidPuDYVa9YDaZTEdPJiOfn0TPaKE2tT0fXjcUUrB/Tsnxd8F7KMpHFCom2iIanqV3oyJGY@vger.kernel.org
X-Gm-Message-State: AB4q+uG4KlyKMwnlXBWM4OPKyFpSD8YWdEgR1Rpqk/9HXz6+9f57PsNs
	IDpXnM8COsyF9da0vZ1T2WOxBPxl7gaW4zbOiRLsItBj8R/IaCqOV9vPwu/8MNttUNNI4L7ak69
	xWP5n0VLkqirKTbD7MqvXBlYZVcwfplk=
X-Gm-Gg: AZFdTZdYOnm8q5TRiJZZUyU+Wx+BpN2p5I92QbU/boyk8saaK0/+T6IH2qv9J8HsOKI
	JpKckXsG0HljNYA15fve032WuXhOGqfeE4lGAwdX/ElwzUsIDd6NwmF7ZiQYIBxFX8mGdj6+A7c
	g2v2vxbTdfaj2Mw7AfqBB9uXTpV90oVtWwBKz5C5eTVYAMUlrwfKsYlwRwnRlMuKVCSSwz9K092
	07th34UyCIIkUN/s48yOhGtKae2ASlPGsTwT/SQHRKwBfibC9m4RIqA0iv4yGi62QJM+2ozxq6k
	ME/x2PQG4B2FzfOQMUdeT4QHDQc8Ldl7ubFScShCnY/SNLEDHw5H/ngR9ZjEPG6ge1IMEH48/Pz
	d/V9V4Xp0dpLRtasE6qoCkUo41eYcUnOQhzfcGVVF5BeUTYznniHvkGHpVUwVOXqcFjg4HulQ01
	eyUMR/rJN0nHsEmj22W87nDsVoBcTW8VkQAb1uhxVaAC33BL9qT5B7rN9kuhZAYlFQqV4NaD6tr
	qDDuJ4=
X-Received: by 2002:a05:690e:4011:b0:67c:f8c:228c with SMTP id
 956f58d0204a3-67f72480fd3mr4172944d50.140.1796665106570; Mon, 07 Dec 2026
 09:38:26 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205084009.3099383-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261205084009.3099383-1-zhangjiayi1014@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 12:38:15 -0500
X-Gm-Features: Aa3M54qhnJWRtLL6j_lUZGjBiNdJEOxOof-gZY2ziE2MIsQ7m-C6AvHZpTbKCDs
Message-ID: <CAEjxPJ6haWgFyYP9jJJcf+kodoCG47uh2Gz0BhZAWLPQrDO1cQ@mail.gmail.com>
Subject: Re: [PATCH] selinux: read the inode SID once in selinux_inode_permission()
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>, Ondrej Mosnacek <omosnacek@gmail.com>, selinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+3857e9743aa17a4cd369@syzkaller.appspotmail.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:40=E2=80=AFAM Jiayi Zhang <zhangjiayi1014@gmail.co=
m> wrote:
>
> selinux_inode_permission() reads isec->sid without isec->lock. On an
> AVD cache miss it reads it three times: in task_avdcache_search(), for
> avc_has_perm_noaudit(), and in task_avdcache_update(), which stores it
> as the key of the new cache entry. If the SID changes between the
> second and the third read, the new entry pairs the new SID with the
> decision computed for the old SID.
>
> The SID of an inode in use changes when selinux_task_to_inode() stores
> the task's current SID in its /proc/<pid> inodes, which pid_revalidate()
> does on every lookup; when a directory is relabeled through setxattr;
> and when an invalidated label is reloaded. For example, task A walks
> through /proc/<pid> of task B while B executes a program with a domain
> transition, and a lookup of /proc/<pid> by another thread stores B's
> new SID between A's two reads. A's cache then holds the decision for
> B's old SID under B's new SID. /proc/<pid> is a directory, the only
> class the cache holds, so A's later checks on directories with B's new
> SID use that decision until newer entries replace it, the policy
> sequence number changes, or A's own SID changes. Children that A forks
> in the meantime inherit the entry.
>
> KCSAN reports the unlocked accesses:
>
>   BUG: KCSAN: data-race in selinux_inode_permission / selinux_task_to_ino=
de
>
>   write to 0xffff88810d82b7d4 of 4 bytes by task 4030 on cpu 0:
>    selinux_task_to_inode+0x160/0x1a0 security/selinux/hooks.c:4740
>    security_task_to_inode+0x39/0x50 security/security.c:3374
>    pid_update_inode fs/proc/base.c:2035 [inline]
>    pid_revalidate+0x82/0xb0 fs/proc/base.c:2057
>    ...
>
>   read to 0xffff88810d82b7d4 of 4 bytes by task 4029 on cpu 1:
>    selinux_inode_permission+0x3e6/0x740 security/selinux/hooks.c
>    security_inode_permission+0x73/0xb0 security/security.c:1865
>    inode_permission+0x1e3/0x3c0 fs/namei.c:661
>    ...
>
> Read isec->sid and isec->sclass once, with READ_ONCE(), and pass the
> values to the cache search, the AVC check, the cache update and the
> audit record. Mark the stores of the SID and the class on inodes that
> may be in use with WRITE_ONCE(). The two values do not need to be read
> together under isec->lock: only directories are cached, and the class
> of a directory is SECCLASS_DIR once its label is initialized.
>
> Fixes: 5d7ddc59b3d8 ("selinux: reduce path walk overhead")
> Reported-by: syzbot+3857e9743aa17a4cd369@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/all/6b118362.8e3793c5.1bab8b.1377.GAE@goo=
gle.com/
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

Thanks for fixing this!

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

> ---
> Other lockless readers of isec->sid in hooks.c (inode_has_perm(),
> selinux_inode_follow_link(), ioctl_has_perm(), ...) are not changed;
> they do not put the SID into the per-task cache. KCSAN can still
> report them against the stores marked here (syzbot extid
> 8619c7745c88e275aab7 is one); I can mark them in a follow-up.

That sounds reasonable to me.
