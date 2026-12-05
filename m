Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432857;
	b=JQngwj1xgJjgy1fPhgXPetdUcePTNCChkU4TiMQUK8DWXJM9MUbQ7LzTgdsiRzBXZ3Sl
	 yr1ZjE96iEInaP5Q6FoQOXfgZ9ZHopjMnDJW8ClPIuuK1AqqQrIE8Vx5y7tZXKlZlhEY4
	 1mAoiRk1t23RtUJn+J/RyyFp72OXxi4Mv/ifQYb1xYVb4eWrZxpisP18kc13jq8IbdmFT
	 rm7EgmpKKVHJVa7NHnkOvZqGfd/WAh6YM3JsNX1uzE5JivmT7E8DTTStowSFinViadURZ
	 AcFtrtMfuTzelFqGlN6D7rjXwb2EYmKoyZAXlTwMLo4G4srYS9K9hkV3MyKWhw9DL+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
	b=V60fnAZmP0YTWUq5bE9PEoxvEewtGMocSYnPiLD9tJShykLSFB/QwpHnLcTwwP2s7NNR
	 kupzLAKEPxhFT1fHtNh4Zmsd26FHsqjkfJqMvost9WiqORUQ6o4k8/fUFz3MkBcDksgye
	 J/A+UmlqpUn3JeLX4zeDKnt042YMk7L21/bv5tJln0oFilwgpKrdfJEwBnyPeWyxryG44
	 4Tegl/o4R8zVTtX/CMneJwh/5xZinKjAHvGmL4qErhM5OhSBp/W1kppQ9GTdSrNt7Lx5X
	 DfVZhurZlrNA7lv492WA0IN5NNyn7WDCx5BG6yRnFmI0wHNmiqHwX+dds/IVkBBjrGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6eugZql;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516E5606A322
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 01:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 516E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6eugZql
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so1417732a91.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 17:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796432857; x=1797037657; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
        b=K6eugZqlMyV4Pnz4420FvsJkus1p9yPOcXKqsT4A75jaLE5L1XIjzGmsJaJTRIb9U2
         QgaMylIGHhG/plirByQtCowMITkwj7pnrPDpsondp+tFYvz98cDyeYvxPj6QuS3CX1U6
         MQXd71Kqhn0DTw+9vUKlxL+R2SvMVv7GXoaM8qUi+brvPywS2E8xNQ5fAHk0GR8S4/DJ
         NSJkZY/9AqgT6JWB3SOfVxAWJciu36oU7oJmgBI4Jdkfk5N1yCQMPln7c+S+DD+XFuJ0
         dA+/1aQMJYSVv7PCoIL6QMWa3QOhkSCuPbaTQfQsDefsKA8hVd2wCKFFItWZM5QrNd2N
         3ghg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432857; x=1797037657;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2TNwM7Cc5HeW3s9LfufWTb+xpf+1IpxCF8B6Jtq3q4=;
        b=ax6fsySqF8lrRvc0LREdQSTYkp3uk01Ue88/cJLW+FcKu63DzY7g1EhJbaVJ2N77Vj
         rKk8VEOPxDB8aMWkQhiTJuDnEBTf6+hcSclAgMll8Fl4rlO123lsgOxSYl29fg9Ib9D+
         oJEjrrs1Nd8UMx//EYZjiQ0iKf2fRpizwa8BfWHsYoJu8USDFyeSAj+oAEEM5CPil8UM
         WIPc3g/7XXF6AwAthpLAgijXg4hKAD21dmlWiO6roKuq2vquQB9GlaCcESiRDOP96bUQ
         8yIlaTjOB/v29txRbK12gOvSlAxnMXr1IabCcp0hz53gqMuu1eqIGIGi2HbtIie50xaV
         LIzQ==
X-Forwarded-Encrypted: i=1; AL+hErG1TtMKEiyiOb4HAUTa/33SP2IdlwnugQobHZLbyBjClnASdcWZMZBHKUtBBbLof/XJLzNEPNUB@vger.kernel.org
X-Gm-Message-State: AB4q+uGu3ZyFyUlMTizNNd5zXjxdjFHLkIm/0M1pQ6TlLNBXKwI8FJ/g
	AZxhzwYBxl0ZjMljBkiXBAh9uf+xvP/3UR8wogfZWM/a3HRRdRd9uWvFzvU1cgfx/ssDHlBVpL8
	dRdX/mQ==
X-Received: from pjbcp19.prod.google.com ([2002:a17:90a:fb93:b0:3b1:81f8:3b10])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:45:b0:3ae:6fda:78b1
 with SMTP id 98e67ed59e1d1-3b5e0698daemr2918303a91.43.1796432856122; Fri, 04
 Dec 2026 17:07:36 -0800 (PST)
Date: Sat, 5 Dec 2026 10:07:35 +0900
In-Reply-To: <20261204163412.988198-1-luca.boccassi@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com>
Message-ID: <axNi4aU78yaigWx-@google.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: luca.boccassi@gmail.com
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> Hi Kuniyuki,
> 
> Is there any update on this series? It turns out it's something we really, really need in systemd as well...

Hmmm ... ??

I remember Christian and Lennart didn't want the filtering
capability with BPF and rather preferred just a socket option
for all or nothing.

What has been changed then ?  Any context ?
