Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B8E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cRBAQ2Np;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=no9GK0Qg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 902CE60E93;
	Thu, 17 Dec 2026 07:54:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VM36VAL2DZVE; Thu, 17 Dec 2026 07:54:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E618860B49
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494059;
	b=YWixTZkZqQCBct6laS8lMviHaPt3sXW9KIgtNigwJ5+hd3ul+WlrbW4BigtMKWP2MHK9
	 OP/9KxTkDMI6GnKU1WUcIkebWJPLQz9DtQrknDPKNQS5xmGgqfEPmedKIfF5B/RvCoMea
	 mEA+SYSQuL++UMCY3Vj/blEU0d08eRH/OuJledBjoOOzOomiMJwlvR8189C+Gz8FS37b7
	 VePTtdSYjb4L39is/i1xn4X1WgGQrbK5ri0XQ4WwIIavDVYqFn7mspzJeKp3ZwLD8Rjkp
	 Jb/gpui5e9OrVyvUNVGZGxz9Ga3EVRoCo4GeSIyC7/8Jj76BmgTKXAImsga9oC454OA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jmd4bC6+if92rAU6rh3Tu0TTVrw312sjFbOThaDBVmw=;
	b=D+FLCeBgYXQxOpPauEPYuoKpHm2FfThZOnDSKQmQFO2zUkas1wLr5jhuB75tlBGbA0YE
	 Rj79aSw8cBHNLa6Mq/6Dum3BtLFvT/GGwtvViDBkdMDGIn8UXoW84p/OltRW3y26Ot/Kr
	 r4qvrP63ilEli3lMgMtu2AqvYZJ53aFXjD7OyTDJrPLB4erJcquTgS15wiCUBceoYpuqG
	 YjtEMcKVG8KfvjcXLvHVX+ATazMk16gPUQnQpO5swHOodEjwy9xA7Vpz7K9KV336pOln2
	 6mAs60zG/S23urmg7+1DlkQokizeWIIoD7JulMeYFT4Y9wWNGOikZN5U65IqkQhK7Qw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494059;
	bh=jmd4bC6+if92rAU6rh3Tu0TTVrw312sjFbOThaDBVmw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cRBAQ2NpTm1pgdfOn2NQSBYXA0D9hD1QfLmAjBwlpTEbheNBgcT1Lk91HpeyK1FkM
	 JH6AjLusKdsuewAGBQ4TxrEIWicstBvXxKmOs1eCsP/G6aRYIZZtJ8cg5lL+i40Nz2
	 iE/ozBmyVU+WTNv8z4Gp/yL3dxEgq81dxuRHBlleuPDKXJg0tc7M8yPRWChvIP+iTm
	 PFlRnACjSGp8T2ZMivrJyclmm1jReVIdCdsJo9TLyrQ/CcmNaGWT8LxMHboyP546pj
	 pgboHco0n2p1qVC4892zA8aCtWzrH3hhvi4WVzK7XyBJCmxbKY7747OAFCZkJ6wAgo
	 rVGRoBo6REDCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E618860B49;
	Thu, 17 Dec 2026 07:54:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 895C81A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:54:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6F90E82057
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:54:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sBBxznR5mDZ2 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:54:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C6D3082025
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=no9GK0Qg
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C6D3082025
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:54:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3316460E5E;
 Thu, 17 Dec 2026 07:54:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3771F00936;
 Thu, 17 Dec 2026 07:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494054;
 bh=jmd4bC6+if92rAU6rh3Tu0TTVrw312sjFbOThaDBVmw=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=no9GK0QghF3/9z++TFb2jADvut8GXxEHkdxJgZBCXv3YN7yBoDysJp6wL9y16HqHO
 nI12bkILLa+KjxaeO/q/Wn9ZrFcMQ3lf6DnWNzmWzF2NYTZjqZR2PgJ0hxRIza+TE/
 HQQc+I359Wce/53SRGUcyGANnV56bEtK8Jg4QA97jffduPi8fy7KZXSGd0cteLmlDe
 oKA/CsYhX+FxmPuE7x5WZicmmINrEbPpmmA0ZH97G0O8TXVzB8aA32fSstEo3M5Upv
 lf3si6rZLDwLYnbM53Jh8LLv0V0CZec+tLtsIxkZTL2KkkO/eS0WAmVFZTtelIELHK
 0iS0FrXxmSVLw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] configs: qcom-snagboot: enable poweroff via
 sysreset uclass
From: Sumit Garg <sumit.garg@kernel.org>
To: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, 
 balaji.selvanathan@oss.qualcomm.com, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20260926072736.3351143-3-sumit.dhami@oss.qualcomm.com>
References: <20260926072736.3351143-1-sumit.dhami@oss.qualcomm.com>
 <20260926072736.3351143-3-sumit.dhami@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:24:04 +0530
Message-Id: <179749404444.26825.14336365143462677273.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=581;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=lHRQ/HHj/XgczXw5/xF7/mCs6FGom9zA3QQlM6BuqsI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVpyoIS9+S/7beZP+XN0F/fksdm/vdf8t94fs7nydkl
 aiJBduodJSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBEZu9mZHhQKs/y8nrX20OW
 OY/emXtvSOnmLN6nJrPGJvOb/TvH2nWMDHevbPxxn3Wa/8MzfbbfrtTwLurZ7dl+fMfNqjsqhq0
 lG3gB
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> CONFIG_CMD_POWEROFF's do_poweroff() is normally provided by
> drivers/firmware/psci.c, which is unavailable in Snagboot mode since
> CONFIG_PSCI_RESET is disabled.
> 
> Enable CONFIG_SYSRESET_CMD_POWEROFF so that sysreset-uclass.c's
> do_poweroff() is used instead, routing through the qcom-pshold driver
> configuring the reset type to SHUTDOWN in PON_PBS_PS_HOLD_SW_CTL
> register.
> 
> Signed-off-by: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
