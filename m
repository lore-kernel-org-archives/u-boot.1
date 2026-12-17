Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC04606A685
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vGJh0ejO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/aPJ/Xx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A01D60ED7;
	Thu, 17 Dec 2026 08:36:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3bYtvp0rcDFH; Thu, 17 Dec 2026 08:36:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8B9F660E91
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496614;
	b=LiuKcsSWaitCy70SFEJLVfkRwtIbNDzbFD0fG1G2StT5aRyfbNgUfz7gWLCne17jRPTN
	 mgUARPKLbwvqpAtDWfE7tY/hHHCjGO9q2T4ar3z9i50HbufQZjt+rqvaMmnTx+RUr1G2G
	 65HclmmkALXMqQlS7wQoGnQDyPu8Hw4ZfYqKWPj2ccGex9pcH9fcovSnXcntsg9K+3GnF
	 geBBrzum/WmdU8TxOARNWiMNI5X5NELbq1ROFb2x5MQzlWaZcozKaPyLfpq5mm5sd+NC7
	 YT66MrggbyQkyJRDkUanWdcculDraDoGR5UZdmETrkgU4QXgHDtaab2HnBKWWJU2Q9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496614;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=faRuiCJFx1knOOgHUCTtVWwBbUIjJXTqAOaIZI48aqw=;
	b=ObTcZH5GUiDtCO/E6Fb1n5YANIrmkPINTNeSyZse5yXOkaJTaoT1/kvdZ7LkNJc25Z9r
	 8i78UEknMhmPSz4n4ZtPAK4yPzX6s0/GJtPq8nIkJ/CXMWE4HJPqbfcNvAP2KO2zaCUKZ
	 0WndPG3C2kQMN1WzYPk2U1lcJYYt2UJnwzFcjc3eWEPPpTSEQm0GO03hHYuZnGFb+L2S/
	 9jgXR8DJkNcUDQouCTeQ2gk1nrlZJZ2QCEV88AuFFJGqhXUBHZK1d0668gSFiyxBSRPVG
	 FUswKYnLdVxYcvhajRLALL0xnb4aB5AuTMHHNZHQaehcZJZD3HI15ktkuVBfa5O4D0g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496614;
	bh=faRuiCJFx1knOOgHUCTtVWwBbUIjJXTqAOaIZI48aqw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vGJh0ejOBLVRang8iai0KIGeQQF4GOhCP/2lR2HvwY1ifI/PUmQGM7AC5XN3hhtYs
	 oCcCdXBLJtpvhDoSiJ8VXu46Ja7+cB3r/41u5siC1DLvrLFo9OS1+Rysohr91kgFEj
	 LamfaQ5GSDvwGb09MradVPGmzfvJA3vjvZUg5OaJg3sOu2nGPsGkedihkiLAzmkKR3
	 4jAzCoKOTHcmewMb0K5MJClw2YmAdNvJaj1KNGsyR9eM6o9CmWn6j5EJa5IA3RWuQY
	 XJx6Ud2SURgoTues7ShF6E8J4FLxPVTM9rrdtXpXXsv4v7MrbvlfHsnNNPPrr60EV2
	 3UrXQLGoxIbFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8B9F660E91;
	Thu, 17 Dec 2026 08:36:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 99155E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:36:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7F1A581253
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:36:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BeF_H6kqClDM for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:36:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DFDD28122F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=P/aPJ/Xx
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DFDD28122F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:36:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3223846757;
 Thu, 17 Dec 2026 08:36:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F053C1F00936;
 Thu, 17 Dec 2026 08:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496611;
 bh=faRuiCJFx1knOOgHUCTtVWwBbUIjJXTqAOaIZI48aqw=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=P/aPJ/Xx7dXVj0221MedOce57ypoBhPLQTeXiUcmJdSn0yBGrF/ZrcK07WBy9mBiT
 ZSr9ysZ0bTqWGu9pEPalF4mJQowU6VU0020hjqyvkGDoTqfFbIEGKS2I+OyJxSSr5z
 sm2UGcQ/MDbscM2Z12rqFWoRWupCcDmbVGkOsGykx2ERye4XV0YN7cZwbhzOP66w4a
 CjtaBOEZAXvzXyRR57a4ZK7XiyiXsL0vsHZE3eqytW3sH+8j7/wBG82jkZMS3/ksXu
 J68rKB/ryOc5z/c2zbHGZP25ssFNABmrPK/Whl5jmTNyTb205nkf/q8YUigQXKVKXq
 5DmACx8QFXfbQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RESEND v5 4/7] mach-snapdragon: enter fastboot on
 bootloader reboot reason
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: sjg@chromium.org, trini@konsulko.com, casey.connolly@linaro.org, 
 neil.armstrong@linaro.org, sumit.garg@kernel.org, seanga2@gmail.com, 
 alchark@flipper.net, lucienzx159@gmail.com, daniel@makrotopia.org, 
 michal.simek@amd.com, nathbappai@gmail.com, Michael.Srba@seznam.cz, 
 jbx6244@gmail.com, marcello.bauer@9elements.com, anshuld@ti.com, 
 tan.siewert@9elements.com, james.hilliard1@gmail.com, 
 u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io
In-Reply-To: <20261009181252.2334254-5-aswin.murugan@oss.qualcomm.com>
References: <20261009181252.2334254-1-aswin.murugan@oss.qualcomm.com>
 <20261009181252.2334254-5-aswin.murugan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:06:26 +0530
Message-Id: <179749658690.26825.7738859707170690587.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=523;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=+vJhrAhsPVo1ocKz97jDtv66KVY/6bJXJmuf4TtU/GU=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV5/NNfJVaIelU2Hy3VkHlu+jmNrWk1Wxhj/f+Ovz/m
 wLPs1vdHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRKH2Gv3KpdlpBX9W9A9Xk
 tlt9e3Ll6trHQfEC7TnfI9/93TjZgpnhn9bVsG8+L1eJcM/97XS1+ka80fnPccf9j/um2R/5wnL
 iHgcA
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Update preboot to check the reboot-mode environment variable
> and automatically enter fastboot mode when the reboot reason
> is "bootloader". This enables 'adb reboot bootloader'
> functionality on Qualcomm platforms.
> 
> The reboot-mode variable is set by the reboot-mode uclass
> via EVT_LAST_STAGE_INIT before preboot runs.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
