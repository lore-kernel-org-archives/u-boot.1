Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20741606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 05:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HB+krzTD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=SJGVSXYb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF74860603;
	Mon, 30 Nov 2026 05:06:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id spK88d6iqj7S; Mon, 30 Nov 2026 05:06:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E946E605F9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796015160;
	b=fYMewGlcGuNnHdLZsX99YKlkfZWtJHZWnZBg2Ivm5z5PFhMsVDAr4SdEIyIeRAqHCPbQ
	 EkzI5TAL6zHfgfSjIVJEzYd8jnNJSS4RKnHHXPfqUhtFs1S3Si5fHaZnmqCO37cZNtv/z
	 l/wZeEVxT/vQiEN2LIDSEjNYf5YIvsB+1MHAEr8ojLNFRszzSYDy3zVWUQbng00Pw26bc
	 Ms7GyA0rBUtTKuTwLla3meDvVEvHlUNIKgYD6FMQn/vGsr/nykeRVvWv3sFtXnIFhHv6o
	 hX0Lp96TnQwWzjFYUmiSrWmRVOU0smD2raXRFBwcEYx422+snl9Qz4yrFQc9bmOfGPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796015160;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=g4B9NPHcgfnEnPi1dh93kS3wTxPx/Bi5YvVVywkfdm8=;
	b=cQyVQjD8gnPmkxkCnEKd5HKJdeEtjzlYaUD3qCuMQdhkDlB5iezIc1rYD2Dt7sNwEzTq
	 NXQxj7w++G1pRTxqe32/LUHCsZ/b7vn0/cNNOMKnOKV+vcAHVGp18eampfgnuOu6BSt5a
	 YZbm76Tsko7WnVGzDa5FA1VhecC8nFmGHDd4PqDNRv+V5hRrStSKvISGsdsy+LeuYLiSI
	 SwNUTeVvIfhd5oBbJsimAtqpOPJrseozcytL1J8rEhtwqRGKat/n1gkNx7IErtVLDdOpA
	 49zYwKopUOdfMddSnI1pvIIpZsPUUx07v1FSCiNU6Vg41rzaEavGSNZgtUHHxIdLj8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796015160;
	bh=g4B9NPHcgfnEnPi1dh93kS3wTxPx/Bi5YvVVywkfdm8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HB+krzTDV6stQVbCYY/3AgXFKODFvPJHBzmH1TCbacvi4ef8K1Bu9bPG6auzFWlM8
	 JttZQYZ2izPOog9EiT28dwapsx+z81F11WF4i6o1heAq+YauuBB72VmwQl833qVKGT
	 GQBWGSSCMOTY2cNoPlGlEqA004ur724uIzxKedS3SWAQerhyPZcq3XWg8zix2aI54Y
	 NhnnkOgXdOlMnAAEF+5E65S1jt0UiD6ZkaMFXdMGY4yC7nn0a4/gw9opl3+7We0TBe
	 Csxqe91s30EFIs32fk0cL6yFFDujolVabxsWymTFfvXZXf2cvmwF7qQo8XuJlh8Gj2
	 wBKGiqwV8CBRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E946E605F9;
	Mon, 30 Nov 2026 05:05:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ACA302BD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 05:05:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9714C40564
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 05:05:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nPTKtiQW_ozV for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 05:05:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 391BB4053D
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=136.143.169.17
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.143.169.17;
 helo=sender-op-o17.zoho.eu; envelope-from=iav@iav.lv; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256
 header.s=zoho header.b=SJGVSXYb
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 391BB4053D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 05:05:55 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=SJGVSXYb6aExT2qKxdDyNdGh3/9i+y5zMdxpIv3r1K3xNlTSwGJ9EI3cG19preeopHfhmU365/hEWx36cs/yN/pwGdsE7eoc0++rLzsU3qPIrsY9Pxruw+7vwcQDae3fk8SKfTsC4WOcV52TprAgdFg38Hns+0039/TN0YXHhyc=;
 c=relaxed/relaxed; s=zoho; d=iav.lv; v=1;
 bh=g4B9NPHcgfnEnPi1dh93kS3wTxPx/Bi5YvVVywkfdm8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796015146899732.7058329381966;
 Mon, 30 Nov 2026 06:05:46 +0100 (CET)
Date: Mon, 30 Nov 2026 07:05:45 +0200
From: Igor Velkov <iav@iav.lv>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Cc: Simon Glass <sjg@chromium.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Adriano Cordova <adrianox@gmail.com>, u-boot@lists.u-boot-project.org,
 Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH v2 0/8] cmd: lwip: wget: write the download to a block
 device
Message-ID: <20261130-wget-v2-lwip-note-1@iav.lv>
In-Reply-To: <20261123-b4-wget-blk-r4-v2-0-073d800a5aaa@iav.lv>
References: <20261123-b4-wget-blk-r4-v2-0-073d800a5aaa@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A note on the lwIP side of this series. lwIP has taken the changes that
patches 1 and 5 make to lib/lwip/lwip, line for line: dc8f3b0b4112
("http_client: move HTTPC_CONTENT_LEN_INVALID to http_client.h") and
9b2db1e2367e ("http_client: find Content-Length whatever its case"),
both planned for 2.2.2. A later resync brings in the same lines.

The 64-bit length of patch 4 is with lwIP as patch #10660, there with a
typedef that is u64_t where the compiler has one. If lwIP takes it, I
will bring patch 4 in line with it in the next version.

Nothing changes in v2.

--
Igor Velkov <iav@iav.lv>
