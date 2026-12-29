Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500C1606A683
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B7BZx8XD;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=tuBummRN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 32665405F4;
	Thu, 31 Dec 2026 03:54:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NnjnxMDA27Tm; Thu, 31 Dec 2026 03:54:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 43E7F40611
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689287;
	b=lnJo94C5sCqLqaYAMhsWylbBm/9RKDR6wvfmjXe5L+ZylPDGuVlTm6dvD3eBF5xoDAcY
	 CfHynI/Mgl6CsuvU+BjgUMLEPmU0dJTrxKYV5Bu0HvoORB3K2/k9FdWr2b06fv/dnoWpk
	 tFwz98ADN7mxmuAWQZzeMnDLPJXZPdeWBD2JsrlvrD0psJjEJXwMP2pBYCIpxPGJzfWa7
	 ReMPaQoc6ZeuyEx4Z36KwWqTminF+ssOg+7KWmeXu2E+4OFgbrTg9bdB8eWqvHvaxExyG
	 ZTo0uII86QNZzVem46J+lO2whZgNy8vBOpQUD95StviftOPWI/W/04HjQ65j3tP9/rQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689287;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9sTq2t6T2PfBug9fEHbAk9+hlLqyEdfbLiS28olBkAU=;
	b=PRiYZxFrmu8tFexYo4PYY/1T5Bv1d5NHi6MwHQWE4nC6YNIsjKcjhpWziYNgkj3lsldt
	 C+L/t5UOAeNBw+MEfSMJhea9eVCQrLaYKLsdw+tRdDQUuvTuZaW8NRz/iwILXelYeGkqV
	 74nGjbJmAVcpsabxJLGi53va6RDNMDtPwhWveOlEKrjzPVwK5+cVNubKjJKNx07maBm53
	 ainqXGjlCFELqTI9cev5vP5DB/DvI422ZH2XsvJntnHeuhicZdlnXxZ5ZlgQDQQK1i6Bq
	 /k1SuFm+jjdqlgl0QdbgZgwRgI/SzzRy8+4gEj6H5rxvOcSTiXJFcMQZU73A+da+VRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689287;
	bh=9sTq2t6T2PfBug9fEHbAk9+hlLqyEdfbLiS28olBkAU=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B7BZx8XDqpTc2gGB9+689r7BwO12Qpq4gH3lY/G/qaN9Kp5gLzUPoWYemapMempCA
	 IFmlrypKBWwSQfNmeOSpW0opoaonuMeysUK2KRiFpBVEVr1iJoV2ps7Ysb2YmQBK23
	 F5PsZahpU82WxXWhq7R2a/6h2+Szy1eVxV5DkXeaQoRvt5Vor9T4lZTJQtyZc1OHYr
	 ws8x3e3DQvqBYwMzIRRfy2YT7CNDWsa77eW3y+zsZdznZWy1tZ4zCUhJ1O0vR4f74K
	 TJzdB4T1HmA7t1cPdPyQr0IRn81pcHC5yHZOpF6TLyN+Lyxs2Wk91s1IRMhYpeIAYN
	 aSD55E13bT+9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43E7F40611;
	Thu, 31 Dec 2026 03:54:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3ABE833E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2CA7560707
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xCc23OhDCWvg for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1819760680
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.172;
 helo=mout-p-202.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=tuBummRN
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1819760680
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:39 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4k0CkN0jlfzMlq1;
 Thu, 31 Dec 2026 04:54:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689276;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9sTq2t6T2PfBug9fEHbAk9+hlLqyEdfbLiS28olBkAU=;
 b=tuBummRN9X3cTSAyHYIrCpmyCGfW0LznBqzs41SfJXV8+pOnudLrlkFNdK+xy5YJWl3nZT
 UmSt70fgZaOl8HbDVPf9M8V93n9x5WubbgZ9Dpl0mW3I8L4YQP+5S2njgbTteLEiB2jZrr
 wEO/k0k1IyTKEZnQRiPWgV1zLP+H+ZYPl2NJfix574i8R2M8jI5dMjZb9cpT+oBMJmC0km
 n9DBA/hEZxTvEdqrzXOveI+PyCcfV8a2uAlxcedlPQXrHFNlhqrTVch3P9OWQnjdx1HxIn
 QfAfWNEEfA4vX1SkZUp9pxg7H4cCKJ3c9h0nkgZZkewETQYWzKI0d92YyHTC/w==
Message-ID: <5182b92e-f30c-4b90-b52a-d269e53b23db@mailbox.org>
Date: Tue, 29 Dec 2026 23:34:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH v5 03/14] env: flash: Use local sector addresses without a
 redundant environment
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
 <20261229-clegoffic-env-flash-erase-v5-3-e055d9382a80@baylibre.com>
Content-Language: en-US
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-3-e055d9382a80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 6625bfddba478fb4d2a
X-MBO-RS-META: wp8gy378gefhry5q1jxc61ds644nzoh7
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 10:26 PM, Clément Le Goffic wrote:
> Without a redundant environment, flash_addr and end_addr never change.
> 
> Use CONFIG_ENV_ADDR and local variables there, and define both globals only
> with a redundant environment.
> No functional change.
> 
> Co-developed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>

Please see discussion on [PATCH v4 4/8] env: flash: Factor out the 
sector erase and write , this part "The 03/04 were kept separate to keep 
reviewing easier." . Please keep the changes minimal and separate, to 
easy reviewing, this code is critical and must be kept correct.
