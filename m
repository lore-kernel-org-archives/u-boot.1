Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E16F606A687
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 00:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ignnhp/W;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=X/851q2S
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADCF280DE7;
	Wed, 23 Dec 2026 00:33:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e5YZxjfodHep; Wed, 23 Dec 2026 00:33:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D0F3980DCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797985988;
	b=Yg7ryRls9KwNFC5Cio0oD3pmJ5WngwGOqyXYY7weH8BEVMJV1Quhs6EH9mdnLzgo6Ze9
	 EomYKhJNej/pgZLV8gfmXMjyv63iN/JNiXq8Uka1/5jJzS6jyDT0EpYSlcREcVZEMT7iq
	 /ahL/sMzQ+a+peqCte1prntjA+mWsKhoUGnd2DsXxzcx//yLS1MuTQQi90JyquHtltDWz
	 I3U9cLsWcJFCdhFDAtvuzMYtz1yCUMzXSdJMiLm6ZqGsNvMX8lMMnzc25hj4OE8TyB2G3
	 vyDlZhI7MPQ/hU1i3ZzPAJhz/8FsQYB2spAFTse0AqmOd4fDw7/VszhHgkFV9cnvguQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985988;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:Date:From:To:CC:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=nSvm467o7TjAxC3/88Fa1V8PbdFDOluA2m/m7Rr78xg=;
	b=Okjd9Uf/rs+Rewfpv2wNDQ13hwl+y3w1TWtehmYXZCWGbhcEPICqDOecugAtSkj4O41k
	 7QOrmwcO7xNwPvdngad+bin4QuUupOylIVy+dDzpPy3OvIqU1jNfj5twPEMgIyyY9sfyV
	 hXZGjevmL/dMJuQlUbwWAINXzBhHWfcuViZj9XgOhWmnmz6HSmOVeYV2t+AHj1CCjYmk5
	 /p0pSpYPcxECwvb1sSR6A630NlmKsd6RqJzhFSZ6Q+Tmz+RgC7NI+lI6ulh5PHnbRqR4q
	 y4GIhSuGwvF8+UPOQHmGAGZZMWsQorFYxLhWbhDoMgWiO9HDtCLHf85ZAVRShC7dadA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797985987;
	bh=nSvm467o7TjAxC3/88Fa1V8PbdFDOluA2m/m7Rr78xg=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ignnhp/WHp1xaSIHQjK11fc8ERoAGBNKMovlKj8/bjk1fLQ/SOc2jUl5lu77K4Flw
	 63Mqrv0MJxFOrfAUK3gS5izRcWHnnqGohw26S/EetxWiF/3hQeaU04E8kvD34dvL29
	 3dek0Y88Q8muxptZZL+oUzljkzROPzKHOT5HTIeHA6mtzpa3dvGDXvGChBy9K4p2+u
	 Ibxu6mwL/warxpZ463y1z3yCg8jUUtxoIYeEqlOWOZyekOKg6MOpZTYf4jDqUVQjFd
	 SzjuPzHw0jasHJY41UCs6vhJGPKn1eQ2e4DQlE8SARF6BaA4IllXQtGgoOrZt855HF
	 Adbl4ZihP04Cg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0F3980DCA;
	Wed, 23 Dec 2026 00:33:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 26809105
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 00:33:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 24007409CC
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 00:33:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sLsrui3iVr2W for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 00:33:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D8EE940980
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.153.233
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.153.233;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=8105b25e0=charles.perry@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=X/851q2S
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D8EE940980
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 00:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1797985986; x=1829521986;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=2eETXtUjbaK1VEM8c8suLmUOGx8AzAIuMr7xetlyeaE=;
 b=X/851q2SmJSe4tzosJrLoJ9rG2XQM17FZZbvF3MAfVh9/ALFJCUnABAp
 jiUXCPTkYnh17htc2MkuSIf6lvXd4dyDcV9U77kEOnf+bc2cxjX76yEup
 bftPQcNZRjCT6+QGX5mB5eZnsATTYMn3ZuHSH8EkUY0uB2B2sqEidDZCW
 fOyFHBf9vFgh2O72mIEcEqrHARArvR4BaGn0vL1H5KX9UG3raPp8GsDGb
 +0hTylDZYfRE5iUFcvZO/PWSiNFf5ZzcQoTNjjMZt2z+W/m63SToccA0t
 nImuLMSTh0CqTOHwbv2w4pc+LbFAVT8sc9YxfpdYZg+gbUhq71ATdWRCk w==;
X-CSE-ConnectionGUID: IVFWJiO5To2EbefkI+LZ2A==
X-CSE-MsgGUID: 6hzZAl9bQ+CcEW3y8ca+Lg==
X-IronPort-AV: E=Sophos;i="6.29,121,1794898800"; d="scan'208";a="299686860"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 22 Dec 2026 17:33:05 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 22 Dec 2026 17:33:04 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Tue, 22 Dec 2026 17:33:03 -0700
Date: Tue, 22 Dec 2026 19:33:01 -0500
From: Charles Perry <charles.perry@microchip.com>
To: Joshua Yeong <joshua.yeong@starfivetech.com>
CC: <u-boot@lists.u-boot-project.org>, <trini@konsulko.com>,
 <charles.perry@microchip.com>, <leo.liang@sifive.com>
Subject: Re: [PATCH 2/2] firmware: rpmi: Make the response timeout configurable
Message-ID: <aysWvW96s2N1VGU7@MON-LT-C78453.mchp-main.com>
References: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
 <20261222074929.485294-3-joshua.yeong@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261222074929.485294-3-joshua.yeong@starfivetech.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 03:49:28PM +0800, Joshua Yeong wrote:
> The shared memory transport gives up on a response after 20 ms, which is
> too short when the communication with the PuC is slow.
> 
> Add a Kconfig option for the timeout. The default stays at 20 ms.

How does OpenSBI solves this issue? Or how do you solve this problem in
OpenSBI?

From what I understand OpenSBI hardcodes 20ms [1] and there's no way to
configure it other than patching the code.

[1]: https://elixir.bootlin.com/opensbi/v1.9/source/include/sbi_utils/mailbox/rpmi_msgprot.h#L87

-- 
Thanks,
Charles
