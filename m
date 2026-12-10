Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B305606A329
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zmDDTNUG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0RfHaL5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B79C81E85;
	Thu, 10 Dec 2026 11:51:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9z_l0A6MhU7j; Thu, 10 Dec 2026 11:51:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 85D4A81F80
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796903476;
	b=tARXZoeoEAywX6yFrTesalhYPvcalOc0GYfNFBZgloJ6kdtTGPMrPUIeqo4YwdTAWZwO
	 Ndo2K3mTJ7Jf4pw3RQDX87e6Yb4xhLnuKDkGJQrTT89/Zfi953TR3+uPZ2ztDG1lV/5R0
	 e7czf3iQBKNiKYTMddha7Gh/cfAifX7H/p4VzeUEmNIXCKfe5izl20xmrM1kjc+MsUMXL
	 UpVIPNXSTac6ZPANZwWLwNb7YZxdS1S48i2mGPsto9NbgYLcnJk3vDUb/U8zHAetqAMUk
	 LbCKqynSXYqH1pmn8oEQq1x3X3IN7V+saLigMBhUqHw/QtxA1rxSUJNkd/LtLgN3jCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903476;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=itwy4tyOc5LMIIAoaz0QzS6QTOcwH8oqZl8Oq+2wmWw=;
	b=RmLa/4/KesTXXP42TPp4IYR58y5pHHIVkGRfoY4PPHNQO/P0JfI0Q1djY9jgWF36R4yG
	 GqPGkNfMmSKxr5zS6fft/tjQTfVkgCzw+eyazpVHgkjB9YA5oggpqrKEWT+Opwp07rDbA
	 BRT98zHjWRb6HN0znRUHkl2nQmK8IEQHItRyPqVl7es9brtArnbxsa59pbKAloFzXsDUM
	 1XEllDjfyei4mo3ryeD5WIPNtX85DFR+NleionP+MOjWZA2vLe0s7uXKbg2YgLs+iW3rD
	 0K830Z/tD87TI2GtEdwl6VbgfoVPc7B2racg0X1/bqgzvQNz3znNuQG6McgiobMewTw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796903476;
	bh=itwy4tyOc5LMIIAoaz0QzS6QTOcwH8oqZl8Oq+2wmWw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zmDDTNUG6+SEWt1+VxtxK+roNhs5YF4DU9otIl0KGIjayTLG4RpB8IXhhAJSbNHVA
	 omKSmsOvmPj9Rme8fV9mv0+eRGkKQb7yGhNMBI5rzT1i+KNFkEb0eESReeKu7veDNe
	 9woLPK5ZNvyJzVARFShLVTl/cN4OXOjz+gkAIH6LWmWNMdJOtgRkbUIaxNhlaA/RXf
	 okd97b67fc0vBl9emjABGZUur72rml4GBhBc1Uku3OATf7PlWD1WBBWMIqEtB8aUiA
	 RJxrNmsWYqPb8rbTeF0AXlUHFecJmhkHFuh9mirSIPpofnBcO5uRJ6I/NkQq2sa0TO
	 k+4O77l4LHw7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 85D4A81F80;
	Thu, 10 Dec 2026 11:51:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D9F1F47A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:51:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CB5A3405D0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:51:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R1zwk2w-1Sct for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:51:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F388340081
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=c0RfHaL5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F388340081
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:51:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 075C662763;
 Thu, 10 Dec 2026 11:51:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6601F00A12;
 Thu, 10 Dec 2026 11:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796903471;
 bh=itwy4tyOc5LMIIAoaz0QzS6QTOcwH8oqZl8Oq+2wmWw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=c0RfHaL5we6zJil3yuW2RkfQ2Ic/i3SuLDpcHvCDnX6GfqZ2uqflcqtBsWEvjb8gK
 w+/9fMpOD43dytUW8BacxZhHyje43LI9Q9kaKVz6i2KGb7rVixa0MBRpld43OJWXDl
 c8fYydL1UBksvifnf8Hkwns3sxZlOL9gpkF2sLywra3hujKLGXnJCufrP0Q1BxOZH9
 N4KHXIvnomKgBDtSeo2rgqwUKFkGU6abFCs74wtFZoKylnvlQY9ETiP2oDSvbz01L9
 C5jsZ4UjKxLcPLAMzoe12cDsIlINnQsCPhdQn4aqQkUnPMrAvqQjar6WG0/xVPj0OV
 g9dMKMCQhqHFg==
Date: Thu, 10 Dec 2026 11:51:09 +0000
From: Yixun Lan <dlan@kernel.org>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>
Subject: Re: [PATCH v2 4/6] ufs: add SpacemiT K3 UFS host controller driver
Message-ID: <20261210115109-GKD94693@kernel.org>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
 <20261209-k3-pico-itx-add-ufs-support-v2-4-e56f07aec547@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-4-e56f07aec547@baylibre.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

Thank you for working on UFS support for U-Boot side.

On 10:03 Wed 09 Dec     , Julien Stephan wrote:
> Add support for the UFS host controller found on the SpacemiT K3
> SoC. The controller needs vendor specific M-PHY bring-up, UniPro
> attribute tuning before link startup and analog tuning around the
> power mode change. The M-PHY supports up to HS-G3 on two lanes.
> 
..
> Ported from the Linux driver posted by Yixun Lan [1], keeping its naming
> and structure to ease comparison; the hibernate, event and PM hooks are
> left out as U-Boot does not use them.

I've just posted a v11 of UFS driver for Linux kernel, Can you sync
with that version? most of the changes are trying to address
concerns raised by sashiko.. but the most notable one is rework of
 ufs_spacemit_pwr_change_notify()

https://patch.msgid.link/20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org
> 
> Link: https://patch.msgid.link/20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org [1]
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
>  drivers/ufs/Kconfig        |  11 ++
>  drivers/ufs/Makefile       |   1 +
>  drivers/ufs/ufs-spacemit.c | 443 +++++++++++++++++++++++++++++++++++++++++++++
>  drivers/ufs/ufs-spacemit.h |  64 +++++++
>  4 files changed, 519 insertions(+)
> 


-- 
Yixun Lan (dlan)
