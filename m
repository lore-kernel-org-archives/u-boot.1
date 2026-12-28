Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D47606A687
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 12:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ryIky7ba;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=mclsAsSh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D6DAF80C68;
	Mon, 28 Dec 2026 12:07:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OXexXl-m7tcR; Mon, 28 Dec 2026 12:07:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D6FBF80C3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798459654;
	b=GR4fIm5ji+c96vAY41WE5nZVygxRGSLsnpdib1gvBq0drE8JZN1ZgVbkgVZ1loaaljXD
	 rAozKXsW3MAb6kK6zGOGnuawXAdkpjtwMy09o1jHr5jtJVFNS91FkKPWvQMIiSGrEQzsB
	 YFShhDuOF5VicagH2ROx5huaUsYl+CW9BAtcL9ziCiZ3UgWMfi7oxNOzde8EtCu0SvDPM
	 7lmPdpYmge0kOl2ZbRtcOJxhktfQ+TKJlBDEENg409BC7ZopZ4J0mF5ZEWf+EPs8VXPz6
	 NqNNZA3AqnKWn9VOAXfqpEZB9A2WzA+R7PzZUCYb5GlyJYGK20wG1GtSLye+UloY8zA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798459654;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DddDY5KGxt+jvTxb3mSLJlkONdQbbPZvQOoE8TH3gVo=;
	b=bU0Oafojrr3lX4xtKQne7lLdQ/5uccogBIKDut6TqbRKsjY11o9nwrvScbH5mJtOnCWe
	 CzOoJjlEZieNGHGVZvynfevLIn89YIW/ygmmZzUDxy/m7FRxOxQwRXAGGWDlB6688JdmU
	 4gPgYFbMo5Zumwr27ElqTc0eCiqknYt5WxOeMy9Tb9IjGzLH+eW0cBk6bCa4+SyzDgyKu
	 8pUAy/hGRpv72OpBuMrrh3FYyxKAcZBqtjoI0aqQirf9W3rfX2WKBiueG5EfqTMALHico
	 LatDI/q+4t9+ZJz8//4LKJNWK7BrPyune7s9m6xNPFRXgl0kAu/4hTCWe3HPeOgSqOQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798459654;
	bh=DddDY5KGxt+jvTxb3mSLJlkONdQbbPZvQOoE8TH3gVo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ryIky7ba4EYvnChR1q8Mjb/z0yQ4OqCEk+QKVhUu0LNokKboxpF8wJG0Yqo+XTUWw
	 +QM1G4FNpNc5Ly7Xodt+a5fe3ew9g/fZ0FZzmo8FJ4bpHvWAN9kaEJbnAAAWxa2hsG
	 bKk8KXIpf0FGGzOB4OeRQ3fFrGJvEN5ntChiZ0nisFnc18sNEuXTRhGGsm5qxFvlxP
	 FXKCZSIUc+jE7YPjuDkEDlYuecnSZc06IRtkuzYXgN8rq2n51tB8NSsS2re9marTf7
	 pSi1tD//bMXKUbQS8n7HmWf9Sj7ysd2kWUmfVC4FQgoemYlx5IeKm+cd7b6lEp+gwy
	 d0T9rtXyBCHUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D6FBF80C3D;
	Mon, 28 Dec 2026 12:07:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 397AF1A6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 08:33:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1FC724043A
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 08:33:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aZYpR5-Ud9WY for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 08:33:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 592BE4043E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
X-Greylist: delayed 933 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 28 Dec 2026 08:33:32 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=mclsAsSh
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.45z1mb1nyvafxb0=79im3peskyn8=uj37960xc2pc6e@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 592BE4043E
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 08:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798445914; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=DddDY5KGxt+jvTxb3mSLJlkONdQbbPZvQOoE8TH3gVo=;
 b=mclsAsShCfWwuI5ToYbLvvZ9FJh7cXFKBqiN59D6VJsuPashp15hobh5aSvaz8XleMr2a
 W+M2nM6jnn7V+8qPF+ofs2AllaBYCffLkhMVWzQBxFkePtSJ/bZRk/dcyzNTGEKYnhD9aEB
 Yi45May+NwH82hgEO7P36L8s/KrFLb+RZ4ens0bmoL+Kr2VlOmFbHezD0wXzQ8s2e+ukqtw
 3KvVit3pWtLqaJVv+NdGxAKbY8/uFONUZDH4BdYN6pbb++jB5TF8obuxSF0N3/3vwNgVUHH
 YVk4RjpMvbnqHWdfcGPDbisRsVrKVI/iYmTvA4CcajECOjpqy9wqaVkoWCmw==
