Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD423606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 21:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tjnElIzM;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=MIt2FmTX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4811C406F6;
	Sat,  5 Dec 2026 21:51:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JWVf3Yul8o8L; Sat,  5 Dec 2026 21:51:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 51CF0406F7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796507513;
	b=Z+rsbmyshxf3Howf2TRTiX1BAAh/Fo673DnYr+TXxHlzaTq9VinFip0t6jJp4nR/5Nfj
	 FAGFnHEY4DRYJFaDphOVYDLBecbti+XoUDldDiNogDUwwXKZmVlIcxIBMmpy5/jL9Tnjr
	 HlR3tiI6PkHyc67MkGkIGVHAJJ2ffcAX+YFA/X26RmLo3LFCsACTUzH/3HCxfYrbtiAYo
	 IMzOEY07XMOjiUazGaJXwybLc4jq4l9OFBbOaSAKnEaaHTuXHyx/T4aFcv4xlrUiC5tp2
	 BknXCsGTVaQ49p2rLY4DOilXSKvSdzgonGwX5wDUA2cyKX0afGbatYXu/KgG3cz1qYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796507513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dw8Hxmpl+o68PB/7FkReekAgA94dwRa7gbmQiHR9mzg=;
	b=GOfSkOejPMlAgSe5I7a83mnzLfCaM1RyBjp1n1hjDcW1v5pcM0aez5yIc3VOSxzlQACO
	 qG/OU1m17DnG6Dp2bklNk7lwjrOApQ4M5f/B/J6JSfHRXb0mqNtesh5lK0k5LhGUM0hkC
	 KchMy5TVxrTkwd1wxq4IxzfU4isHtguUXus4RteEPOrGFUgrQrvGNdvVmGAf6imlyh5m1
	 rD3afSw8KcvNe/J347naBGo29CoG5qCs4K8kc90F1KRyAU7sTFVy/dLILQC/4y0LtPlbq
	 xjjfR8vqqwhGMr7rXGivNfcnlIEqn7pFs0fZ9XUENCF8wD5+X0mWunNePkM4xMboUsw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796507513;
	bh=dw8Hxmpl+o68PB/7FkReekAgA94dwRa7gbmQiHR9mzg=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tjnElIzM+YknrFsGkGEO9TNPJoILYiRvrc/YVqQf9HsyZAOeB35ZJnrDezx3BD2Ag
	 +Hc1trh1BqpjJ7w/iyYiaFQ2yEu2LQZFcHCCQLUP4rJcrwh+wZ/CCOcCuZiGXrhSac
	 qRnF3WiHKoqBM3UaDFxSKbldICYsbxTTNNRt0l6kkhKdPtEIkn/ttMuaOpJFKGdsF7
	 die5nW2scA7dyiO2POF8O9PYgyrRZq3JONpdCSIIEl5Q5J9wRdA+cyhkSTlu4V/Okw
	 UdvYS9QlC03Atcb4kig8KUIkWXPMAVWjYBhN8vpXlzs1/B8XQngrtic6fs4DA+9HPp
	 tlL1GYbJVfNzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51CF0406F7;
	Sat,  5 Dec 2026 21:51:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 96C81158
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 21:51:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 884FD4005F
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 21:51:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3D_FFYUmwDpl for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 21:51:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 867F940052
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::102"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=MIt2FmTX
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 867F940052
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 21:51:51 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jhhsH5p3zzKnD8;
 Sat, 05 Dec 2026 22:51:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796507507;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dw8Hxmpl+o68PB/7FkReekAgA94dwRa7gbmQiHR9mzg=;
 b=MIt2FmTXca2tkDFpHEKDCeiExIrFcyfKN9h106ihq/lN8X+CgR/7z/6e05mwxCdTeJQHQY
 fY+W0Yw8T8zvOZy4fOVS8vteym21qdEFR5e3Tsc61rA2crEtweUeEHyfHwARRxvREXFCOY
 VhnVrCQvMGpwZKD6HYx98NXdfnVYFS6dNI8PINPWrvYASYMOrPCOMsDE1lcv6iq0X9AILY
 1I/P95+labDmafKfvOEoA1WuCukWfBr+7aVACSAlq1+vkIFwFHAFp7reTtbY5UoChPmYml
 j2W0K2EHVJ3FFmDKA80RB02VoOv7xkWJB9Lvmdi5pixi/HBOvSlhM91C0+hmzA==
Message-ID: <95621a9b-dfc8-46c1-b1f9-85ad5c8c5021@mailbox.org>
Date: Sat, 5 Dec 2026 22:50:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH v2 7/8] usb: ehci-vf: enable the controller clock
To: Mehmet Fide <mehmet.fide@gmail.com>, Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
References: <20261204090515.2230210-1-mehmet.fide@gmail.com>
 <20261204090515.2230210-8-mehmet.fide@gmail.com>
Content-Language: en-US
In-Reply-To: <20261204090515.2230210-8-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: knstafu6mzpkgfr3co5jpzwyqtw9nyei
X-MBO-RS-ID: 348c10da82b5faa0887
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 10:05 AM, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> The controller clock is on only because the board code ungates it.
> Enable it in the driver, before the controller is touched.
> 
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>
