Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329143;
	b=RXZqpwZ1aFpGH97qs6Gu4EFqvS3H6RuFw0i34Y6tfcY0LNIxbmAVfcO8+2zsY0nsuqk0
	 ULagZlFq57lu3YCv0S9H62UtgQNsh56vZq42uS8njJ7ugbfzsRdkKFp3Gb3ThKUFwt3VS
	 RP1QybTvxMsI8LuVywB9o74OpvWAl9KqCgmyb9/x4FKABeVbOyEUMRf1Yjg2LDLWARWwh
	 kpd3BKGHowAXbnx7OU8lqJNJpsKOdPUN2CLXAfvoLbaACp0ypBMXqCbF0dfCQlMf3QjuJ
	 K8Aw65wzlAGu5ivxKh8azGZa+iv6eBE6kg40xOsufugVot9SxMCnwtqAU2CdjKXd9Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329143;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J+bzAD4hskaID6bG/zxYp4tBEohXDQOMTPO2ke6mB6U=;
	b=c5jsajyhRC9eVCXNfmI2/6QUfE3ZjJ/PO43jk6bhuuWrd6T8i9qSwzwyh/NimNxCMpXT
	 nQ4cV/ysP4cMQGWMeUmn1Y5crf8Wgv2lpr/5DoW/iMvoPGPbmIeUJfJ7tdKUl+xJro9q2
	 +r/iZE0RS7lKj4pvYFbERZP5nnPQndk4ksYsgmMmxR/rwP5hf3QDvbqQEhPVSbsbNu5p4
	 D4Vn/foRRxUTJCEQUZdlr2n9ofprA+laVml32KZaTWl/RgWKIlJnfUdbvqGE9hsP4rDmH
	 FWA7s2ryt0wTnohUMLSqtR7y/b8PcpsIBEtp7CcNzj7udNU9KDlNkFmgqZbxC6I7Dcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baecji9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BB1606A322;
	Thu,  3 Dec 2026 20:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baecji9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E2A41F000CE;
	Thu,  3 Dec 2026 20:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329143;
	bh=J+bzAD4hskaID6bG/zxYp4tBEohXDQOMTPO2ke6mB6U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=baecji9hyl0aU0EfM82Z/3L3X7oOv9SU09cpqEJLsH2ZYFiWhTlRPmBv64EM4Unwu
	 j+WnbfgJxAPOm72TsQKgULVmAj6YNybA4G5c3twnm2BJWvIO195yt0feKGJT+jypzZ
	 Bdc+m2z/8w+ewBwGMmloa7QrR5xUm+ASYwAEsrx3ziAXr0vpL7J/X9cZN+EmECEFNn
	 pewtaWV9oxfKtnPgnAZ2hwdWJUJlcGuaX7dmXzKlcmUmklE+DiOGREfnGG0l+Juaak
	 bMr/N6Fl1AKm4YXqtiLMqW2uH01rM2YpvUaVfAfFMR7/9jNkIlZreU6+3SHmdvsjFe
	 T2yVx1CfmkMRQ==
Date: Thu, 3 Dec 2026 14:18:58 -0600
From: "Serge Hallyn (AMD)" <sergeh@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Jann Horn <jannh@google.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org,
	selinux@vger.kernel.org, Kees Cook <kees@kernel.org>,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH RFC 04/19] perf: copy ioctl arguments without ctx->mutex
 held
Message-ID: <axHOsq0ohP5JnXEP@shallyn-amd>
References: <20261124-work-exec-update_lock-v1-0-e489035395b8@kernel.org>
 <20261124-work-exec-update_lock-v1-4-e489035395b8@kernel.org>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-work-exec-update_lock-v1-4-e489035395b8@kernel.org>

