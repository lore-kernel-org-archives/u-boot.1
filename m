Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2447606A68C
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 08:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xTpzajp9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvNV7mIV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9919A81F47;
	Thu, 10 Dec 2026 08:43:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yumjF3Fq6CD4; Thu, 10 Dec 2026 08:43:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E699A810FF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796892210;
	b=SbOer/0LZVZDMNBazw85HXBzZeNm0vO0z90LtTRdjRDA6L0XMCncAYQVQ01cfOdK7nW9
	 Z+SV22uPPGDx+zOumis3zZX+JuDqzOGqZRpBlrJW7hxG2diFDR03CdtraW23rxuyVqNhU
	 FRD85EUeYsc0lmsw2IUALqk39Xpnq7How8A6XHxlSUn9XYgeNKvS4Edi0j3dz5vlsyZUY
	 B2yOTpIHiYHHay9joL/ysW6qgKUN7U71gv9b8N/7A5OyuZUBmDt+7K2lbW2rKiH6ka3qZ
	 X4+eSCI8mrFHjOA/W3L6dzRm4jsNxi4xmCWp3ONzt1v+bGhjLiaKaSCB9UzWIjRHXcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796892210;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3z6cws3TyFzY9U3EoPXGI+xO8xOux2ewcY5RUp2oM3g=;
	b=D50WEAmU6fSLZDo5WJzd2PI/BC6BIrXDKDrQXl7crVGcasXyn7/VvlxmRk4Z4Y8iHv7R
	 3ljlER5tKNb+2ydUAWflkAGZTMBeps68u4pHUG2Y+K66Q4VSR2cotXNg19Iawvqq262qP
	 mv/k/ppNXY/ycV5d5LnYT7mJWTXwrLjSorX3+DurQqB2hN26Hn5bsdHMIXW6DkmbXhvfv
	 PNx01TVBuJTJWXMtBeOBY2vEBYPgaj7RsL1bVL5Zw8q7P84dyCl01jrBxHzTO1M8x8Sme
	 7OQVOk/s8HVWtWHV5xqK0EDdJ1iVis5uZ5Efl6oYZFzaEe9b9dS1K490iqb2aIhD59Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796892210;
	bh=3z6cws3TyFzY9U3EoPXGI+xO8xOux2ewcY5RUp2oM3g=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xTpzajp9RK/iIDni2KBgphfeYTsqIRjUztIRPnG83WiZii/WoMk4cCHG2qsvUZlEl
	 LMSjmF6/RcX+DGcoD806C87ve72KgKY3q7k1uz4iIbM6Lwipp0Vx7XliKeQBy6yClu
	 CJ3GebELa6p1X9aW7Im6DR6b911lAT2knih/zTQBf+E5DEWZIvi6o4WHPLYZZz1LKZ
	 8coHwtRFOyDWqBSRE4fTaLKzN8pjYJgvIcsQ+QRlN8pwVHMvhhu9/d8etQIFd6eSRY
	 ZWjCBQ7j65dGdwjTmDyXuf09llC3vg6i7BvWUW0E6EmADUpGqbGpHjfLhRTb+xwDQu
	 Y7HM9cgWO9Z/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E699A810FF;
	Thu, 10 Dec 2026 08:43:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7EAAD372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:43:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 640B0606B0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:43:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Tawh0JvgmHS for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:43:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A24DA606A8
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EvNV7mIV
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A24DA606A8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:43:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 456AF60F16;
 Thu, 10 Dec 2026 08:43:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CEFA1F0092B;
 Thu, 10 Dec 2026 08:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796892205;
 bh=3z6cws3TyFzY9U3EoPXGI+xO8xOux2ewcY5RUp2oM3g=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=EvNV7mIV774P16XEAJkxWGTpmMqkoW6Hjh1g3tvRe4d16/zOCnvepRkVpT9ti5Ty9
 ex0rxHfEAQ0Athyea6UsyOGOYWKX5T/gPdDNbniB3i8ZMBy2kfO2szvGeAMWMNe/aF
 FC/RHzIT7HRw2SI2wluE8bOC5hTk5/bL99fIBSeKEYyo4GnmvRd64DMvAv5UKc3t7R
 94jPXT1Yqjk7T3jLWJy9MFvKBDkpQsGnHAMPQr+Rv8ysccRvWJed2j79WoUky9s3tM
 79cSEwd+hDnw/VVUZHmFYm5HwJBOTqGzCX4djRcT8oJ/ENc+IzEYvnG4O3Ydo13V5x
 tnB9VPo7LuhzA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Patrice CHOTARD <patrice.chotard@foss.st.com>, Guillaume La Roque
 <glaroque@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, Carlo
 Caione <ccaione@baylibre.com>, Igor Opaniuk
 <igor.opaniuk@oss.qualcomm.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>
Subject: Re: [PATCH] fastboot: improve the oem format command
In-Reply-To: <7f905c8b-e1e3-41f1-987f-9bc8307bed4e@foss.st.com>
References: <20261201-upstream_fastboot_update-v1-1-8d5d17f7100d@foss.st.com>
 <179630562188.1227555.2747453212244905363.b4-review@b4>
 <7f905c8b-e1e3-41f1-987f-9bc8307bed4e@foss.st.com>
Date: Thu, 10 Dec 2026 09:43:22 +0100
Message-ID: <xhkdbwlpho79x.fsf@mkorpers-koolstof.csb>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Patrice,

On Wed, Dec 09, 2026 at 17:42, Patrice CHOTARD <patrice.chotard@foss.st.com> wrote:

> On 12/3/26 14:47, Guillaume La Roque wrote:
>> On Tue, 01 Dec 2026 17:44:31 +0100, Patrice Chotard <patrice.chotard@foss.st.com> wrote:
>>> Display the executed command 'gpt write' with the parameter (content of
>>> variables 'partitions') on the U-Boot console to provide
>>> information to user as it is done on other fastboot command
>>> (oem_partconf and oem_bootbus) and on command errors, provide an error
>>> message to fastboot tools.
>>>
>>> With the patch for example the trace for successful oem format command is
>>>
>>> [...]
>> 
>> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
>> 
>
> Applied to u-boot-stm32/next

Usually, fastboot patches go through u-boot-dfu. While I don't mind that
they go through a different tree, I'd preferred if we would have
discussed this before.

Could you please explain why this had to go through u-boot-stm32 ?

I know that I'm not always the most responsive custodian, so if my
response time is the reason, let me know.

The patch looks good to me though.

Thanks
Mattijs

>
> Thanks
> Patrice
