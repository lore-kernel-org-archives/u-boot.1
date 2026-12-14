Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB8A606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 00:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cIm+p3s0;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bowBUAbe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F0D840BDB;
	Mon, 14 Dec 2026 00:18:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ynsd5FyUf1hx; Mon, 14 Dec 2026 00:18:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 30E8540BBA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797207519;
	b=RImZQSSwqIeI7ck1LmuNmCbuSO5Z/5x5q4JsWAA/XjxuSFh9W18esAHTcanJ6/Tk8RGM
	 Vwx9hFxRKeF5lNaKtKGtwTZOetRzNPVNe2N3S0vGlRtdQjWV3/Xr5to6wlitEbE+biRZE
	 to62U0F3u6pyN+QNCEdEUCjj9sh94BwxhPUt8xAzBDcUekQmQDeyVfHRFfEkxvOMA53uB
	 b6iHp4l/qQbWpER2NIHp/O0HwjeTWh/ES86dz+ysolIMzNxLspqf7QONJWK1ZlaRekQl9
	 g5hMFqY8eC7jAS65tdeBYDOG4Fv6GbIsxPeJf1eLMJQUCwZpq9r9plCwqXdr0u6H4LQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797207519;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Fe3ZSzREwUCCm/ef/614IyqM7ZAR1wLruf6JZRV/+wA=;
	b=VSKAfOBELOsCO7tvrPyLuHwmdbn+YDuDAA04KOEPlrS7dX0CH8WRClU24tmtw3gP8l5q
	 HyEktlFXdvCatRVbVIEWl3BS7pSQzxQ7Ju8MLasbWVLd8PmUrrAknoHdm3AOOJab9Cyq1
	 ZX1sfaFVVI/na6cRpDfKVvbhGCyw5XMOZvdt84RfdBHW9oNX9DqSy0hWFGdnYNnWXgT0w
	 DpSlFnZYsCsCvu1SPy8PTcSA7xjvx+mSIA4c4KsBuvegrV+D8wq3mL6wwc1lIWmaEaqq4
	 GuSBGEBuWDB3RdX6XClEEPIwg1w8lGGW2jY49hggFmsrLi0rov0VsjDdKOdHSh1sRmQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797207519;
	bh=Fe3ZSzREwUCCm/ef/614IyqM7ZAR1wLruf6JZRV/+wA=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cIm+p3s0Iiy0S8Lnu6gOzclP8o0tMjNAxUELXdwL+UO/6pW2yb6WRnA5bSOxjWtlj
	 ViLIlSNfVSQBtvk8zRIffv5GmmaBYPWN9bH0EpwcVpZSP128OofYBBO1C3uzsN2PH4
	 kaei/sycyx88c6nLCRyIchKM1O+9j5QkqYL9a2WDtRrq3/3LIl/8jNqZxUMtp5lSTk
	 nm4oAvPB2kBCgxpotYFn1ryr/NaLUugwkCSvPFaBvOlGvQQwcG3Fvv3z/mE7BKD4lJ
	 da636ic0IT8LEl/4ZxiHwrMxQlkxEEcgGYIp2ccrtBiomKSIgMAzqK5IRxd7yocVTN
	 HwJVblnMN9GqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 30E8540BBA;
	Mon, 14 Dec 2026 00:18:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 19817762
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F3A2080E45
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4n7agVfWeMYg for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 00:18:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DEA0F80D8A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::648"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::648; helo=mail-ej1-x648.google.com;
 envelope-from=31jufawkkbh88dhjmdiitbjjbg9.7jhp-6jjogdnon.p-6jjo-kmje97o.jmb@flex--dimorinny.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=bowBUAbe
Received: from mail-ej1-x648.google.com (mail-ej1-x648.google.com
 [IPv6:2a00:1450:4864:20::648])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DEA0F80D8A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:32 +0000 (UTC)
