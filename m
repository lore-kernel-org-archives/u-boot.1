Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCD3606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IZHMS/k+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6RPCf1T
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36E15821C2;
	Wed, 16 Dec 2026 13:04:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PajzHWXYn_aX; Wed, 16 Dec 2026 13:04:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5787D821BB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797426240;
	b=eOGM8zC80QMFl22fRNdvRNeZRhqDzVpPDLMA8TXUIUGmlbbpTP6mwisHhttlIzD6aacQ
	 JeAGLoC/KyDY8XmadujJNFu5Jej09ysHjKnOKX9inpxozAEkPpT6atGf4P2Ai93+qCkNk
	 pCf58hS4M/48oYcQSHPytx0Xzpmu7Yv+sxxsECwe8MSUx0zCPnf5NxgMpiwHKUExLF0Tl
	 B0823SIqPCabxSaha2ZaKu/rA2Vcu7cdjf0Jt+M0T+2OKJVNFn7FZ5n6WsNf8chRI6r6D
	 Og6Ibq1e5/LbDBrR5yuQlhieI+J2Tz85OSkI2qZaUYHEJzA7+Pfqq1Z7iln7wjQbwwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797426240;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2rCFh8zLnbvbkr1tdfWsv+yjX6yumIxQZhDbutuk4ug=;
	b=rwxcRWTtltaXqmEAox1gWyCqNbuR1grE1WzI53xqeTm6W0ZBM/nry9NChORNjuYw9eVe
	 Aq+6jykbd6A22KG4XKH2nVz4fhFojRDobUWOS+kZhXpghpgZZBBVVYvWWtaVXbtp/DKaB
	 g77gChYz97EJ3efqWz5oK26d8o8P/DpOhNzc133uoBl5WUFHv3YCy0i+NGhyG2t39l+cR
	 YoZP8EDea72HpGsJAKHcEOl42EcOXp0OqTG5HTFPNeJ+irXWa6AXM8Y3CcvFflaxmOON3
	 fNCgoaEOmkMx8WHtM5DFpLb7uNJoZZwXOE+Iy10DJiVysyI9ap+q926NCli79QHdgjQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6RPCf1T;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797426240;
	bh=2rCFh8zLnbvbkr1tdfWsv+yjX6yumIxQZhDbutuk4ug=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IZHMS/k+WWsi7AXr3fOixisRoGpDVp1nplLj1OZOy8WLr5+KaYWo5KFevsaImEdGA
	 LsM/gZxsLvuvUn+eY1nc7bWpu+1XrjcykxzTfAydTuDDuMF1LoxjN+cht7BXcEX7tl
	 8ljRxBxAKi3dF290svDnI/1PvwwExlZsxu/eNsQJN7FdLG36+pBrruB1xXnAl3Ck70
	 4GK5vtgeyyaiPadV3++QRCOVJFEftF1dJJR+aGt2Y+bPDYM2xdcR6zExULHhFHd1YQ
	 5Lksj1Ci/BjAsw9z0p1NexCixvvEAyQKHvHU8fA8zeF1kHUjZcxeHSadPwUs1lUOJd
	 Vs2hqBqZSlr8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5787D821BB;
	Wed, 16 Dec 2026 13:04:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 74D73F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:03:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6684B821BB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:03:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7dGOywler7aK for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:03:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8882D821B4
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=a6RPCf1T
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8882D821B4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:03:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DEDC861921;
 Wed, 16 Dec 2026 13:03:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269651F00936;
 Wed, 16 Dec 2026 13:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797426236;
 bh=2rCFh8zLnbvbkr1tdfWsv+yjX6yumIxQZhDbutuk4ug=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=a6RPCf1TlFW+C2IB4UL4h4cWz0H7tl0xbC/TP3Qx/oiw+ysQ82TwfaeTH0Qv9enGK
 T+K+mZLb18jq0Ab4DcVGr7IgLIBorsZqHOaRxPpSJCluNoJE+6q6/D4llE7tjdLQGX
 AOBGeWzuUv9f80BwnigTEy2Deo7KYcVzt8h+GbW8n24gedvaCp4gXhHzI5GkxaLgX8
 BAve4o1wg3fjsHitqc4tU6lvx4CpaL8GmL+f08uRCr6cf99vvZtsOKzciVwYFucXUu
 biPfFfuEfnpjXUiUi0FkI8AmUadSYSRss0aCukii/qoRxdGuk8Ik9Fx+GxTn1Xt+nP
 0mC3u8TvHEU0A==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, Guillaume La
 Roque <glaroque@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org, Tanmay Kathpalia
 <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Julien Masson
 <jmasson@baylibre.com>, Quentin Schulz <quentin.schulz@cherry.de>, Igor
 Opaniuk <igor.opaniuk@oss.qualcomm.com>, Simon Glass <sjg@chromium.org>,
 Sam Day <me@samcday.com>, Balaji Selvanathan
 <balaji.selvanathan@oss.qualcomm.com>, Francois Berder
 <fberder@outlook.fr>, Vitor Sato Eschholz <vsatoes@baylibre.com>, David
 Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
Subject: Re: [PATCH v6 0/7] fastboot: block: Add GPT/MBR and device selection
In-Reply-To: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:03:54 +0100
Message-ID: <xhkdbmrq5ml6t.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

On Wed, Dec 16, 2026 at 17:47, Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com> wrote:

> This series adds GPT and MBR partition table flashing to the fastboot
> block backend and lets the host select which device on the configured
> interface to use. For example, with FASTBOOT_FLASH_BLOCK:
>
>   fastboot flash gpt gpt.img        # GPT on the default device
>   fastboot flash 1#gpt gpt.img      # GPT on device 1
>   fastboot flash 1#mbr mbr.img      # MBR on device 1
>   fastboot flash 1#boot boot.img    # partition "boot" on device 1
>   fastboot erase 1:3                # partition 3 on device 1
>
> A name without a device prefix, such as "fastboot flash boot boot.img",
> works as before with CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID.
>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> ---
> Changes in v6:
> - Add Mattijs's Reviewed-by to patch 1
> - Link to v5: https://lore.kernel.org/r/20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com

For future submissions, there is no need to re-spin a series just to
collect some R-b tags. The custodian (in this case, me) will collect the
tags when applying the patches.

I will review v6 shortly.

