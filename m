Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43554606A68C
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DoP3KQb/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSzmI6Z1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0E4E6606C6;
	Thu, 17 Dec 2026 07:45:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vUVytnkdN7W8; Thu, 17 Dec 2026 07:45:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4580960B49
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797493557;
	b=Ri8fRhajEYJL6YGv2J6iI/40qgHqDHTnTEdizJ8xMt2WRTt7AICHZizGidoiQRAFoV42
	 LiYxjNNxTZS1FQYUj3qKfFyiS39BfIq2O1JqRRTC+rVVJcEac1Kj1DVHYrJHDInRVKAls
	 Ii3xrPWU0ZqRtSGfYz0LNtkYsFBkOuEMK2T80NdfiO0gJ4qvd3wHaHEb5b+VnercGY+MT
	 why8vRu3NP9XyFVQ1Z9dxdT/BMap7rHcuPWz7Gb9xWWp4QqTZLANFXcbnX8ha5gGUiqiH
	 DyElIjdO3fDejqRc2hKruCd9xCmZlxxytxc1MbtBF/6rvrAofT5ZnKQupkpf3gO82cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493557;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4awWJfx2Kwlwu7Mo/DQrQbF/qmiiomfdaa6LB91giwo=;
	b=sValtgTOq4F9K/Rx4tirLxFqT9IHr+tEqzx64+xMP5iZiZygSKExRT+eFYE2M6d10ozF
	 GZmbWccQVQLavM+88qoYD1jeJEcaOo0zTYJbluZ+3IFhNywQvL30NozQ8Ur1sTKjnDLSo
	 Hva596fZciusMI+dQcC+5RYZZKArxo8xro2ATKkon+ej5lwNmq7f7mFjwlAD3reTAYFiZ
	 t22WqSNYHZvgKoSAyoOva4mNRP+2m4LOgwMBkGlPJHwsoyEeQT89yq1Xc/mEVhfjgkaF8
	 lFBrB1/cHN6T97SpnpVOMEn9OueYcDm36RHIn+XvC7+N6vGjxVOghqhDnLgy4dKwujA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSzmI6Z1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797493557;
	bh=4awWJfx2Kwlwu7Mo/DQrQbF/qmiiomfdaa6LB91giwo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DoP3KQb/NqhV5osi5j3mxaN0SFUr2rF8R0itA8r9fsH3cktAt0zbKPus4B8T5mhi7
	 R0XuohSI37MCsemI/vib+lBGthmCEM7JngyCyIKPTo8cEUZXGte3as2rLRCxc6xCN7
	 +g/CGqcdF1Kya49UIJ3cA7UbkqnL1k8gmBFSR9wCuFTyjUinbzEIzDcevjHl/o5skH
	 ZXc08rr7avusvNn6ri9MIE1gbg5igEvG+tiD4RsLE+xbLPW0SjLUqcp1ob+IHi6alk
	 gPraF2wuYXwnG76ySi47N8y4lh1Qt1xpmi3KkLeeSnGS1HI7WRCLi5bvaFWrqg/FyI
	 CiYIr2z6PcY8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4580960B49;
	Thu, 17 Dec 2026 07:45:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 08BB7E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:45:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DED8260B51
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:45:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BgfVkhMDJa0D for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:45:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3834D60B36
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=eSzmI6Z1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3834D60B36
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:45:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2AB1344087;
 Thu, 17 Dec 2026 07:45:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2588D1F00936;
 Thu, 17 Dec 2026 07:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797493554;
 bh=4awWJfx2Kwlwu7Mo/DQrQbF/qmiiomfdaa6LB91giwo=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=eSzmI6Z1siH23cqEBD6xNwt4xADMwC33CMKGaaJAeNBPVI5Gh0ZwF8e8/dr4+Hm1p
 nvrPYRPN1XM2ybZ7CU38b48KWhutmwuK70ApnsscLwJuV6yVxI7cSCHeCXfcB5xNDu
 Q6Fk/oWD858Xw/0ca0COCot9OYxJYvrampOEtJ3rqkd+0XoXMaVEekqrA1R8r3tB47
 ohI+BIznOJrGu/ApJgXv0/W/KhSqp/vTn+qzM/KJoEWUm///QEHN8AoWbwdGnS86Pn
 BqDQsM2WrG8kvaBZU1M96IqoNRJejc64vyOlC6QLbE/XkGna7XahIwFlv3BsW0ehGw
 c9sRAEgboxDGQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mach-snapdragon: of_fixup: enable APSS watchdog at EL2
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Michael Srba <Michael.Srba@seznam.cz>
In-Reply-To: <20261130-qcom-enable-apss-wdt-el2-v1-1-1f9a94ae321e@oss.qualcomm.com>
References: <20261130-qcom-enable-apss-wdt-el2-v1-1-1f9a94ae321e@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:15:47 +0530
Message-Id: <179749354765.26825.8257544397290736720.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1602;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=QkR0uVArFQ1WgPXOMOW4254pysmSLonC0gr8sFV9slQ=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVJ+tpv/v7UGLnugTvnImFq6y2TJm77J1mymYR89Lcr
 s49u2KsOkpZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAiAu0M/6MUZcQuey0zXCWx
 lOOV7N1u56cKRyw5Pxhuk2j4fUrX1IuR4RTjFpfldvNELbgqO44fMtwSaB5ndtE6aO4G8fyDSca
 RbAA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On Qualcomm SoCs where Gunyah Hypervisor owns the APSS watchdog, such as
> SC7280/QCM6490, the node is marked status = "reserved", so U-Boot
> never binds qcom_wdt and "wdt list" is empty.
> 
> With QCOM_EL2_GUNYAH_EXIT_SUPPORT, U-Boot exits Gunyah early and runs
> at EL2 (from EL1), and the watchdog is free to use. In that case set
> any reserved "qcom,kpss-wdt" node to "okay" in the live tree. SoCs
> whose watchdog is not reserved are left untouched.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> diff --git a/arch/arm/mach-snapdragon/of_fixup.c b/arch/arm/mach-snapdragon/of_fixup.c
> index 586a5f4d553..5bc3b8ed4b6 100644
> --- a/arch/arm/mach-snapdragon/of_fixup.c
> +++ b/arch/arm/mach-snapdragon/of_fixup.c
> @@ -18,6 +18,7 @@
>  
>  #define pr_fmt(fmt) "of_fixup: " fmt
>  
> +#include <asm/system.h>
>  #include <dt-bindings/input/linux-event-codes.h>
>  #include <dm/of_access.h>
>  #include <dm/of.h>
> @@ -260,6 +261,38 @@ static void add_optee_node(struct device_node *root)
>  	}
>  }
>  
> +/*
> + * The APSS watchdog is marked "reserved" on SoCs where Gunyah hypervisor owns it.
> + * Once Gunyah has been exited it is free for U-Boot to use.
> + */
> +static void fixup_wdt_node(struct device_node *root)

I agree with Stephan here. Applying the existing -el2.dtbo at build time when
QCOM_EL2_GUNYAH_EXIT_SUPPORT is enabled is rather the proper fix, as it covers the
watchdog as well as the other EL2 specific DT changes, for both U-Boot and Linux.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
