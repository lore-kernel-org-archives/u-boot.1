Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43679606A322
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SnDAIUgf;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=HDcDZyft
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 18AF581FC4;
	Tue, 15 Dec 2026 21:09:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DBjNsu6BE0C5; Tue, 15 Dec 2026 21:09:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5658281FA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797368955;
	b=V2CuhHkVNaPFM9s4yt/JrbbFTOCEZuQoJN+gEltASw6v2dYPC4c3Frfec1WnPrDj/g75
	 +2t0TYeAgfRJrmt1x3TJrY722R2ICQBYn5nwv/aj2BJgcrEl+UdtMoi/QmlpaY2ejmVQX
	 FLzLIKvky1GO29GWZVpu9tDjHvkcuJ8msbRHPdCL6J6IkHc1chl3aHHEUlJnuYmryRZUC
	 EYitT8CkaLRZpGSBthsMZAvyUtduWrjws00kq/btGjyt8O6YKrFWfZfQl4e2jCsf46VgP
	 OCtd1zZDgghSDD79n0h/bpG+jktY6ytL/1bvOZb8LYWOD7JQMO1vRWe/g8KnotNEyTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797368955;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=9CISl1sRKLE/B+hLOqDX0Idv30v13Rh5qsMeRMIrqAU=;
	b=AdVlA2zFCxmGf7P8qDZFI692CjHYv8ekSocRYRQ8oZRQSO2b8Kj9qdErxL+XQpOtJL+4
	 +prI4pFSFiAx40BzWpm+fv49ldAYR73rgv7ltgwocoJIO2ReSIClplm+Dpk0OCogJvirA
	 fzY9+TON3vDOfEWo/VFwHq7csmO4aB/ay41/qlnK00xKvAou9uMpu8Al0u4RdHiSYq04e
	 RDPCwOfv4jkVOzE3uz5dIOD/GBOC07anMNoZdpXVqQOOrvvqz01GSA+Cfn1iqX+Qn1lZt
	 1SghdrGvlDPFGfm96Z+FgFZZVAG+3zLIeMTTnie3QPVgNBnax3gpO3nSkMBvpax0Agg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797368955;
	bh=9CISl1sRKLE/B+hLOqDX0Idv30v13Rh5qsMeRMIrqAU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SnDAIUgf6IChlrE1suufWq/X8hMJJ185rAT3c5PIPo1CbyPsSvEM+Ydh5MFEkvX/z
	 8HR4n2QVKCwdxBVzp57FyvBmxeJ8DAfAh07+m1CcCf2JhpbXLm+RPAkGYR+oFfi0b+
	 GkwBo7DMQPwRbuLnW3i1wDJcnPTvjL4Qf7PA9RY0e0RLEjPL+ad+jxzDMZiBUb+uej
	 1VBRJLoVIcj/DUJL2klk5DScX5tXv8r2h3euAEOt9kQ/uJgE9W9RYnOxw2Gbfa9If8
	 NhAjjwCPMjnnCmI7jpTo3OQ3ZGHgJCPxJfPmOxqBtYXqhxpwaMwrSJg4KzQw6X7Too
	 ofsZ2civk05Pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5658281FA9;
	Tue, 15 Dec 2026 21:09:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7FE54105
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 662E760DBB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C8QShYt3J6FI for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 21:09:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A5EB860DA3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=HDcDZyft
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A5EB860DA3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:08 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-8649a16b503so658059a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797368947; x=1797973747;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9CISl1sRKLE/B+hLOqDX0Idv30v13Rh5qsMeRMIrqAU=;
 b=HDcDZyftzVhzaSJoPZzr6W6sTGuQr/1aOHuJhEbUTJInwRH9a8LexerInXmpjkMbga
 liAi8OR4tAChVLOUZEv33j0rRmRA3xR4lI7yZ3WPL4FlL8kzurvR3FIZplSPjbNYArhR
 Hjo0DJ5KVCW2GD/g4BXwf7XpH1NW7EQoVXpXg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368947; x=1797973747;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9CISl1sRKLE/B+hLOqDX0Idv30v13Rh5qsMeRMIrqAU=;
 b=MoPZQyu3r1VbTwNXQNCB5s/XLb0CzL+sFxwwaxmbFs68Hu5MRpuMqBI90RupiGqZrA
 6SQ1kDzNggn9gDnIiFoaY0VOPIhz7FwD0+GbQikn8yocGYy4FCZPA/+tXHoMfHM29Taf
 +L+O+GjHvfkFjVXCmCSrJr28aXRWHXdjYhkiMoaNXKTnE6R0I0dqGZr/m/sISbDp4zgh
 wfkUT+EMFLzpseLJm3GvNGgh4G6mCm4Hcxp/k1bVwHF2Dr4O64fTwlG1iItzYuIionXT
 D5CFwEjWdXfJpfF4MGZCx3qKC2zDm88pde4Vem3J69K4757hREdRQ0D4Ipf/aX56Aj1/
 TBAA==
