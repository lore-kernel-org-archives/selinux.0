Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563498;
	b=BfJ2NBzdFrlbhWchnS8tBFL2pRt7ZmzCx1qHEZ3uHUXByo7WtKCGLgEFJe/I/5K65bNb
	 r0usGRQPx8QQ4eD+yhCt1jZ6RCsHJtawaC95kwOiUEILyho1QKdSCW96SjPX5JPC6GRw+
	 xJVlPrR5md5l1QIUCYJRLhWDyI3w1SxYs48HoTN8pfyU1iweAcnqyJ1IoirlAjucdNorA
	 h+PKA+5QPfSrMUq5s/x43mzCkdarBTafbNdP5sX4JUODae7uJRo3pcuNcZyGpABxwVBN7
	 WY9plbLbZQgCoQADfvL4CiavwUYfA1ibGDjj+LSds9kKtIcHbwaSDtSHxU+qQ0afAuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OiAPUz/25DeCmUlmTXN53W5e/qkQOypwns7uVyv+nTU=;
	b=QavQ15h+j8ftp19nl55/OK5QCCHCFlnF6n/3lG2+gcZqE3TixWm2W7oq0v2NdCrm6SFB
	 3XUGnXy7gA+P4nq3pe2SGVjAjEpNNO2IuS2otJBuPRONaqfSzF39B1rihTlr+qRyuMWds
	 VW7Vmi+ZDIjc72M59AKsvSgXahpo6esiDUUHLDdmfK/VbbKK5ksS9kNCnu5pd37CsbjH/
	 50zFEsLXnEvkf5M+wOFZgHc36ShqbU3AFJYQVQCy+UUJWsGwd3Sfrd1pjROI6ANTsP+xA
	 r1kClcex+CziiunqMt3IBoOn93X5EFLKLm+P7cbqluhgHnO3s6226Ccv+zYK6aA8qBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSXqp0JG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61557606A686;
	Tue, 29 Dec 2026 16:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSXqp0JG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C41E11F000D9;
	Tue, 29 Dec 2026 16:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563498;
	bh=OiAPUz/25DeCmUlmTXN53W5e/qkQOypwns7uVyv+nTU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=dSXqp0JGTrdMu7JobEvOLEI/b61JjtNEBLZU102rxBCgeVvsadTYL7KCAYpRTnaHe
	 xdS++dzKyyMXq0YxpXdg3v/stDja2iwoba4VbBN5tlRirDicB5BVyqgF7ULWtURyEI
	 6/YubRWvRQ61s7koIunVkwL3Ty9ZeGoHlXMFu3dDFJoNDP6sSgQeJrbWyxvYhofsDE
	 pb6tSbqxcmglGb0/DCdmJd5NA2Kgl8lZh2ct75M5w5VOs9zm8SfgEO1qG9e9HPO14r
	 dtlgpwhy6IFaR/fNgmwNm2i71MPtKFuEZTRF8UrDsuNtAv+Ll2C69JjO3wPOCaQgCh
	 RDOR7XFfd6wMQ==
Message-ID: <sashiko-outbox-291861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/14] SUNRPC: Destroy RPCSEC_GSSv3 child handles with
 their parent
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-9-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-9-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 16:58:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] sunrpc: sunrpc_cache_unhash_matching() full-cache lock and
  quadratic rescan
- [Medium] sunrpc: sticky has_children causes zero-match full-table
  scans on DESTROY
- [Medium] sunrpc: gss3_create_child() misses cache flush race by
  skipping rsc_gone()
--

commit 144b2439cac3415742f92ce3b66258a6222ce16a
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

SUNRPC: Destroy RPCSEC_GSSv3 child handles with their parent

This commit adds sunrpc_cache_unhash_matching() and calls it during
RPC_GSS_PROC_DESTROY to remove RPCSEC_GSSv3 child contexts from rsc_cache
whenever their parent or inner context is destroyed.

> diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svca=
uth_gss.c
> index 7799ce23914f4..9214e884ed559 100644
> --- a/net/sunrpc/auth_gss/svcauth_gss.c
> +++ b/net/sunrpc/auth_gss/svcauth_gss.c

[ ... ]

