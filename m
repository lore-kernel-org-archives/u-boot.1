Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B26606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f+Ht6s6B;
	dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=USfoN7PX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4852F60A44;
	Tue, 22 Dec 2026 18:15:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x2LRaZY0_csG; Tue, 22 Dec 2026 18:15:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5F474608FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797963331;
	b=NP4uQ9+7Ww7SoIJnHZur+dAHoI6rhFFrO/GgFMTa/7B4KqlH4qAbcx4tzUEJJC6XvU0U
	 ecrUBn+mFcwNZ1hZyrGV1jvnF5Lr6hKxVGIAyYHf4lYBRy9Vn3qY/iXdqAVYnECMV1erI
	 NqGAfnyyaeXU/v0aB6xqQpxImX2xjljWCsa6FKLUhYq0VrlyB49r2uVpsUXcJOUmXgyxN
	 RQUt5CdoCO3edIFvnbN6OdI9VRAdTQbxshBb0k2ghUDfx7YgUrf39D21pi1joi3Zx/Mnn
	 NB5JQ7w7v/hPVvt86AKfw4ccn43ZeGQOCkYAqpYIXNKvol0P0rDRdzQGvm2TcNnbimA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797963331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SyuvNeKKAq3Lt9TRH5xGJXeaIHzZfInPA329oELLxrQ=;
	b=C5VGAs/VuOGxcm0jkaRQ2JUCoRd42hJroh9W+GLo5Sw4ne3Af6PnFoub3OCaUXbOZ+aM
	 8kRI/2NxMV1KPwE2s1x/DLkPTAJ15Nj6AKGgxjYhefH1DcoriD8ekhk6Hcnm62MQP1tqw
	 17MIDp8/A6pCVBQP5V9ysrG80+0MjP64RW4UBdirbAlushNIImjj0QyjHQQOdNcz0w2BS
	 ZAOvnWCnKg+abzg6wKCvn6AYC+nV4n9UVwyvlIoZwUQ15OR1RMlA5KGPRfAnZLmqqpAgn
	 qOIq0QBSy5Q5HeYO9lWRNpt+DSM1qlYASk1JECroHhBqaQ5MFOtl60CdaIbPCOqi7gA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797963331;
	bh=SyuvNeKKAq3Lt9TRH5xGJXeaIHzZfInPA329oELLxrQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f+Ht6s6Bq1x4bUKr0MMq0ZWZq3Yk5UIggSW9t2wiySwuH2DWGT4ic9ekZyn8jSVpv
	 3c4RXy+zhP6cG9aTf7YeBAYjoLkZhF+FM5shOVcWO2mIjNtRsGxoZyDUm020vK6HYX
	 xFNvCPC8PoUcW0fTxQ63s0ObbddAb9us3rMWaqAcUezTOJtpgEGzXBQjNpQSM+Ps78
	 hmU8Kl8WTLytpOAubjHoNZeodS3TwTORQI1JaMOpxVUY6VCJH7C3SzANcYybueFslG
	 w7r5UorCsPvXFrpd8+qE845tljMQ0tILS1UAfIYzUTyaCjkWeGYGUysAc+A+F3NgLX
	 mxAph+F9eWLUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F474608FD;
	Tue, 22 Dec 2026 18:15:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D15E35E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:15:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F2C8F40674
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:15:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hs2cH05-8Tt0 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB54C40670
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=USfoN7PX
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EB54C40670
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:15:28 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=USfoN7PXcm9kh2WNta8ZIw/u+R9pmZgJTwhBSV2ODYmq52UtMjMS6RaZ/4hXTb1rKlv+fOXwZB6FoxS2nmBuKJBehCobUQJWjtNMf3mBhzV00Y9+bDWCfHGBodM7nu0UzEZeVNR/PfuQ34rFq3KvC9zzX/zPAFrZgGHwv89jvic=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=SyuvNeKKAq3Lt9TRH5xGJXeaIHzZfInPA329oELLxrQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797963302351360.80989071200054; 
 Tue, 22 Dec 2026 10:15:02 -0800 (PST)
Date: Tue, 22 Dec 2026 18:14:54 +0000
From: Yao Zi <me@ziyao.cc>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Hiago De Franco <hfranco@baylibre.com>, Yixun Lan <dlan@kernel.org>,
 Michal Simek <michal.simek@amd.com>
Subject: Re: [PATCH v5 0/2] riscv: Add an FDT fixup for M-IMSIC/M-APLIC on
 AIA systems
Message-ID: <ayq-HpNyHbiJX0pp@pie>
References: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.951.36
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:35:55AM -0600, Anirudh Srinivasan wrote:
> This series adds an FDT fixup to have S-Mode U-Boot mark the
> M-IMSIC/M-APLIC nodes on AIA systems as reserved before passing the DT
> to the next stage. This fixup is behind a new Kconfig symbol
> (CONFIG_RISCV_AIA_FDT_FIXUP), disabled by default. This symbol is
> enabled for the spacemit k3.
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
> Changes in v5:
> - Add a Kconfig symbol RISCV_AIA_FDT_FIXUP that the fixup is behind
> - Enable this symbol for spacemit k3 by default
> - Drop E's Reviewed-by because patch has changed a bit
> - Link to v4: https://patch.msgid.link/20261203-mimsic_maplic_fixup-v4-1-41acf30f9b68@oss.tenstorrent.com
> 
> Changes in v4:
> - Mark nodes as reserved instead of disabled
> - Added blank lines for readability
> - Check if APLIC/IMSIC nodes are enabled before reserving them
> - Reorder node disabling blocks so that APLIC-only config is disabled at the end
> - Checkpath warning about fdtdec_get_is_enabled() can be ignored as we aren't modifying
> the live DT that u-boot is using
> - Link to v3: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v3-1-e028e28fb958@oss.tenstorrent.com
> 
> Changes in v3:
> - Reword commit title to say M-APLIC/M-IMSIC and drop references to M Mode to avoid any confusion
> - Link to v2: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v2-1-e29e04bf1b76@oss.tenstorrent.com
> 
> Changes in v2:
> - Rename riscv_aia_mmode_aplic_imsic_fixup to riscv_aia_mimsic_maplic_fixup
> - Drop most references to OpenSBI/Linux in commit message and just use M-mode/s-mode software
> - Link to v1: https://patch.msgid.link/20261118-mimsic_maplic_fixup-v1-1-52dea8f39779@oss.tenstorrent.com
> 
> ---
> Anirudh Srinivasan (2):
>       riscv: Mark M-IMSIC and M-APLIC nodes as reserved in DT passed to next stage in S mode
>       riscv: spacemit: Enable AIA FDT fixups for k3
> 
>  arch/riscv/Kconfig         |  9 +++++
>  arch/riscv/cpu/k3/Kconfig  |  1 +
>  arch/riscv/lib/fdt_fixup.c | 95 ++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 105 insertions(+)
> ---
> base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
> change-id: 20261118-mimsic_maplic_fixup-051bd38d0985
> 
> Best regards,
> --  
> Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

Reviewed-by: Yao Zi <me@ziyao.cc>

I've been a little depressed these days, sorry for the delay.

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
