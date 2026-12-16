Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7572F606A326
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qmk9UFwk;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=j9b0Ge3c
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4118760621;
	Wed, 16 Dec 2026 13:15:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0e6RvoSIEO2O; Wed, 16 Dec 2026 13:15:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D0EC60681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797426927;
	b=TFw4BPwvG2Z4nGJEHwVOEWAZ609CKzYIz9R/6LAp/h5097OZFQ5eGIjX1VNI6DmqBgZO
	 7/kYUIJ6iVsNnHJ/0TCEuwcVBpvGPsYanc2xi6XO+VWLPIKuQPHIVRMYLcDrP/ELqwoVu
	 VkrghklObWcV+5n/qkceMapu4YQaRvj+WP9IchI7ceXUWJEGKwUrFx7depZARcQ1k3PeU
	 uYd2WVPSn0FWtiZbavRL/epV9y/PwmFZ5RoBFgnqhRUgbXzrhAwMDyfga3rdAQEW2Va5l
	 ToYyFa3MGWKTSvtUUtqgHlTBkm3+FBSGssRUuP8OuER4Jee+U9ruWqCa962VqRIlVxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797426927;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T03TQjuMs2tCSd0jIWcJqOPdS5cmT8HNk4u+oHyyv64=;
	b=jP2FjbZJn8j5lxd355DFfVMZTH8SJ01/Qkl3anNSEHRL+mLU/9l/zUU9stioIwMphY8G
	 k9xfcI2/r/sN/Pq+dvOogoDVUizUFhrXivMHEU7K4127wxmb3fVeiHC4+8SCVXxORJHfL
	 5qr2Gw+wibcqbsaJDafOxsVLBf4v3MyJPOTiqEfds2Aqw7+EOiAGd/eJIZZVH4WjomV9T
	 MXP/POpeInhfIxCx0GBIvjb9Jf96R8DQCZB4KCbPBzuKSs/EWS5GtbU6mCQrJgxJ34Mfj
	 EI8hygQaA2dI2uEnrnUPOxms3DTC6tCcO63XVUCyj0Z8nI2pNqZQxKrkB/NkJYqkumg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797426927;
	bh=T03TQjuMs2tCSd0jIWcJqOPdS5cmT8HNk4u+oHyyv64=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qmk9UFwkDfZOU513rgX/rWEbDZkEXcjGjrKEplt4XzY2/05IMTP1Si4EJpwC4ktwM
	 yXZokF3aOw/0FOYI6s0GeGuxTbZRxL8sXUIfN61i7q1S4zn2iyOLK4yEmhQiYumU4L
	 ejcLPtyyDNQSCOEItovU3zYv25euP2u2KdEGk/Am5ycESK+KMfFXQdkcA5EqwbeFvW
	 hqpYCeKbh3d7OjJDxwvYW+5TK8hTSxW32Wls6XoN2JmUIaBBxN8LF0za6/nhD6+qrx
	 41LO3fk2EctR7ZOIR/LWAphc+5+WnMa9fW72Fp8k6emI9vf7aNRzwWpGSgdhFPABUk
	 GMz+GSN78nLSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D0EC60681;
	Wed, 16 Dec 2026 13:15:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B3C025C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:15:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1CF5340FFF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:15:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LqLGjqXsdCZj for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:15:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BB61440FEB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=j9b0Ge3c
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BB61440FEB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:15:23 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jqDtH5X1zzMlsc;
 Wed, 16 Dec 2026 14:15:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797426919;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=T03TQjuMs2tCSd0jIWcJqOPdS5cmT8HNk4u+oHyyv64=;
 b=j9b0Ge3cW5MBISc7dgdl5ABV3pQCCxUqm8UPQ5udlgIVuM9O3G1Onef9+LkuNvVaeu3NeL
 YrqrsnR5d7AulOspFS4HowgDFLTcVkmPaAPjD8H8ZiYXwb8zywIGNW/quUD6oqgxP9QkDP
 qij8/K791+jTxNA2h4q03ctmzJHaNHchVrsiiNkJvZ4h8IwtXgzqMzBjURahH7FlY5AoiX
 d3lXIZFf2G6YToE2uKwr38dvGEorBxcJ7VYncIfhMB4UGXBUZeH6OYFqM7R5eQFGoUIUto
 KLdEPSSOmIOPyiQgqGo1HcozuuiqcYIxxIV4GbVc27iJwv/YmrVRMStOWrbxiw==
Message-ID: <c22cdff2-2e8a-437f-8322-43f1b382e238@mailbox.org>
Date: Wed, 16 Dec 2026 13:39:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/11] env: flash: Add env erase and enable it on R-Car
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Johan Jonker
 <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Bradley Morgan <bradley.morgan@linux.dev>
References: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: b343258640d8a580f6f
X-MBO-RS-META: xoe9i3szmim95gob5wfy48fxxyyzpue1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 1:30 PM, Clément Le Goffic wrote:
> Add the missing erase operation to the flash environment driver and
> enable env erase on all R-Car boards.
> Also fix an RPC setup that made the R-Car X5H Cortex-M33 port hang with
> some saved environments.
Please split this into env changes, driver changes, config changes and 
send those separately. These patches go through separate trees. Thank you.
