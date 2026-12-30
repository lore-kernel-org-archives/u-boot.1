Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D65606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 01:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CSMtDzCf;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=pGVOYYll
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A628180835;
	Wed, 30 Dec 2026 01:10:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2JwBZxSl3EO4; Wed, 30 Dec 2026 01:10:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0704C80863
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798593008;
	b=qRS2UBq+aX8iGI6zOx2QAtSjVmQOzda7smhIyjs/0kj04VXcBEzR/FTltrkRCi26M4L3
	 C4LwAShJk9lQnMZmQvUDcpugFfZB7hdyht9dyJQUMin/eB/uA52WeDNkhXwONUGofoSZo
	 e/4kf/O7bNRYNuaVVTlOCNsd7dk/ec9c1qfRL02vT22LLBhHkduiBfCXVW95pPwMV4T+o
	 MOL/Zofk758hj+uGrhVLIKTCtwkvKG24Ikhb/htLtf8kJfUEDZ9VIA0kZ8DmrCDKfF6YV
	 m1XR3l4TP/w+TxCe7AJmFvg6k8fS1ijHTIkWkwrNsSaK7LcFIGqXWa74UBUyNjZ75cw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798593008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=y3GpvYMXQIDmhWH15GitRP9XIl1eetEJ6pwBASx9h70=;
	b=E2YkqsV2wJS1BWPIjw180OYjdO3txF7Yuqc04t0IB5thOEqdzNgc5JyGCAq3nW0OBT0+
	 dGObd6vCwQ1KDsZwOUCzlgYRuAEBp2AxA/9mnuqIkbW9VIclcJs1BWoPiH0OIpmhwNIyJ
	 /nVPFbjlDa5+I4+DTfmmzcXoFDafrbEg8Cjr/Uvti/62t/rxM8eCOrlgxAvGaF8dtPiCB
	 4x4ceJPg/Kt7SliZTY0Acexw7RhY2nFF8g5DEMM5riKGj6nNQWLZttSCv0Fx+4lWWbQt2
	 +d57PMht81hpT+vUbmiVSdyoUmHgwTfT/Lt/HX00eWe90rHHiTxdXNaN9BXJSstjjAw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798593008;
	bh=y3GpvYMXQIDmhWH15GitRP9XIl1eetEJ6pwBASx9h70=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CSMtDzCfCmvJbD2iWLroz5a9sIHwWsNvEeBUVT8Lg20NdwDpoCTZJw9JD3POkDefH
	 3wOS9v87KY9311EIFBzhww2YADmKg/OF0pH3GntjijJlwcpYqW+XRwKw+gNQCmYy+W
	 WbklUoMFssOyTC8gX+7mWCSgZ1SV8UoZ8j2tdgjFqz1g2WSqo8HFZw1E7rrHjCAg8s
	 FvqepjHeAHuX6fRHFKBG200ws1ADkh79VcQJbZvWMTGkStcbluS3sjKLsl7BzQbsWi
	 uHuCQCTI51JDVYMuy0AgHfWHhbIgIkRyl+9ee5MeQ2qCCqNxYRKAMVv1gpKPqKOcht
	 r5RZy1yH6mToQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0704C80863;
	Wed, 30 Dec 2026 01:10:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 66984D7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4C67440483
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DJxP0oPwMq5Z for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 01:10:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9239E4043B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=pGVOYYll
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9239E4043B
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:03 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-70059e4dab6so3436009eaf.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798593003; x=1799197803;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y3GpvYMXQIDmhWH15GitRP9XIl1eetEJ6pwBASx9h70=;
 b=pGVOYYllfzoUtoRprylOcNnX8jvP32WbNWJjlfuFs8auVckaLzRFfI1c7Od2B5sY5s
 3eFpWj9UDJ5tba5k0YOm3VvWwkhLWeokEVg17jgDxLpCEt3af6O9xY09aTldjEduVCGN
 /giGG+fEFc3giTDYdttL68e6uW9Fb51fe0IXM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798593003; x=1799197803;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y3GpvYMXQIDmhWH15GitRP9XIl1eetEJ6pwBASx9h70=;
 b=Nw0qIDWFBKCFxHbP24I6JS2cNLiOk0dTgz7oBiE/8CR72S9ZLsIIrbK5Q8xNrJXr90
 x0YSRznL7Q+jPhQg8sN6DknrQyUSJtdKoUwyd6/nFP4q3lxMqwpwuY1HSlmAwOJbJe02
 oG/zypUcbjK/b1Vq2NMUih4x3fRqyqW87F8hndXHAewq1FkKstAFp/ChJEeDecLOCrWz
 H+6CT4yEItR77ce/++jjuHCdvka3QD6mLx4FzRCwYYCjIDOZJ3cCb/WpaBwDix1uZudP
 W0tGg+Ym1Gtol4F+pU367hD2gRG9aLxryJN3O+qSq6V6pllJazOkcnb22lZOSC/09HXs
 B9oA==
