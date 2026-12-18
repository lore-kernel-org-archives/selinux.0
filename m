Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604081;
	b=k9oPGxuZSqPtrcgJ82csHOwUPV8iujXyaBE49SPbEXQ1RD6r1jz4J524S9glBzj/m2T+
	 3zVdoWSJ52tfAD/NBMiCvq7j3sWfaq2sqlEBaLQKUo7GG6CEfItVg3occKfjtgboumUff
	 jd4znV0yVMtUsfAGq//2vHvw5TJXpo/dhRhOhelvIjS6ZQ+K8NRU1NsL3pNfX+8HFSFqz
	 iS2IHqtvKExo4CeSoqEVZ9deZUKKaxU4l85TbBZP6RnsvSOtupwl441RwGEkoBioXnE9q
	 ZqcXED0GLp4UUW+gcCYdoHksN37KRI46NrlzL4ZIfWuw3D7VrAlHaIt4Fg6wr+BvnzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ONAoKyOAVwV7+cuXU1fNVuHoaBC89Loaw3L902T1N3s=;
	b=LyArh9lVaib7CpW8SCgrWCkNIMM2BblqarumD9pQHDzPcqyhE6YMzrSpsaI+jPQl62Ni
	 naRcJLz5zF40wbGFocT3oLmZeO65zZ2vO5MESOeU1RsYwdyVO/WvdIeiTAdccpgjWTXLK
	 0gKK3aCek/GcSqzDOviQMq8y9kcH4YMlRitM6RwY3V/m+Wapx0w+MQlsjoDy1+F3clq13
	 mdrd8E1fhUE8E+EhS4EMB2chL4s67B0ma00/ON6v5Ic+R8tgKgSyEV1/zY4+Qgd8H1JlX
	 6fxKVariWbjERchRLdlsNTUe1neTyxI6YSZyNb/3JMMJNuxuk7e4naKwulAcykOURRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyTbuU7N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7610606A336
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 14:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7610606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyTbuU7N
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7d898fb65so17738177b3.3
        for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 06:28:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797604080; cv=none;
        d=google.com; s=arc-20260327;
        b=HQZEhpwLFrMYe4utTpCR/NA/+m6GN/duHQGBRJuKVGwriOfTx0x6/eDpcvJV4Xk1jZ
         3sjOSlab41IOdTZBr6i1nxfzsK++Lx3B9HeFp5i8dZF+1TCIaPDfqNFHDYYaJ3dOhCuI
         ZlHfxRVEq9DNWS6WWkKLkYJT1hgQBfXqelFg50aGoiTPjIw7VmhBt0Ygz8sYz+Kf2QNk
         mWhxuMMNmZ+c/6efHr0atn+NDehvAYfLy9hfF7AR/eMVvngpbfPjEdyRyFxsmqjTtCXO
         0BmniQtjwJ+yDIisf/lQSKi9J5secwbfTRTVXcikBrwMdCvOw0pHSS9QVbSst8263Ifh
         TETQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ONAoKyOAVwV7+cuXU1fNVuHoaBC89Loaw3L902T1N3s=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=sJEVUH7JR3xVjFhje097bEUzIwTsAnye93qrHRl8j+wIKLfb6dz63tICwtmD/RnOYl
         30UDVQT8sQwTzTxjS0XKEYfbx+kbBH/1R8JKl8G5TcrinIg4cUH9+8CoOgXjKkZ9gAhn
         4dAlXzwj+mDkmippWXbxg00uvo5A2OMBaVUG/AMJIssjW8YsuZPgt4U7pEn/DsqLZlS6
         eahryRisbidn/KYQq2azoLMqgOFtwTnzfMIHsdUMcrwnpcwLwRXCLNGhk66Flkt/bkyI
         PqmmyoMfiK7D/UR0Gn6kIfjfaGN2xPlibbHHve6cTAO5M/2V+RCNAZWwjCnSwLE02YEp
         Y1Tg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604080; x=1798208880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONAoKyOAVwV7+cuXU1fNVuHoaBC89Loaw3L902T1N3s=;
        b=dyTbuU7N83Aaj80wekXpYr8+jTqeFuNnOGbHTxJNd1dJvUTUygXT6b4z+8uEw0EAq1
         pZnlU95BeeOdtKRw8eR8PeXZNSO2VCck0b/0e6LAZRiOR58ef2WrOKFoqmoVNKmWa6cc
         Vqh5e+5qt+cSBMk6Y28QNJgMofu1PBXA7J5/HM3Wr7Xjk0Ok1qfem07O+WJc7glqN0bZ
         UhF7XbWA4P23LUGCjUhdSKlHHRWlxfCWwB3a9ksb9A57I9+Iyo6ggqhSvSfr+NiN8vBX
         FKpMug1YPQuN12oNf42GShVVdkVPmWswXC5B/YW9wUL2zprxL4D/tIUK/15rxJgAX0gR
         FnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604080; x=1798208880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONAoKyOAVwV7+cuXU1fNVuHoaBC89Loaw3L902T1N3s=;
        b=YlHzvSGYmcAGm2a+q9rQZTp2C4rACQ7ZrLUfxpVKM5n3ojLd4sorJR96vyAKwMNRGW
         aA0TEJPBPe6kF4dJGiJLGqyCFtcMU8neytuK2ZjFPYJ20+LpPCkTGuBHmFjvNHMHrG/x
         guSMJE20n49Zulkv4uvuzNuhYN+NilyZAxM8uD4TGEPJWnh5GIohbOJPMOzj6R4vir/g
         +cdipNv++w7PETByknlTEljH0cwf3D7ar4eXvIs02FkyDeAVlRYUoHLWRfE05GKvpt8J
         jZwu4d9sNo0Jj1II6NjZh+u9EVw166mYna8sHFHPk0s16wpG3D3j6vpdd+cGspcX1b38
         WNSw==
