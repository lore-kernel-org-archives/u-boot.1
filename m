Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0180A606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fvfBRf6g;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=ALwPUVlA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD42760AE3;
	Thu, 17 Dec 2026 07:35:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hv0xj4qrsUOv; Thu, 17 Dec 2026 07:35:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0824B60B2D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797492925;
	b=dTO1AHXp4ZTWFmxVwtmChPdSiZwjXjYPbVao2p4cNTRQKUx4mYEU3h897VwbmHCBCEQm
	 SDmRJ+dM3CcfwIr8kzxJ5d4JdgAysIoUicx/ekt9zWnX3fiWrHnEKMgn2CUOST+Iyxb5K
	 CTs2QmQ12UvkiKd+Xgy7RDPtME7qwcSgpzwomyeOIlyAtPombtX7arLmMjA/u60lFVXMB
	 +XKl8N57O7sJ/5r77V7CwBWIrSAcLdgzm4JH+PnpJRb/jL3uEgWztYXk/zBN20oAXo2MI
	 93YOj424EhtjTqUvE4phF5H3pdjo/LS5TOzwq5mdPsdwoh/iDBhahGXV4ab7E29TIbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797492925;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:References:From:Subject:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SQgGUvzLsaMxJsxr9iQzRAQ5LNqSFprDBXIWxsPuv+Q=;
	b=E0ucWNqtYeWr1NfQ/OPTSzOyOP4u0EluPG3c5A6IViQXr2KrlgUrAGxW5bZXvNnmveE2
	 4C6eX2iKa33pfoUarDW0+Tk2bqFRhZSRVWdb5gcDm6iCFDrylk7EGK6o8qyIulaPattU8
	 EhWD08ne6CXCHOuf09tj+GULmSdihBDSh7cDmivhOY2ntw1EOTc4C6WAKD5hnk65nogbA
	 mlhWovnsvRKGRYTbusgqbmH/Yg3k/90OrUbE6tvop9EXXbHnlTkLkzrajFUB00VifRNYN
	 gNIXHz9bdxwsKj+XUIUT9vrsf00SLqSwHcvRKscRKA05B802DKfSx38xZGc4FIGT3lQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797492925;
	bh=SQgGUvzLsaMxJsxr9iQzRAQ5LNqSFprDBXIWxsPuv+Q=;
	h=Date:To:Cc:References:From:Subject:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fvfBRf6gOEVJSAOeJJlUhdFfav1QtgeV/9Jk854O+w3Zx4NQNJ8/n3pL4pjjEc7gT
	 UoDpn4gapgRlu7APHAEjf1iyI3+LWHdNsCAwKXpBVptsI2NxEqPAp4mXqgv82hjOon
	 F2tdohdvDQ590122fuyaz3qbDMhn3jvp+dk1tuzs0R04sVmEx9kRwfE3J7mKhlpSO6
	 Of8LGk9cObYsjBPeprDAsPlSz4F7DMmo2KJqYEZx6E5gmgwglORuVi5NZNF0BfqQkx
	 3qXi9AuBifZbVRaf6S9n8gL5ZgRQSowZmkXfdmrimuS+7SkeXK9aVLNyMHk0KtSf4s
	 JQgUgkll1jC1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0824B60B2D;
	Thu, 17 Dec 2026 07:35:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D4AD425C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:35:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B9BD640201
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:35:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s1Y7hj7ek9zO for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:35:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 75019400BA
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=ALwPUVlA
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 75019400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:35:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 24219103C90; Thu, 17 Dec 2026 08:35:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797492915;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=SQgGUvzLsaMxJsxr9iQzRAQ5LNqSFprDBXIWxsPuv+Q=;
 b=ALwPUVlAz8dHgAaAKcYg8EbAvMmsKQZae34ejV3EMqGkvlWVppaSKKYh212bNKQiLiq84L
 m62gwbjQIOOR+Uuqn5fSdfLkOavBsiHnPPRdtFINw3RNRIP7LOQR3Iua9qVgSqmRi3ac9D
 ZWZKQV5ocXHUDyVlJ6rfK+Fr/KwyjVgaKV5qxKwPbHsYq5xBAR7iu7bczUbWiSNw0YX/TL
 8pLJDhSkYU8fnNYFMwcE1rflX2RybRnv9xZlCToonEq2ij2whJO0ZUejihDpo27KYczVMq
 sGZw0WWluwm3SZy8RDT1Jksq+nQofSdvMjhs4K6z8LDuzMUBgYP0IuKzcKNslA==
Message-ID: <07dd84d7-dc08-6c93-c3ad-7e864ed5a2bb@nabladev.com>
Date: Thu, 17 Dec 2026 08:35:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Content-Language: en-US
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>, =?UTF-8?Q?Marek_Beh=c3=ban?=
 <kabel@kernel.org>, =?UTF-8?Q?Marek_Moj=c3=adk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-14-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
