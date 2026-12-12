Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2165F606A32E
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 10:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sHxqBO7x;
	dkim=pass (2048-bit key, unprotected) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=fsOrkGBe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BECF640AE1;
	Sat, 12 Dec 2026 10:24:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cBelXVBgh1ay; Sat, 12 Dec 2026 10:24:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7B69140AAD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797071097;
	b=Repsm0OcPNldwCZ54TVIL9skuR+XhX+XRruF85UFu24AwuYz8+q2TWzMI2jVZRmBMNO+
	 GCt5wOFEIDUgx0u6AQCrGbeHicnSAKHNQkgu286fr1uAQCZbw5GEy+UiGgk/iQAbMJSUk
	 1rmn5uxayzCoNl2ZHzghaV9SSTIjAoYSUB2ZRCCGElUgxJDYpsQxM6xDAnDMJjpxfvMnm
	 1Wec8DCaEoeRrWzmSC0BDPUNrE/nnX07o+TEZ1GX/ku5090HxHSNMS6zPTvJUQCTYSFlN
	 Owy4DYU0/RHeju+z98g/f/EnOI5qLRXCo9nFylU4op2YI9qbn7QjAcQhBNNS8PotLlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797071097;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:Date:
	 Message-Id:From:To:Cc:In-Reply-To:Subject:References:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xUZe6SYE4W++shdgXn6bHDDFZAX4Ae7HuRd9NfJUxCo=;
	b=T2rtZynTR3mRBcmM/Qd/aJqBI5VGSeCNefLJTmndVUvAwUsd1guysDDi7QWGx5UU+m8o
	 5eXhpsLHbTDnSI7pxpDtLvL4J18DPNDjG8VpZ91c+KrUON5vkMpDlB0LIGkgdvviLuwla
	 V4BmMnmyoXcXY0Zkf4ihRkEeHpQRWLBdcsdtWq91FBmxYfohaAKO+LyVkruYnE5GtO97c
	 nCvP/CN5XK1jiQ5KZ/7zyRAPC+rVvDSspYyy87sD3IFQvlvy2S5W31SS+SlC8YuD3YyvB
	 5/iN92Nnuvd9MZYmhO+vh3WH7xMuWi08leZ7/jGiwZwSxOgWK5BEkNBs8DRNOCrFKLg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797071097;
	bh=xUZe6SYE4W++shdgXn6bHDDFZAX4Ae7HuRd9NfJUxCo=;
	h=Date:From:To:Cc:In-Reply-To:Subject:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sHxqBO7xx7KNnVUtiL5+myyPl+UUyta/AdkpPeXv6z5Fu/cUgLodXmDFzEmeoIoie
	 KLfzpkV4sht21gtNyx2dTNV2KzZNkk1KpiHyjPGJwPZCBZ4dlVJtcmN0Dc8Xz/G13i
	 rkwNqWKWPvDAi2yRFEzdDkoETQw4HlME/WcjHiH55BSYRi8URZ6IdT2lBFtxdQZMhp
	 eU8y+YPZTLVzUbesEjd3ckCiixfjCPg0PmjAvFc769vbQ6V8VKMzD6tZo+GelCtFbr
	 snYkYxQ2hSCPvnZA2QQlH+CCj9R7gcxwWhHs2p/n1sd180Tf4YI+pmo1B1t9szR/kT
	 hFOTl+YVQ6IjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7B69140AAD;
	Sat, 12 Dec 2026 10:24:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C83BA372
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:24:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AE3338129B
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:24:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3oRqzMJqUs3j for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 10:24:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 78F3181298
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=195.121.94.167
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.121.94.167;
 helo=ewsoutbound.kpnmail.nl; envelope-from=mark.kettenis@xs4all.nl;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256
 header.s=xs4all01 header.b=fsOrkGBe
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.167])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 78F3181298
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 10:24:52 +0000 (UTC)
X-KPN-MessageId: 41f9021d-f616-11f1-a69b-005056abbe64
Received: from smtp.kpnmail.nl (unknown [10.31.155.37])
 by ewsoutbound.so.kpn.org (Halon) with ESMTPS
 id 41f9021d-f616-11f1-a69b-005056abbe64;
 Sat, 12 Dec 2026 11:24:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xs4all.nl; s=xs4all01;
 h=subject:to:from:message-id:date;
 bh=xUZe6SYE4W++shdgXn6bHDDFZAX4Ae7HuRd9NfJUxCo=;
 b=fsOrkGBeyVEowQT7UctcHVAfbfG8BrJcWU2KA3ZNDNcyOCJ+4GUmCMAc6saBnZKioiVNqQdbsdfaM
 bV9Dimbd9XnpPPtnfFZQqd7cSKl++w66yv+L09ieb6/Mj8c+te6r201NrQw8EdSKycSgd0dX8AqnEY
 x+YeYBWkd/XW62sQCsId5zei2lkYG5QN5/ZYV3nOzIL4MLfPbn7JHiLYkWY6gEoTOhwfTdtqlIZ22Y
 4sQIMpjiWcZeZpo6H1xy1nHk/QMwB4n8RRCFco4mKii2umRmiIgTvg0HUpk6v3t/uBWwnpjAyVY2jP
 pPMrgBdRlwwq8JekMbPaqIL5sSR47Fg==
X-KPN-MID: 33|v9sPITVFKkQRDKuq5jEMGy+d97S5pEns5TfvVomqI2sWydFERjKNG87VdY252Nx
 sYI36f6Uyek11xGZ1waEUidJfzM1vd955rCNs694osSw=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|md0MMp7ydddu3JxhVyf3Wnjny4kIWanLvO45WJ1zraOq4kdrquNWaZAyPQDLy2Q
 obnJXR1WR1O8iLUwtlbqXvA==
Received: from bloch.sibelius.xs4all.nl (80-61-163-207.fixed.kpn.net
 [80.61.163.207]) by smtp.xs4all.nl (Halon) with ESMTPSA
 id 41827362-f616-11f1-af02-005056ab1411;
 Sat, 12 Dec 2026 11:24:48 +0100 (CET)
Date: Sat, 12 Dec 2026 11:24:47 +0100
Message-Id: <87zeuag5jk.fsf@bloch.sibelius.xs4all.nl>
From: Mark Kettenis <mark.kettenis@xs4all.nl>
To: "iakov" <iakov@iakov.de>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com,
 kettenis@openbsd.org, j@jannau.net, peng.fan@nxp.com, ye.li@nxp.com
In-Reply-To: <ad93be56-7d0f-ef0f-6c46-3c0d3bca337a@iakov.de>
Subject: Re: [PATCH] iommu: Fix IOMMU setup for PCI devices without a DT node
References: <ad93be56-7d0f-ef0f-6c46-3c0d3bca337a@iakov.de>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

> From: "iakov" <iakov@iakov.de>
> Date: Sat, 12 Dec 2026 01:55:31 +0100

Hi Iakov,

Looks like you attached the same diff twice, but with a slightly
different commit message.  FWIW, the diff looks good to me and the
message in "iommu-fix-setupfor-pci-devices-without-a-DT-1.patch" seems
better.

Reviewed-by: Mark Kettenis <kettenis@openbsd.org>

> [2:text/x-patch Show Save:iommu-fix-setupfor-pci-devices-without-a-DT-1.patch (3kB)]
> 
> 
> [3:text/x-patch Show Save:iommu-fix-setupfor-pci-devices-without-a-DT.patch (3kB)]
> 
