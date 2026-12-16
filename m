Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04977606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c+CSwCdk;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=ccsUe6lN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2902B40CE6;
	Wed, 16 Dec 2026 09:28:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4PhPd4Zycivg; Wed, 16 Dec 2026 09:28:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9AB6740B96
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797413306;
	b=he2pK0RLO+t+vRD7HcoJ+h7ysoGUzATgu8eI3KCJu9qYgm+h8tsn189Kp2OcwII5f/sn
	 WFbp+6kYfNvuk6VQapRFWA5gkg8xTBF8+TvdamubzTv8c3682B5qRwA1VPrA7a4mqM19K
	 hnMFOuubTRU4CVtdHStRwpXaLSmBTftutPz1EaHjFWb3p6qF5o67hDNsaezoDajPJlH0d
	 /CtJzKcPdhlW95naVTyhPqJPQE19BaVtrnNB/LMQf0MQZmu7LioZ2CFjZo9v20dM3RqgY
	 BubltdrWoDIyQ5fLqkmixiJ4SW1bx4XzNuqwI5J2ClQosNsKGfjgUAa2HhRDpm2Qqhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797413306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3ER8OfzTdviKi3a4fDgIeK81myXQKGt9BDwWsyv8il8=;
	b=AsQXsW9HDBaiIzQE/xHKDS58Yh9eR+AKZ/NopKAgD0MkECjeoefhLuw2iV8bg7X6GLFO
	 kdkG7pElkhgWUjxGNm4XoTLGpE236I55o4onNZHrco6eXvX7ydYFR+Nun9pYgk/p8bCYe
	 v9Jkwus040OXrR3/FRi+6cXv2LDt4yyK9UrlQ1RDtieGq8kKShPfF5L38w6RHZW/Fjyp3
	 RnB0Y31c+RhgBkghqLa+VaNw5ZNL0Zz/u4ggEGVl2ZlpgBQviwwnhIf6E7AknV0u53tiL
	 R1Q7IpqD9j38VAxf1MpCxp2E0aQ7jkpUpjoj6S/CKKJyfccBub/6fJb0OrvtCej7fxw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797413306;
	bh=3ER8OfzTdviKi3a4fDgIeK81myXQKGt9BDwWsyv8il8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c+CSwCdkfNEtTOksooAFOX8Snv33bwArWFrpjJVwB6w9oHbwr8ts+jbOdFaq76hYt
	 w/kL4iD8jzU8eqS+Xgx24EFHGuszZ4V8evUynEvPaC4nAU/ZO7lGlWIg5kCUh+LJpF
	 8VMVRXm5jzs/6q+fKuIz6FkW9r1YGY28dMaDxa6IE4bvnZBBtfI/u9I7hur2ydMT26
	 xs1Yg3FTwa9W52i0LFZbxTGf3fP6Ya1wpCBg62oL6htujB7pSyGUoldHu283LZETVD
	 tBn+l90mpDrqcnMwpwwXUYFVxqlVABAbEeL+kDCTg+ayt9iNAaSKP+FbMZ/fyavFaV
	 +RRreUjwwt4PQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9AB6740B96;
	Wed, 16 Dec 2026 09:28:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3FE1D111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:28:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3D0E840677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:28:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TJX4_w4pz7zO for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:28:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 546564009B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=ccsUe6lN
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 546564009B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:28:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DD8FD1039B3; Wed, 16 Dec 2026 10:28:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797413297;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=3ER8OfzTdviKi3a4fDgIeK81myXQKGt9BDwWsyv8il8=;
 b=ccsUe6lNlnPur0sW+f9K6JZExRddd+VEHvXOMlSudjcden7lyioZI3wT+B6dJB2GaKOr+k
 MFWZeQg9X58VQpfYq4ZtwmeYgq/XIGI/X5VdHq3nXoPTTIRGogqGMqeW4QElRJvwZcF6I3
 yriBUA/JssVmpX/Em/uHlZtX4OI/xTVCnrQ/3Q9Ae5jfzonfA2VWuvxXqc4F9N8Xpt7A7N
 t0cpVWIS/Lbw6u3FNpI31lAcau+gz5+0dJMbgsKjnFW20Wym+3k0+V3BMHLFtM2KoVkj5U
 lksIy8XVELW2rfkbow5n5QTXjtbQOXEnW7xkkhfVo9GHqSEPqGt4ZjnoF4EM1g==
Message-ID: <77204320-fb4f-7d14-9859-c45fbf3bed8d@nabladev.com>
Date: Wed, 16 Dec 2026 10:28:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v4 10/13] mtd: rawnand: fsl_elbc: Select NAND_ECC_BCH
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
 <20261216083508.51959-11-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261216083508.51959-11-pepe.schlehofer@gmail.com>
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
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Josef,

On 16.12.26 09:35, Josef Schlehofer wrote:
> The CZ.NIC Turris 1.x device tree asks the eLBC FCM NAND driver for
> software BCH. Without CONFIG_NAND_ECC_BCH, nand_scan_tail() reaches
> BUG() while probing the NAND chip and the board resets:
> 
>    BUG at drivers/mtd/nand/raw/nand_base.c:5074/nand_scan_tail()!
> 
> This broke with commit b182816c1fb4 ("turris_1x: Normalize Kconfig
> usage"), which moved the board Kconfig defaults to the defconfigs.
> NAND_ECC_BCH has no prompt, so a defconfig cannot set it.
> 
> Make NAND_FSL_ELBC_DT select NAND_ECC_BCH and NAND_ECC_BCH select BCH,
> and drop the now redundant CONFIG_BCH=y from the turris_1x and
> kmcoge5ne defconfigs. This comes after enabling LTO on the Turris 1.x,
> without which the BCH code would grow the turris_1x_sdcard u-boot.bin
> beyond the 1 MiB its SPL loads from the card.
> 
> Tested on CZ.NIC Turris 1.1.
> 
> Fixes: b182816c1fb4 ("turris_1x: Normalize Kconfig usage")
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Marek Mojík <marek.mojik@nic.cz>
> Cc: Tom Rini <trini@konsulko.com>
> Cc: Heiko Schocher <hs@nabladev.com>
> Cc: Michael Trimarchi <michael@amarulasolutions.com>
> Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> Cc: Holger Brunck <holger.brunck@hitachienergy.com>
> Cc: Priyanka Jain <priyanka.jain@nxp.com>
> Cc: Marek Mojík <marek.mojik@nic.cz>
> ---
> Changes in v4:
> - say that the BCH code is what would no longer fit without LTO, as the
>    SD card build without it fits into 1 MiB on next now
> 
> Changes in v2:
> - reword why this comes after enabling LTO
> - move the note on BOARD_SIZE_CHECK to "configs: turris_1x: Enable LTO"
> 
> Only the two Turris 1.x defconfigs enable NAND_FSL_ELBC_DT, so the ECC
> of no other board changes.
> ---
>   configs/kmcoge5ne_defconfig        | 1 -
>   configs/turris_1x_nor_defconfig    | 1 -
>   configs/turris_1x_sdcard_defconfig | 1 -
>   drivers/mtd/nand/raw/Kconfig       | 2 ++
>   4 files changed, 2 insertions(+), 3 deletions(-)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