Subject: Re: [PATCH v4 13/13] board: CZ.NIC: turris_1x: Fix up MACs and serial
 number from OTP
In-Reply-To: <20261216083508.51959-14-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Josef,

On 16.12.26 09:35, Josef Schlehofer wrote:
> When the environment is reset with "env default -a" before booting,
> the kernel device tree gets no /serial-number and keeps its all-zero
> MAC addresses, so Linux reports "Using random MAC address".
> misc_init_r() reads both values from the ATSHA204A into the environment
> at startup, and the device tree fixups take them from there, so the
> reset loses them.
> 
> Read the OTP again in ft_board_setup() and repeat these fixups, through
> a new weak hook in the shared P1/P2 RDB code next to
> p1_p2_rdb_pc_fix_fdt_model(). As in misc_init_r(), a valid MAC address
> or a 16-character serial# already in the environment is kept. An
> EVT_FT_FIXUP spy would not be called: without OFNODE_MULTI_TREE, which
> Turris 1.x does not enable, image_setup_libfdt() sends that event only
> for the control device tree.
> 
> Tested on CZ.NIC Turris 1.1 with the NOR and the SD card build after
> "env default -a".
> 
> Fixes: f41582035cf7 ("powerpc: Add support for CZ.NIC Turris 1.x routers")
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Marek Mojík <marek.mojik@nic.cz>
> Cc: Marek Mojík <marek.mojik@nic.cz>
> Cc: Marek Behún <kabel@kernel.org>
> Cc: Priyanka Jain <priyanka.jain@nxp.com>
> ---
> (no changes since v1)
> ---
>   board/CZ.NIC/turris_1x/turris_1x.c    | 20 ++++++++++++++++++++
>   board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c |  3 +++

why adding this in nxp board too? Do you have one?

For me this sounds wrong to have dependencies between boards
from different vendors... Is board/CZ.NIC compiled when the
nxp board is builded? My feeling is, you should try to
move the common parts (if possible) to arch/powerpc/cpu/mpc85xx/
so it could be used on other mpc85xx boards too..

Priyanka should comment this...

beside of this, I only have a nitpick...

>   2 files changed, 23 insertions(+)
> 
> diff --git a/board/CZ.NIC/turris_1x/turris_1x.c b/board/CZ.NIC/turris_1x/turris_1x.c
> index 32535ed6ee0..8173e021f11 100644
> --- a/board/CZ.NIC/turris_1x/turris_1x.c
> +++ b/board/CZ.NIC/turris_1x/turris_1x.c
> @@ -315,6 +315,26 @@ int misc_init_r(void)
>   	return 0;
>   }
>   
> +/*
> + * The generic fixups copy the MAC addresses and the serial number from the
> + * environment into the kernel device tree. misc_init_r() puts them there, but
> + * if the environment is reset before booting, e.g. by "env default -a", they
> + * are gone. Read them from the OTP again and repeat these fixups. Valid MAC
> + * addresses and a 16-character serial# set in the environment are kept.
> + */
> +void p1_p2_rdb_pc_fix_fdt_env(void *blob)
> +{
> +	int ret;
> +
> +	ret = turris_atsha_otp_init_mac_addresses(0);
> +	if (ret)
> +		printf("Cannot read MAC addresses from OTP: %d\n", ret);

.... please add a new line here, or move the printf
to turris_atsha_otp_init_mac_addresses(), thanks!

bye,
Heiko

> +	turris_atsha_otp_init_serial_number();
> +
> +	fdt_fixup_ethernet(blob);
> +	fdt_root(blob);
> +}
> +
>   /* This comes from ../../nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c */
>   extern int checkboard_p1_p2(void);
>   
> diff --git a/board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c b/board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c
> index 57c355068db..647135e8ec3 100644
> --- a/board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c
> +++ b/board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c
> @@ -371,6 +371,8 @@ int board_early_init_r(void)
>   
>   __weak void p1_p2_rdb_pc_fix_fdt_model(void *blob) {}
>   
> +__weak void p1_p2_rdb_pc_fix_fdt_env(void *blob) {}
> +
>   #if defined(CONFIG_OF_BOARD_SETUP) || defined(CONFIG_OF_BOARD_FIXUP)
>   static void fix_max6370_watchdog(void *blob)
>   {
> @@ -416,6 +418,7 @@ int ft_board_setup(void *blob, struct bd_info *bd)
>   
>   	p1_p2_rdb_pc_fix_fdt_model(blob);
>   	fix_max6370_watchdog(blob);
> +	p1_p2_rdb_pc_fix_fdt_env(blob);
>   
>   #if defined(CONFIG_HAS_FSL_DR_USB)
>   	fsl_fdt_fixup_dr_usb(blob, bd);
> 

-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
