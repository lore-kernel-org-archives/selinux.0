Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694774;
	b=gfCxt4lu/MuAauRgXESY2WdeYdT07FSMpq3cXJ94RD1heUxhgxlzsxS+dmAHz4x9YNG1
	 JAU4UvQXUevOUiJJIRmAY8DrVGQFkXsZNCTVJjl1ZOF1cpOxsbq5s328yDttWcD4nCV46
	 ACgGEVySKuCQFi/O66mTad8DSZKYmAQfkMZ3aSJ0UjtlQe1Mj1djvDV4C+9j18yc7PNGp
	 Jcgsnl5vuo+EPzpIVAMMDWHSgwIHLAi1CdG+ph1tbpq8uMpfeUsp1AmNFV5OpbnXFkBlE
	 zY+EzTDvMw1buD+fb8hUXiamMS/ZiOF+HXBvsevCnydiiRQES1++fqmaMSLUwWUwJEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZbO2gswYERTEiIMiCREuYFdUvBSK53sh/wAzAopLOZ0=;
	b=doLtm/hlH9INxDg/SePAPWGvRKa0z8VgJuaGg3yOIvF152n6qZ5mxnv2onnTarA4UByo
	 O18NgvlT95wvMiAp+ik3g3UH5FZQ6T1EM7a3ANZ0gbBi4tc9jWToLyPqlqjIiOYYQASzL
	 JgGRMWmZBG4w2QK7PpOeoG2hsV3sag0vTLMYlcyWrPkOpjhrsH/X0mbaEILM2fZvROpSg
	 r1aVlKskttYnUxK5b9QP1elh0c6wKUGLBRp6/gQoVSzrWlPfx6T+p+dVVN0PIDYPgN9Av
	 Ct76a1g6TuNBufP/UK8gRCVmkROEvxi0j2haR6ETQ8Clq0FrfDUbrRWGJk92bl9ym1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdSS3Nj6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79513606A31D;
	Tue,  8 Dec 2026 01:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdSS3Nj6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37F981F00936;
	Tue,  8 Dec 2026 01:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694773;
	bh=ZbO2gswYERTEiIMiCREuYFdUvBSK53sh/wAzAopLOZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZdSS3Nj6/qGRKqbjKDS43zHmdY0829VA/zq8uLOJmRwDlv8MZlAUsBOnGChua4rtc
	 tLcysVKmkCxYiFf9f54irqpnu3NQ5byxjX9jrX6Q7LTHhv2HNi/O+dhSkRVx6Fr6JQ
	 7okwttO+XdjsNeiPBNDhAPbk4YO3f+15CixWIJMcvhvXiPOTH5LTE7SZIVFlBF2ntF
	 +7nEmtORCrqoMHTb2gTaMYu6ZKI1sm5W9Br4pgMEseDU8pDjhIzHateHxU8bbRQjvQ
	 1ZBJbn1C9NDL3EJrmA2TnPys7mCjdT3Cs7J7z3NEt0l8zzTSLF1ttmXMj4bE54zKFY
	 5t7iYrJKm6/sA==
Message-ID: <sashiko-outbox-255569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 21/21] selftests/exec: test when a vfork() parent
 is woken up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-21-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-21-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 01:52:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/exec: unclosed ready pipe write end deadlocks killer()
  on error
- [Low] selftests/exec: PID use-after-reap race between waitpid() and
  killer()
--

commit 23767f2ac391c642d402bc0610b057c743b9ac75
Author: Christian Brauner <brauner@kernel.org>

selftests/exec: test when a vfork() parent is woken up

This commit adds a vfork-mm selftest under tools/testing/selftests/exec/ to
verify that a vfork() parent only resumes after its child has left the shar=
ed
mm on exec, exit, or being killed mid-exec.

> diff --git a/tools/testing/selftests/exec/vfork-mm.c b/tools/testing/self=
tests/exec/vfork-mm.c
> new file mode 100644
> index 0000000000000..43cdae8e1e7b3
> --- /dev/null
> +++ b/tools/testing/selftests/exec/vfork-mm.c
> @@ -0,0 +1,363 @@

[ ... ]

> +	if (read(tell, &pid, sizeof(pid)) !=3D sizeof(pid) ||
> +	    pipe2(ready, O_CLOEXEC))
> +		_exit(EXIT_FAILURE);
> +
> +	for (i =3D 0; i < READERS; i++) {
> +		pid_t reader =3D fork();
> +
> +		if (reader < 0)
> +			_exit(EXIT_FAILURE);
> +		if (reader =3D=3D 0) {
> +			prctl(PR_SET_PDEATHSIG, SIGKILL);
> +			if (getppid() !=3D helper)
> +				_exit(EXIT_FAILURE);
> +			stat_reader(pid, ready[1]);
> +		}
> +	}
> +	for (i =3D 0; i < READERS; i++) {
> +		if (read(ready[0], &c, 1) !=3D 1)
> +			_exit(EXIT_FAILURE);
> +	}

[Severity: Low]
Can this read() loop deadlock if a stat_reader() child fails before writing
its readiness byte?

Neither killer() nor the surviving stat_reader() children close ready[1], so
read(ready[0], &c, 1) never sees EOF when a reader exits early.  Because
go[1] is never written or closed, the vfork() child stays blocked in
read(go, &c, 1) and the parent hangs in vfork() until the harness times out.

Closing ready[1] in killer() after the fork loop and in stat_reader() right
after write(ready, "", 1) lets read() see EOF and fail cleanly.

[ ... ]

> +		pid =3D vfork_exec_tid(tell[1], go[0], self->tid);
> +		/* Look before anything else. */
> +		size =3D mm_size(pid);
> +		ASSERT_GT(pid, 0);
> +		kill(pid, SIGKILL);
> +		ASSERT_EQ(waitpid(pid, &status, 0), pid);
> +		kill(helper, SIGKILL);
> +		ASSERT_EQ(waitpid(helper, NULL, 0), helper);

[Severity: Low]
Could reaping pid before stopping helper allow killer() to send SIGKILL to a
recycled PID?

If the child finishes exec and wakes the parent before helper issues
kill(pid, SIGKILL), the parent can reap pid while helper is still running:

parent                              helper
vfork_exec_tid() returns pid
mm_size(pid)
kill(pid, SIGKILL)
waitpid(pid, &status, 0)
(pid is reaped and recycled)
                                    FUTEX_WAIT returns
                                    kill(pid, SIGKILL)  <-- wrong process
kill(helper, SIGKILL)

Killing and reaping helper before calling waitpid(pid, &status, 0) keeps pid
pinned until helper has exited.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D21
