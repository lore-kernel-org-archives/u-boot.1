Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B897E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vP4f2lSY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9Pwz/L4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E46940CC9;
	Thu, 17 Dec 2026 08:14:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QMycU1WaSb9p; Thu, 17 Dec 2026 08:14:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E546D40CD9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495268;
	b=MJU92fvDqt1lYrXr+KL27i+zrg4tQ0lPFTtpXgI2UN75QyEY6cmgX+CpWR5zYtPJIldE
	 3KuLNAEaImBMgSBSi7Nk7JG6xgR+Shuz8J+7BuBcScuXR/4z1Pcp86Jj+ItACPH1gmj49
	 Stzk5d3kEjxDh50rtVrSzW7A80ksX24Lu2ve4u3oRJeeVhy6sdkWqOoe/MrGKKmRRDPPy
	 RT2CtfIJU2+A2FetFFGIvmg1TZdB76jG3lBbD9p/ouO9V9NcvD4qZm9MiyFuDl93IiKOg
	 PTyYTSRfnSyJ+Xrulo7C9F2pdskHIG+6LQWM0Y2DA0Dn5JtMpfnpmtqSH7i8PsKGxeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OlCySlYnnPlnM86etIHLyqky6mQCmcW4mB2HdT8AbQI=;
	b=PWCK9BBCSCQ72LJ+BLx3mqKiCnSmhZZVFk85TWOE45mpqGAd01vxUsTqU3iYcbduD9fu
	 jXL9DvZ6WLXdcrhVjZNO5Jqxox+RKhgmAMUwIbCl4zT8S2TUGEWe0tzzVRur/B5eANax6
	 znv8HbnCj/pcQBu8P5phq5IF/iQILrGw/JTHllY+pH0GJT6Y/UmiiVbjVZELvEOgfpSv5
	 wIhMdAaSJuYScpE1OtlmR75PMcyMjHVNXab3sfOueFe/8DpIrnt2WsUDqMZlprGiQkP0I
	 jxkXR3N0VloXpiOl65R8/AAYIFWsCGUF4O5WB24Nq3VNpjSi2i0lEG5almOq0jmVjCQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495268;
	bh=OlCySlYnnPlnM86etIHLyqky6mQCmcW4mB2HdT8AbQI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vP4f2lSYVNg7S3CoTXOi8yFUHxCFyTV8enY0QyIt2bcnMUKwDT1KvQa7rQPpDmULG
	 ttmt1Bhi2MVKdwJippLyl0olESK8/IUoKh2m1k4kxxpf4KsJuZbFMN2SHb1PMOsy4f
	 7sNRtoNq84kTNCaA8AyU96NYYKPZlTssB2JJBccuxZJclEedg8ULx6AFvP5lWyWYIJ
	 cqE/72pKzEO5UMTShPGVQmtN3Ge6jOHexs03luxpRMLN7kTGwm7c4CdrBRN9jTjHIm
	 Hx/epu+t3UZ0icYRUyZA7+opqVbDEVVzwdQ8dCe4yMWgaj6Jx0qMSqefAkXJafPvFM
	 fz/sc97wQQjyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E546D40CD9;
	Thu, 17 Dec 2026 08:14:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9276D111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 78982820C2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GwfYIaVZOIRn for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:14:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B8D9382064
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=g9Pwz/L4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B8D9382064
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EB11640C34;
 Thu, 17 Dec 2026 08:14:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 588981F00936;
 Thu, 17 Dec 2026 08:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495264;
 bh=OlCySlYnnPlnM86etIHLyqky6mQCmcW4mB2HdT8AbQI=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=g9Pwz/L4z8ZV3gsigg0QY85v6rUhgArAvbIRlR6wtkaQIAa9kBmxapmdeOTWkEZEA
 hvEphSJI0h6QGIPnqsIBOwVq5FQX4Hx5BXhYxnf31O8RqF394aGuC1yAoHtnsjxuxr
 j9q3KYhSPvoBJCgg2fl6T9wrqh72CyJ16mvSlBDVP9OnuDWvNE6C11Fv+duZx2Hped
 5qhDDsdqFpCADZXyUUeBwP3laIiDA+2hqu1Q6w+N6PaTnH7kPcy4Ln1ZJHvTII+kNk
 na0XpF+KjJK+tfN7EIALPaO09Ed0GVl5+ONn0u3H6+PEzXcunK1NUwQu1+j3K3qGmy
 l4RzMASvfMs5A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/5] usb: tcpm: Add Qualcomm PMIC Type-C port driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Peng Fan <peng.fan@nxp.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Anshul Dalal <anshuld@ti.com>, 
 Yixun Lan <dlan@kernel.org>, 
 Stefan Eichenberger <stefan.eichenberger@toradex.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Dave Klotz <DaveWK225@protonmail.com>
In-Reply-To: <20261119-qcom-pmic-typec-v1-2-d197e6d7da5a@oss.qualcomm.com>
References: <20261119-qcom-pmic-typec-v1-0-d197e6d7da5a@oss.qualcomm.com>
 <20261119-qcom-pmic-typec-v1-2-d197e6d7da5a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:44:13 +0530
Message-Id: <179749525382.26825.17795815354831576845.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=470;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=oyMP+JtGOJ8DHiJBwEXHFxgyyGQ9LxjPWnjrK6Z+jgI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZ94KXXO/VOrCm22fD7bO9d38/VP+6i/bCnt5zdN2q
 c6e+mH/nY4SFgYxLgZZMUWW1K/fpm0T+lcbanWCB2YOKxPIEAYuTgGYCFMDw/cQYVfnDYJtO96+
 5f9U/T7C0nx2T1j4xmn8EXNP6B5Vs2FkWMN3YLegTVLCjE3KW5g7z7dPulH+IuR8n638uTMLC6b
 acAMA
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

> Add a TCPM driver for the Type-C port block found on Qualcomm PMICs
> such as PMI632 and PM4125. It handles CC attach detection and VBUS.
> There is no USB PD support.
> 
> Taken from Linux commit a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC
> Type-C driver").
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