On Tue, Nov 24, 2026 at 11:58:27PM +0100, Christian Brauner wrote:
> perf_ioctl() calls _perf_ioctl() with the mutex of the event's context
> held and a number of commands access userspace from there:
> 
> - PERF_EVENT_IOC_PERIOD copies the period from userspace.
> 
> - PERF_EVENT_IOC_ID copies the id to userspace.
> 
> - PERF_EVENT_IOC_SET_FILTER copies the filter string from userspace.
> 
> - PERF_EVENT_IOC_QUERY_BPF copies the query from userspace and the ids
>   of the programs back.
> 
> - PERF_EVENT_IOC_MODIFY_ATTRIBUTES copies the attributes from userspace.
> 
> This is the same problem as for read(). If one of them faults the mutex
> is held for as long as the fault takes and an exec of the task the event
> counts for hangs with exec_update_lock held:
> 
>   locks held by perf-ioctl/217:
>    #0: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_ctx_lock_nested+0x18f/0x360
>   locks held by exec-task/216:
>    #0: (&sig->cred_guard_mutex){+.+.}-{4:4}, at: bprm_execve+0xb7/0x1400
>    #1: (&sig->exec_update_lock){++++}-{4:4}, at: begin_new_exec+0xa4b/0x2df0
>    #2: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_exec+0x17e/0xe40
>   locks held by stat-reader/218:
>    #0: (&p->lock){+.+.}-{4:4}, at: seq_read_iter+0xc5/0x1280
>    #1: (&sig->exec_update_lock){++++}-{4:4}, at: do_task_stat+0x13b/0x2870
> 
> Copy what comes from userspace before the mutex is taken and what goes
> to userspace after it has been dropped.
> 
> PERF_EVENT_IOC_QUERY_BPF doesn't need the mutex. The programs of a
> tracepoint are protected by bpf_event_mutex. So call
> perf_event_query_prog_array() before the mutex is taken.
> 
> Fixes: 2e498d0a74e5 ("perf: Add support for event removal on exec")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>