X-Gm-Message-State: AB4q+uFlJy1vkdK31zcnPa72nyqS2dsf3IvOM6H5dT75gHUXOFhXjpZw
 pAIRSHIOSXHzd7O0zXugd3gdIcdR+VCJ+ZL1Q2YJwiHW4mgccxYlFeLIfzeO9HST1jY=
X-Gm-Gg: AZFdTZd1Nr2cOssPeVAik9p7qFepnRFBtI1QD3TU+xuF8wtbEWbVWeB+Y98SoLfBgrp
 DyDHVo7eQ9af2pdgd6md+V7Iim1KBPIMfKCs5D6HB7DNLTN08+BNJVQA9Bgqa+l7lItZBL/uVXt
 EoU0F60WzGJv+Ok5zS4riGxdWG8Pkf2NflWf80yN+kt7IAphin191Y7UgEj03EIbfU5KdF2PmNB
 13XGTPwHg1aLbABfRhXMuk96rUR9WKmevd2dIYSc7FR2IRd4ttyEkH1Uq1MW9ZmpcPtPsv25ayK
 BlDtIU72tvxiG9WpewynU0s8l5S1tL5yLVMTCJdknmahS7rmTScsnGhBk+epnFT+RNFcEoKywqD
 8M7KkIqjpxLb9tpdAwX45F6+BOoUpF7Oj0lA0T+H6nLV63U/yGyUsL1KmBmf0jDeInjkjL1rING
 zDSn3aSlrKyHw4EP2XgpZDJVMfzxYtiit7VgA/iCyjk8eLsYHeXqNpl9Ege7NZe4vCVbcdCOKpx
 PnYfODjg00MOkA+QV1xn9neo1q2NW57X2TxBiUchD8Y5WvUFNZqTShEJIT52Zh0A7ONxcPu7TEa
 KBQsap7YwdYtM+9nolbnjUIHsoSAFrAR0PWEQ6gNyQj39JpjEVforWJWStAiBu9Z/NrjadaxfDU
 oyQrlZuMntjKkuZ4L4gV7EpeRkDzAPB4G5ubPgLgL/4Zgtr5LGu0lO/6DnEGtmn35vb23jSz1zv
 D6JLxXuGkHlWoBM52xhjvXFsLNs3xl4Q==
X-Received: by 2002:a05:6830:3493:b0:862:b979:866e with SMTP id
 46e09a7af769-8661968968bmr705704a34.12.1797368947386; 
 Tue, 15 Dec 2026 13:09:07 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86596142c8csm3049218a34.7.2026.12.15.13.09.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 13:09:07 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Janne Grunau <j@jannau.net>
Cc: Mark Kettenis <kettenis@openbsd.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Simon Glass <sjg@chromium.org>, asahi@lists.linux.dev, 
 Anshul Dalal <anshuld@ti.com>
In-Reply-To: <20261120-apple-t603x-support-v2-0-606b4f5fadc5@jannau.net>
References: <20261120-apple-t603x-support-v2-0-606b4f5fadc5@jannau.net>
Subject: Re: [PATCH v2 0/4] Apple M3 Pro, Max and Ultra support
Message-Id: <179736894663.528351.1093608692635650340.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 15:09:06 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 19:53:06 +0100, Janne Grunau wrote:

> Hej,
> 
> this series adds memory maps of M3 Pro (T6030), M3 Max (T6032 and T6034)
> and M3 Ultra (T6032) and lists the SoCs as supported. As proposed in v1
> and supported by Mark move the memory maps to their own file
> 
> Add the missing documentation of M3 (T8122) support.
> 
> [...]

Applied to u-boot/next, thanks!

[1/4] doc: apple: Add Apple M3 as supported SoC
      (no commit info)
[2/4] arm: apple: Move memory maps to separate files
      (no commit info)
[3/4] arm: apple: Add Apple M3 Pro and Max (t603[014]) support
      (no commit info)
[4/4] arm: apple: Add Apple M3 Ultra (t6032) support
      (no commit info)
-- 
Tom


