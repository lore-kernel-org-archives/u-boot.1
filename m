Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6DC606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 11:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FoFcofaH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL8XzJKh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C05560EB8;
	Thu, 17 Dec 2026 11:30:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WWGxvqpLv9aC; Thu, 17 Dec 2026 11:30:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 494FB60EE5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797507049;
	b=tITylJu9F//xT3QABaPkBLcH8XnWkNJjmF+AFi+n87yhgAX+CSy/LRfO2QCO4r9AL+rZ
	 U7p8YG61lCx8BWBZBEtaeOyL8ZM1f/ib5r55XME+ZD2O4nioYcDlOf8RdkibTSQ1SOypb
	 QrMlbCfQxW5gfaGHVD2y3kgX0xDg7AiV/JlFDxSpXPvHkRlZSqSTTY1D61+/PSYfCNTQn
	 Sdb1tIKPNmgI4r6IQoZKncLpf0sfW2KCwe2HWpKZ5zULqp2aBmbQ55otlLF938B3c+qTm
	 5woib3nCso78BAAczpt4IlR+dhMzyGcvS+ZY3smXh0Xg09iKDBi22ZdtTjMl6fCmmhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797507049;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AKkXWLnenQNnSLMsdy70bqEwwpL+hP/VvFeop2Ebtdk=;
	b=UhW3fJ9b9I7PaHg/ZnZUp7bjePOGKxA/zVM/1A8Z64V4U2kIgcYOvZi/ex45cr8cPpS3
	 2eNo5pw1tKmXfLR/TdUjZ18i0mbJA5PRfB1+6e1iT5DKeb2wH7Tx3OPm3o7BfnzqX6FGc
	 sSrznH0L8tOh4dPekg1uaIzsxKwnp2+Eqcm+uFjd2OldwuTOW1pkbmm9abXf6D/xS4Lvv
	 51ueBGDl83mcFuxh3wmdx0csY/NLyhyIJf41yWnK1hkH4UKEpgOFGLM/NtdOzM0iBLLKT
	 Y8IGdNuv9F9u5TECCweaTMlHqpmvkEJ9GHAm2WFzZt5ugfSux8vkxoYqUEgcMdq544A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797507049;
	bh=AKkXWLnenQNnSLMsdy70bqEwwpL+hP/VvFeop2Ebtdk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FoFcofaHpCXQULbVbirrBqLaJwLust8Z6IDU3oLby3HRSalDp6G0z9nTCyERlywio
	 waG1MZ6/mxV63+0dacP8Tr4wOIAbtl0tguP1lmWsw3r2v7M5xi1cuZ42guvwQFxa2/
	 Z6TcYXKWIwJSh65wgA8+f4LY7yUJ6W0M0qBWocnrlKovdpCFyWnbAOAM3X+IUCQZ3i
	 sYLVfOYBzUs0O0/Kkenp5LzLxtCeauwYCUH4s2sMZPSYURKru1hlrU10BpK21Ge2Sb
	 4CIEukoaoE81bNcGlKypj/Zql6iKkZLBLep6EXCYOB5hWYrM30Uzzwft3zqbyaY/Ey
	 +3cJ9CMW/ZqlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 494FB60EE5;
	Thu, 17 Dec 2026 11:30:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 41635D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:30:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 276DE40F60
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:30:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZL2aYzQYRF1w for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:30:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E340240B57
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=kL8XzJKh
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E340240B57
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:30:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6462345714;
 Thu, 17 Dec 2026 11:30:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5BC61F01566;
 Thu, 17 Dec 2026 11:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797507044;
 bh=AKkXWLnenQNnSLMsdy70bqEwwpL+hP/VvFeop2Ebtdk=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=kL8XzJKhLgArhz36mZYh/JmiU/3XNakFzL2wMZLvnA92j/ylNQFEq1HUE+jAF9qjW
 H8Kh1K+3ZIJOPizvmIHq5wKYhXPLnaNihL2Ybts/RLnlnhPRIiCKon+G/s8VL0qvND
 BgV3t3viplk8ppvJaahpuRV7TA2UgVQ+idJy4g/gU+KjjhRq+giL6XjyrZ73bGA21N
 MQ5R74ZZMCuM2EHkWoLnwdfmwLmMi8aDK2wCKPpcL72g4TliKoN3T0gTMRcoJNqMAb
 HrE5pLRr/P0cUA+mk8yHizEI9bFleg/zbVjse2OM9LNnbVDFx9SG63el5NRqTeqiaE
 sKJjyGXowxYkA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Oualid Derouiche
 <oualid.derouiche@kontron.de>
Subject: Re: [GIT PULL] Please pull u-boot-dfu-next-20261216 into main
In-Reply-To: <xhkdb8q1ombwt.fsf@mkorpers-koolstof.csb>
References: <xhkdb8q1ombwt.fsf@mkorpers-koolstof.csb>
Date: Thu, 17 Dec 2026 12:30:41 +0100
Message-ID: <xhkdb5wwsm9em.fsf@mkorpers-koolstof.csb>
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 11:36, Mattijs Korpershoek <mkorpershoek@kernel.org> wrote:

> Hi Tom,
>
> Please find the following PR for main.
> If you judge this should go into 'next' instead, please feel free to do so.

And, the subject line is wrong. This should read:
"Please pull u-boot-dfu-20261216 into main"

Sorry about that.
Mattijs

>
> Usb Gadget:
> * ci_udc: Clear ep descriptors on probe to solve 'ums' command aborts
>
> CI:
> * https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/pipelines/2498
>
> As mentioned in the next PR, I'll be out the 2 upcoming weeks.
> Happy holidays
> Mattijs
>
> The following changes since commit 496cb67596cf83a0c75a9ccf138c6fb4069c730f:
>
>   Merge tag 'mmc-for-2027-01-rc4' of https://git.u-boot-project.org/u-boot/custodians/u-boot-mmc (2026-12-08 11:55:32 -0600)
>
> are available in the Git repository at:
>
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu.git tags/u-boot-dfu-20261216
>
> for you to fetch changes up to c398ca4d4a4369f5168ea72bfab6506fa2951869:
>
>   usb: ci_udc: Clear endpoint descriptors on probe (2026-12-14 10:57:16 +0100)
>
> ----------------------------------------------------------------
> u-boot-dfu-20261216
>
> Usb Gadget:
> * ci_udc: Clear ep descriptors on probe to solve 'ums' command aborts
>
> ----------------------------------------------------------------
> Oualid Derouiche (1):
>       usb: ci_udc: Clear endpoint descriptors on probe
>
>  drivers/usb/gadget/ci_udc.c | 2 ++
>  1 file changed, 2 insertions(+)