Received: from [10.145.253.50] (helo=[10.157.238.111])
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xi5vI-FnQW0hPklnI-7yfA; Mon, 28 Dec 2026 08:17:41 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] common: dfu: move pci endpoint setup to common/dfu.c
From: Anshul Dalal <anshul@vominov.com>
To: Aksh Garg <a-garg7@ti.com>
Cc: trini@konsulko.com, lukma@nabladev.com, mkorpershoek@kernel.org, 
 michal.simek@amd.com, james.hilliard1@gmail.com, neil.armstrong@linaro.org, 
 quentin.schulz@cherry.de, marek.vasut+renesas@mailbox.org, 
 visitorckw@gmail.com, u-boot@lists.u-boot-project.org, danishanwar@ti.com, 
 s-vadapalli@ti.com
In-Reply-To: <20261222121651.2364425-2-a-garg7@ti.com>
References: <20261222121651.2364425-1-a-garg7@ti.com>
 <20261222121651.2364425-2-a-garg7@ti.com>
Date: Mon, 28 Dec 2026 13:47:17 +0530
Message-Id: <179844583768.837140.2130287767116394213.b4-review@b4>
X-Mailer: b4 0.15.2
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476s1b8FrE4J0
X-smtpcorp-track: 2JOR3MvCdEhh.BsOHiYvw2U0O.sthfYQ79bZ9
X-Mailman-Approved-At: Mon, 28 Dec 2026 12:07:30 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 17:46:49 +0530, Aksh Garg <a-garg7@ti.com> wrote:
> diff --git a/common/Makefile b/common/Makefile
> index d62ea34599e..6f088b20aef 100644
> --- a/common/Makefile
> +++ b/common/Makefile
> @@ -56,7 +56,9 @@ obj-$(CONFIG_$(PHASE_)BLOBLIST) += bloblist.o
>  
>  ifdef CONFIG_XPL_BUILD
>  ifdef CONFIG_SPL_DFU
> -obj-$(CONFIG_DFU_OVER_USB) += dfu.o
> +ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_SPL_PCI_DFU),)

This might lead to size growth for SPL, has that been validated?

>
> diff --git a/common/dfu.c b/common/dfu.c
> index 1af8194139c..cc297da14bb 100644
> --- a/common/dfu.c
> +++ b/common/dfu.c
> @@ -118,3 +122,53 @@ err_detach:
> [ ... skip 26 lines ... ]
> +		pr_err("Failed to write header: %d\n", ret);
> +		return ret;
> +	}
> +
> +	bar.barno = BAR_0;
> +	bar.phys_addr = (phys_addr_t)CONFIG_VAL(PCI_DFU_SPL_LOAD_FIT_ADDRESS);

Does this mean the binaries over 'dfu pci' are loaded at this hardcoded address?

If so, it would be better to make it user configurable by an env or as an
argument to the command itself.

For SPL, can we reuse SPL_LOAD_FIT_ADDRESS here?

>
> diff --git a/include/dfu.h b/include/dfu.h
> index 80593a906fd..31b86073df4 100644
> --- a/include/dfu.h
> +++ b/include/dfu.h
> @@ -449,6 +449,22 @@ static inline void dfu_set_defer_flush(struct dfu_entity *dfu)
>   */
>  int dfu_write_from_mem_addr(struct dfu_entity *dfu, void *buf, int size);
>  
> +#if CONFIG_IS_ENABLED(PCI_DFU)
> +/**
> + * pci_dfu_setup() - configure PCI EP controller for DFU and start the link
> + *
> + * @controller_index: index of the PCI EP controller to configure
> + *
> + * Return: 0 on success, negative errno on failure
> + */
> +int pci_dfu_setup(int controller_index);
> +#else
> +static inline int pci_dfu_setup(int controller_index)
> +{

This else block is redundant here as all the invocations are already #ifdef
guarded on PCI_DFU being enabled.

-- 
Anshul Dalal <anshul@vominov.com>