X-Gm-Message-State: AB4q+uG6lkEiqIHwcNZ4fxSBihvI0UaZK+VvVmZ+tvo/6ba1dGF4u7qZ
 X9oYn6pqPGk8fT0a7lJvn+BuggSrKx6Uz64xO83Kwsg9Y+TS/YCqZRa2pBGT5RWJ9yATx2SunrD
 WbKmNON13YQ==
X-Gm-Gg: AZFdTZcS+qW1jPOFi1FKGTVLiHgKO8mhsmR+0rjK6TFWLAV1CSSGooH92BvjvKNJsEv
 CTNSkgXA7xQmXtPgrBF7WpWYr/ja+k66F5IEG5dKBvLbz43Guf00LRDIhOOaIoYYMDs5mRmiCcP
 MPCFJzHa9ZYYTI4Do0jhbJhIVrFTFuVOUWpgb46kIwz4VEMaNnChvIx1MGeL4LA2yqQ36WiUBn+
 lVZjsJglMhZ3NLhPyZyLqcJ78kEsbf+n51EwFpn7/uzZtflvNpwBTatnKf/1F52pYWiWAjp8Coq
 CC8jb+aevJeE7xLntJVd88KlWHRuFqWjicpRIjACcFTaelmIZhvYz7rBMBIdhDjjw0aokCWX2tN
 am8+mchtK1SZysObc8GObsxmcDKgFjzYH0v9Cgxm4c0exI1lEwq216INto9NkIICDI4MO+PcCHA
 yplp8u1v957sjdvtRPlC1qLi83HQlgJKXB3qjf5ClV5KxChjz+kDlxyeExcIB5zLvud4gmy08VW
 Ft0gsdp6TrCdLIz9FNkfuKmM/9o+GJvRsZMXf+IGsiFs0cavUiqcG+zXtPGYblGgKxSW6pH5Ypl
 Vz4a8T/KQT/sAS4ojisS6YWxc8kVHg37v/tofA4EyAfyKEqJq6vE0sxE0VXu2Of0rymIUtzgGy8
 5ODYzh0CE6SrU39wSih+M1imJn0zOnRDFrnwVC+3LeNV2cyW2xJ1kYXvNdprZqebtAlhI7H6bf4
 OW10FXx92LSDgP8evRHGVHRLzL1j2hvGYci2IBViLZA2BZaIagL7g=
X-Received: by 2002:a05:6820:169f:b0:73a:6a0f:ef6 with SMTP id
 006d021491bc7-73ac5aee94amr20548900eaf.37.1798593002757; 
 Tue, 29 Dec 2026 17:10:02 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6735cd73sm25524839eaf.5.2026.12.29.17.10.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 17:10:02 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Harry Bit <idleassetsd@gmail.com>
Cc: Simon Glass <sjg@chromium.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
In-Reply-To: <20261217082155.4032-1-idleassetsd@gmail.com>
References: <20261217082155.4032-1-idleassetsd@gmail.com>
Subject: Re: [PATCH] README: Remove stray leading space from SPDX header
Message-Id: <179859300186.4103156.1770094306153511165.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 19:10:01 -0600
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

On Thu, 17 Dec 2026 16:21:55 +0800, Harry Bit wrote:

> Commit 752c37698745 ("test/py: Shorten u_boot_console") accidentally
> introduced a leading space before the SPDX-License-Identifier tag on
> the first line of README. Remove it.
> 
> 

Applied to u-boot/next, thanks!

[1/1] README: Remove stray leading space from SPDX header
      commit: 774ca77c795ab2c075b0f6dcd5a15a2fe72d3644
-- 
Tom