X-Gm-Message-State: AB4q+uGB/27gHhJkgWtASka1mvBQT93k3U6rYaVu/uZsugUhzFstCQpZ
	FHefGGc7jfbXHQsN2AcYAjbyWq8mpcEW6LHCmCcKV2Brhil0nV+C6Em3Gut3KLbzuIA8/ID4WK2
	T3HJesLkzpTtra85p12BzZ36Isset7oVWCbx6xxk=
X-Gm-Gg: AZFdTZfGAYWV6TWf3n21tWpT6QSCUutik44ocT1tdNjwkDJ6ifYF0nweCUS/cUJjIGH
	YF8GUZ8Y51x7pn1E0VSz5nllZh0MkDERgGAxU8SmJvkcHcjaQclEDC56WgZVUiZs41Q0yeuRCtW
	kYV8KYsv0/1rYWNpS9xH/9Xnwz9+y9nT8tyPXSN363Idp15yygrHcjJEj2s9uw8aJcoJrc50Ptt
	v5kaatj5ZvFd1CPz/tkOKaxuTLbe3aE6goBFrPL4OpfqXMKTQ4bJaJ5i6QEe3Q53fOYNl4dDlha
	SzYhoWu0m8KPDeNE999/Mj/PrNt528dYYjO7XkuF9MbiFv19yjwNo1yNmgZdOTigXlR/hapnIwd
	YCUcSr6pMdAvtj4aeUkvf7F3NNOatQtmMJCheQLZKjwiMvqx4ID6OV4pKd4DfLfS75o6afMw/sg
	TSTYhHznZS12gL7ItKDrxax/Hg+BKrcuxUku33Wlr4dUDA4V1b/7oxZbBuGMplUxZSVq8OsHFW7
	goKuzOY
X-Received: by 2002:a05:690c:998d:b0:8b7:ae9a:71fe with SMTP id
 00721157ae682-8b7f3b04d9fmr9417237b3.20.1797604079888; Fri, 18 Dec 2026
 06:27:59 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com> <20261217204753.1413-5-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261217204753.1413-5-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 18 Dec 2026 09:27:48 -0500
X-Gm-Features: Aa3M54qXZ56PWKlnYBeETDDKQK9tW-m6mMOaXOexsJSOPFak1pyaBEt4qjS9kk0
Message-ID: <CAEjxPJ5+paYHSDsCCdxYDKy_5-X4kzjdAny=C-K9f-w7ep+RGA@mail.gmail.com>
Subject: Re: [PATCH userspace 5/5] mcstrans: Support relative includes.
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:49=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> When parsing an setrans config file, we now attempt to resolve relative
> includes relative to the location of the current configuration file.
>
> There is an unfourtuanate interaction with the call to
> selinux_policy_open that was introduced in cf7f7f16e92d "mcstrans: search
> fallback configuration roots for setrans.conf and secolor.conf". When
> the top-level configuration file is specified as being within the
> SELinux policy root (as happens when mcstrans is called without
> arguements), but is only present in a fallback location (such as
> /usr/lib/selinux/{POLICYNAME}/), then selinux_policy_open will open the
> file in the fallback location, while mcstrans will continue to resolve
> relative includes based on the original path at
> /etc/selinux/{POLICYNAME}.
>
> This issue only comes up for the top level configuration file. All
> nested configurations go through globbing prior to selinux_policy_open,
> and so cannot be find at the fallback location.

Typos: "unfourtuanate" -> "unfortunate", "arguements" -> "arguments",
"be find" -> "be found".

> diff --git a/mcstrans/man/man5/setrans.conf.5 b/mcstrans/man/man5/setrans=
.conf.5
> index f63ffd0c..9b412803 100644
> --- a/mcstrans/man/man5/setrans.conf.5
> +++ b/mcstrans/man/man5/setrans.conf.5
> @@ -25,7 +25,10 @@ creates a new domain with the supplied name.
>
>  .TP
>  Include\fR
> -read and process the contents of the specified configuration file.
> +read and process the contents of the specified configuration file. Relat=
ive paths are generally resolved relative to the file containing the includ=
e statement.
> +There is some complication when resolving include statements in the top =
level configuration file. When that file is located in a fallback location
> +(e.g. /usr/lib/selinux/{SELINUXTYPE}/setrans.conf), the include will sti=
ll be resolved relative to the primary location (e.g. /etc/selinux/{SELINUX=
_TYPE}).
> +For this reason, it is advisable to use absolute paths for top level inc=
ludes.

The last sentence is broader than it needs to be. Only a file installed
in a fallback location has this problem, and as written the advice
contradicts the nato example, which this patch changes to use relative
includes in its top level setrans.conf. Also, {SELINUX_TYPE} should be
{SELINUXTYPE}. How about:

  Relative paths are resolved relative to the directory of the file
  containing the include statement. However, if the top level
  configuration file was read from a fallback location (e.g.
  /usr/lib/selinux/{SELINUXTYPE}/setrans.conf), its relative includes
  are still resolved relative to the primary location (e.g.
  /etc/selinux/{SELINUXTYPE}), so a file installed in a fallback
  location should use absolute paths.

When you respin, please put the version in the subject (this one would
have been v3, so for your next one you would use git send-email -v4)
and list the changes since the previous version below the --- line.