> ---
>  kernel/events/core.c | 93 ++++++++++++++++++++++++++++++++--------------------
>  1 file changed, 57 insertions(+), 36 deletions(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index f00eeded212c4..5f648e00ae661 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -6635,14 +6635,25 @@ static inline bool is_perf_file(struct fd f)
>  
>  static int perf_event_set_output(struct perf_event *event,
>  				 struct perf_event *output_event);
> -static int perf_event_set_filter(struct perf_event *event, void __user *arg);
> +static int perf_event_set_filter(struct perf_event *event, char *filter_str);
>  static int perf_copy_attr(struct perf_event_attr __user *uattr,
>  			  struct perf_event_attr *attr);
>  static int __perf_event_set_bpf_prog(struct perf_event *event,
>  				     struct bpf_prog *prog,
>  				     u64 bpf_cookie);
>  
> -static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned long arg)
> +/*
> + * What perf_ioctl() copies from userspace before it takes ctx->mutex and
> + * what it copies back once it dropped it.
> + */
> +struct perf_ioctl_data {
> +	u64			value;
> +	char			*filter;
> +	struct perf_event_attr	attr;
> +};
> +
> +static long _perf_ioctl(struct perf_event *event, unsigned int cmd,
> +			unsigned long arg, struct perf_ioctl_data *data)
>  {
>  	void (*func)(struct perf_event *);
>  	u32 flags = arg;
> @@ -6665,22 +6676,11 @@ static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned lon
>  		return _perf_event_refresh(event, arg);
>  
>  	case PERF_EVENT_IOC_PERIOD:
> -	{
> -		u64 value;
> +		return _perf_event_period(event, data->value);
>  
> -		if (copy_from_user(&value, (u64 __user *)arg, sizeof(value)))
> -			return -EFAULT;
> -
> -		return _perf_event_period(event, value);
> -	}
>  	case PERF_EVENT_IOC_ID:
> -	{
> -		u64 id = primary_event_id(event);
> -
> -		if (copy_to_user((void __user *)arg, &id, sizeof(id)))
> -			return -EFAULT;
> +		data->value = primary_event_id(event);
>  		return 0;
> -	}
>  
>  	case PERF_EVENT_IOC_SET_OUTPUT:
>  	{
> @@ -6695,7 +6695,7 @@ static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned lon
>  	}
>  
>  	case PERF_EVENT_IOC_SET_FILTER:
> -		return perf_event_set_filter(event, (void __user *)arg);
> +		return perf_event_set_filter(event, data->filter);
>  
>  	case PERF_EVENT_IOC_SET_BPF:
>  	{
> @@ -6729,19 +6729,9 @@ static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned lon
>  		return 0;
>  	}
>  
> -	case PERF_EVENT_IOC_QUERY_BPF:
> -		return perf_event_query_prog_array(event, (void __user *)arg);
> -
> -	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES: {
> -		struct perf_event_attr new_attr;
> -		int err = perf_copy_attr((struct perf_event_attr __user *)arg,
> -					 &new_attr);
> +	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES:
> +		return perf_event_modify_attr(event, &data->attr);
>  
> -		if (err)
> -			return err;
> -
> -		return perf_event_modify_attr(event,  &new_attr);
> -	}
>  	default:
>  		return -ENOTTY;
>  	}
> @@ -6758,6 +6748,7 @@ static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
>  {
>  	struct perf_event *event = file->private_data;
>  	struct perf_event_context *ctx;
> +	struct perf_ioctl_data data;
>  	long ret;
>  
>  	/* Treat ioctl like writes as it is likely a mutating operation. */
> @@ -6765,10 +6756,46 @@ static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
>  	if (ret)
>  		return ret;
>  
> +	/*
> +	 * A copy from or to userspace can sleep in a page fault. Don't hold
> +	 * ctx->mutex for it.
> +	 */
> +	data.filter = NULL;
> +	switch (cmd) {
> +	case PERF_EVENT_IOC_PERIOD:
> +		if (copy_from_user(&data.value, (u64 __user *)arg,
> +				   sizeof(data.value)))
> +			return -EFAULT;
> +		break;
> +
> +	case PERF_EVENT_IOC_SET_FILTER:
> +		data.filter = strndup_user((void __user *)arg, PAGE_SIZE);
> +		if (IS_ERR(data.filter))
> +			return PTR_ERR(data.filter);
> +		break;
> +
> +	case PERF_EVENT_IOC_QUERY_BPF:
> +		/* Looks at the tracepoint's programs under bpf_event_mutex. */
> +		return perf_event_query_prog_array(event, (void __user *)arg);
> +
> +	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES:
> +		ret = perf_copy_attr((struct perf_event_attr __user *)arg,
> +				     &data.attr);
> +		if (ret)
> +			return ret;
> +		break;
> +	}
> +
>  	ctx = perf_event_ctx_lock(event);
> -	ret = _perf_ioctl(event, cmd, arg);
> +	ret = _perf_ioctl(event, cmd, arg, &data);
>  	perf_event_ctx_unlock(event, ctx);
>  
> +	kfree(data.filter);
> +
> +	if (!ret && cmd == PERF_EVENT_IOC_ID &&
> +	    copy_to_user((void __user *)arg, &data.value, sizeof(data.value)))
> +		return -EFAULT;
> +
>  	return ret;
>  }
>  
> @@ -12367,14 +12394,9 @@ perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
>  	return ret;
>  }
>  
> -static int perf_event_set_filter(struct perf_event *event, void __user *arg)
> +static int perf_event_set_filter(struct perf_event *event, char *filter_str)
>  {
>  	int ret = -EINVAL;
> -	char *filter_str;
> -
> -	filter_str = strndup_user(arg, PAGE_SIZE);
> -	if (IS_ERR(filter_str))
> -		return PTR_ERR(filter_str);
>  
>  #ifdef CONFIG_EVENT_TRACING
>  	if (perf_event_is_tracing(event)) {
> @@ -12399,7 +12421,6 @@ static int perf_event_set_filter(struct perf_event *event, void __user *arg)
>  	if (has_addr_filter(event))
>  		ret = perf_event_set_addr_filter(event, filter_str);
>  
> -	kfree(filter_str);
>  	return ret;
>  }
>  
> 
> -- 
> 2.53.0
> 