Received: by mail-ej1-x648.google.com with SMTP id
 a640c23a62f3a-c5574beedefso248241766b.1
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 16:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797207511; x=1797812311;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Fe3ZSzREwUCCm/ef/614IyqM7ZAR1wLruf6JZRV/+wA=;
 b=bowBUAbekJ0oPerTFpsR869ukZ6kkxnGSN/mz1cpH9kilG3JfHLjKAfjmOpqYx8F8K
 Bze8m5TMvEfVTx/IZ/0o+oaqSNUQSw700ZoibF2WBbA9QeJwc/BUBlv3i0dzQmLzXUSe
 zN2ACdojoe5xOzQxRxZKXH0k7Y0YtahbaN4sQ6SL1C22hehJ0X2Ou55BGUMA6My4+Xj9
 QxAeOV0SWcbqHTpaQ5Uq+l0/uhbS5KRXflR2ev3+wX04nTHFHJlNiE2j2ZL8BrDH9wz+
 HyWOoCcUuk81QLQXndyyGhrBkyFH0GBFLK2NXOYkKvzsv058oL3cQpOSSjhaLxhyvIMJ
 sSfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797207511; x=1797812311;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fe3ZSzREwUCCm/ef/614IyqM7ZAR1wLruf6JZRV/+wA=;
 b=NNEi64txq9RXoTwIDkjFIgrqMLfk2yIVUa1+1qhLNX58lIklCDewBwpNdCqp01yr7Y
 7V2liLQerqlNDlFk+mvpx2yPPB/U+oUD5Lrsr1diwPAXGP7gpDkaW+P+tNFEcpOb1Xc7
 LzKS4tR97S4Tqtl6Wk0KO38HF2ILn7dwrzykOO8OeME7RjLhHXVkzbRu/PN4wFBSG7Ee
 3Dxa715FV1RAKjl6r50p2aqFCPd5tLcGgBhcTwukWdOAsL/oR5jmc/U2hmHSBbhTSld0
 fkxf1PIkSVFkkNBLD3LhrPDu58370U8D+9IabYR0vAHE9uuSxlhVqRUw4bZmZOxwP8O5
 dFlw==
X-Gm-Message-State: AB4q+uGKHOhUis8btr6rRsRRbdwmuELem5nAJwYGb1lhLJaZ/o/0aFN0
 JwfuGxHJFhpCxfU/i/IEpuOSw67fL4Pd+MpEa79z2Kx4zU9TbsoKcm4lNIAh8cF9fRHgnQY/Riy
 XHVV0rDGIiqmdMW7aLA==
X-Received: from edcns14-n2.prod.google.com
 ([2002:a05:6402:c6ce:20b0:6ba:1277:9974])
 (user=dimorinny job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:52da:b0:6c5:e8b1:4b64 with SMTP id
 4fb4d7f45d1cf-6c5e8b150dbmr402144a12.20.1797207510861; 
 Sun, 13 Dec 2026 16:18:30 -0800 (PST)
Date: Mon, 14 Dec 2026 00:18:29 +0000
In-Reply-To: <1b8e3713-f527-43ea-bac2-8a9e088655f5@canonical.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261124211914.3088229-1-dimorinny@google.com>
 <1b8e3713-f527-43ea-bac2-8a9e088655f5@canonical.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214001829.3160239-1-dimorinny@google.com>
Subject: Re: [PATCH next 0/2] efi: gbl: Introduce Android GBL protocol
 definitions
From: Dmitrii Merkurev <dimorinny@google.com>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: u-boot@lists.u-boot-project.org, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, Ji Luo <ji.luo@nxp.com>, 
 Ram Muthiah <rammuthiah@google.com>, Dmitrii Merkurev <didika914@gmail.com>, 
 Dmitrii Merkurev <dimorinny@google.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heinrich,

On 11/26/26 10:13, Heinrich Schuchardt wrote:
> Please, provide the location of the protocol specification so we have a
> reference point for checking your submission. The link above does not
> provide it.

Thanks for applying patch 1!

The protocol specifications are in the GBL tree in AOSP, with one
document per protocol:

https://android.googlesource.com/platform/bootable/libbootloader/+/refs/heads/gbl-mainline/gbl/docs/

Added this link to the v2 documentation patch as well.

Best regards,
Dmitrii