> @@ -2061,6 +2088,9 @@ static int gss3_create_child(struct cache_detail *c=
d, struct rsc *parent,
> =20
>  	rscp =3D rsc_update(cd, &rsci, rscp);
>  	status =3D 0;
> +	if (rscp && (test_bit(CACHE_CLEANED, &parent->h.flags) ||
> +		     (inner && test_bit(CACHE_CLEANED, &inner->h.flags))))
> +		sunrpc_cache_unhash(cd, &rscp->h);
>  out:
>  	rsc_free(&rsci);
>  	if (rscp)

[Severity: Medium]
Can this open-coded CACHE_CLEANED check miss a racing rsc_cache flush?

CPU0 (write_flush)                CPU1 (gss3_create_child)
cache_advance_flush_time(cd)
  cd->flush_time =3D now
                                  rsc_update(cd, &rsci, rscp)
                                    cache_fresh_locked()
                                      last_refresh =3D flush_time + 1
                                  test_bit(CACHE_CLEANED, parent)
                                    -> false  <-- child left hashed
cache_flush()
  unhashes parent/inner
  skips child (last_refresh > flush_time)

The child then stays in rsc_cache until expiry_time, pinning references on
the flushed parent, inner context, mechctx, and credentials, and the parent
can no longer be destroyed by the client to evict it.  Reusing the existing
rsc_gone(cd, parent) || rsc_gone(cd, inner) helper handles inner =3D=3D NUL=
L and
checks cache_is_expired() (including flush_time >=3D last_refresh), closing
this window.

[ ... ]

> @@ -2534,6 +2564,8 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
>  			goto auth_err;
>  		/* Delete the entry from the cache_list and call cache_put */
>  		sunrpc_cache_unhash(sn->rsc_cache, &rsci->h);
> +		if (READ_ONCE(rsci->has_children))
> +			gss3_destroy_children(sn->rsc_cache, rsci);
>  		goto complete;
>  	case RPC_GSS_PROC_DATA:
>  		rqstp->rq_auth_stat =3D rpcsec_gsserr_ctxproblem;

[Severity: Medium]
Does checking the sticky has_children flag cause unnecessary zero-match
full-table scans when no live children remain?

gss3_create_child() sets parent->has_children and inner->has_children
permanently before child insertion even succeeds and never clears them,
ignoring parent->nchildren (which rsc_release_ctx() already decrements).
During multi-principal teardown, destroying the parent context frees the
child first, so destroying the inner context right afterward always walks
all 1024 buckets under cd->hash_lock without dropping the lock once,
stalling concurrent rsc_cache misses, updates, unhashing, and cache_clean().

Checking a live child count such as parent->nchildren (and an equivalent
counter for inner) would avoid scanning when no children are left.

> diff --git a/net/sunrpc/cache.c b/net/sunrpc/cache.c
> index cde7800c0ed8e..d819ff9148067 100644
> --- a/net/sunrpc/cache.c
> +++ b/net/sunrpc/cache.c
> @@ -1925,6 +1925,40 @@ void sunrpc_cache_unhash(struct cache_detail *cd, =
struct cache_head *h)
>  }
>  EXPORT_SYMBOL_GPL(sunrpc_cache_unhash);
> =20
> +/**
> + * sunrpc_cache_unhash_matching - remove the entries a test selects
> + * @cd: cache_detail to search
> + * @match: returns true for an entry to remove; called under the hash
> + *	lock, so it must not sleep
> + * @data: passed to @match
> + *
> + * Walks the whole cache, so is meant for rare events.
> + */
> +void sunrpc_cache_unhash_matching(struct cache_detail *cd,
> +				  bool (*match)(struct cache_head *h,
> +						void *data),
> +				  void *data)
> +{
> +	struct cache_head *ch;
> +	int i;
> +
> +	spin_lock(&cd->hash_lock);
> +	for (i =3D 0; i < cd->hash_size; i++) {
> +restart:
> +		hlist_for_each_entry(ch, &cd->hash_table[i], cache_list) {
> +			if (!match(ch, data))
> +				continue;
> +			sunrpc_begin_cache_remove_entry(ch, cd);
> +			spin_unlock(&cd->hash_lock);
> +			sunrpc_end_cache_remove_entry(ch, cd);
> +			spin_lock(&cd->hash_lock);
> +			goto restart;
> +		}
> +	}
> +	spin_unlock(&cd->hash_lock);
> +}
> +EXPORT_SYMBOL_GPL(sunrpc_cache_unhash_matching);

[Severity: High]
Can sunrpc_cache_unhash_matching() hold cd->hash_lock for too long and turn
remote RPC_GSS_PROC_DESTROY calls into quadratic rescans?

The loop holds cd->hash_lock continuously across all non-matching buckets
without dropping the lock or calling cond_resched().  Whenever a match is
removed, it relocks and jumps back to restart at the bucket head; because
sunrpc_cache_add_entry() prepends new entries with hlist_add_head_rcu(),
K non-matching entries ahead of M matching children cause O(K * M)
iterations under cd->hash_lock.

Because rsc_hash() uses unkeyed hash_mem() and RPC_GSS_PROC_CREATE returns
the child handles to the client, a remote peer can compute the bucket,
prepend colliding miss entries via gss_svc_searchbyctx(), and trigger this
scan via RPC_GSS_PROC_DESTROY.  Long holds on cd->hash_lock stall not only
rsc_cache updates but also cache_clean() across all sunrpc caches and net
namespaces, since cache_clean() acquires hash_lock while holding the global
cache_list_lock.

Because sunrpc_cache_unhash() returns void, concurrent RPC_GSS_PROC_DESTROY
calls for the same handle can also run gss3_destroy_children() at the same
time.  In addition, GSS3_MAX_CHILDREN caps parent->nchildren but does not
bound how many children across different parents reference a shared inner
context.

Tracking active children on per-parent and per-inner lists in struct rsc
would make teardown O(children) without exporting a full-table spinlock
scan from the sunrpc cache core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D8
