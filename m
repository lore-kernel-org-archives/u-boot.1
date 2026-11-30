Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C681606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 14:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pFtKcXAb;
	dkim=pass (2048-bit key) header.d=brivo.com header.i=@brivo.com header.a=rsa-sha256 header.s=google header.b=1GCqnILz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 21A4C80E09;
	Mon, 30 Nov 2026 14:31:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9FoxGYCvjIpq; Mon, 30 Nov 2026 14:31:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1900780DAF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796049085;
	b=gEAq6LAFtN6Yzk9cGfhY9Tvn6w0DcVnqFDB0L+1VzzWi4eGdf37KAjTR2v4Tk+BtYfzA
	 13CSFOfy1Ab9P6GC9iFRUa+8KuKrAT1YybSJ86bY8RSUnyf7nkP1LHdw8hcBBi24fi8tt
	 I9tGVggJ6pBfbEgLFbvxlO07AmkBlFkOiqXC1kkX5GsV2B377CoCyG1LHwf7/0iHB3bXU
	 NXkZ3bm7a1d2KYmzoOjt2+0BdswoBTakIDnhJcMGEmzsdkq707Q+aIBc4Af0pb+5XK8ys
	 HBAxuvbemhGXC+S2Ol7JIklDKS/dEf11q1aOGxv48MQOxjCfZa2yDqIfrOQYC+J48lA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796049085;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CbBQEs4cgGMC4i6fHrR/uM0M5k3Xe+payd8vTQI3RMQ=;
	b=Fxo9XhSkMMhMDaTF/6afPEqxL4duRR2wk27K/oUIexVA9uiMhL5EPuZ2jqdoFgCw/blD
	 WxzMbrVJC8mZEiZLTnuNH0wVpKi5akTLnP8WYqMEb6NYlDq/ZcQ6YkMxgBDem2BEaaBbj
	 Giyr44IB+l+l8Wd4HwxiWjWSCzozHiJcfXzU2XhQzQ7h6MxvwOt4d1ZuHKJoEcvz3iEBH
	 hFAxauuDb3cKbf1fWWw3mzmepJ52J+c2JxRXnsYak5KKCKbLHQklpb6qlyMv5Q7K/2vDI
	 jKp0KU5zAdMg50sI3P92+krhqaocn2MSUtnRhfpVgBEddeQtIEGlbdFGq7AQoMsp6rw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=brivo.com;
	dkim=pass header.d=brivo.com header.i=@brivo.com header.a=rsa-sha256 header.s=google header.b=1GCqnILz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796049085;
	bh=CbBQEs4cgGMC4i6fHrR/uM0M5k3Xe+payd8vTQI3RMQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pFtKcXAb0/XzmtFRdMEEpw5Jf4P7pw0ePlKKsbyMVDavcIXcU21vZVR8paJABBjuP
	 BsUiGjpDTwPCXmPgVMF4BcItauZoSNUGELX1crGfEmzXNEjbTaRUpJw/D/4agYng96
	 SziLRJ7uM5n5jDgWxolrLBiDC6tmvtvtU5mX6JYgWhLrF4S2mgaPYGV8n5Qt+nijob
	 dmJrT9pBerm6pBgOSkOIR56uGHyqUyH563kp0FQnYa7i72uNmvNwd2UZJua1cFWd28
	 lP7Pp6JzakgjZeBQn0ly/K0TGTlcHOpUHKe4xYB9TFpU3mNsA+y2GmYG0vRwHQpaCK
	 CL7v1dMXDSELw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1900780DAF;
	Mon, 30 Nov 2026 14:31:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 18800325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:31:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F1B9180DAF
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:31:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b0WVREuMnxjo for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 14:31:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 98D5A80BCD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f2b; helo=mail-qv1-xf2b.google.com;
 envelope-from=sanderson@brivo.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=brivo.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=brivo.com header.i=@brivo.com
 header.a=rsa-sha256 header.s=google header.b=1GCqnILz
Received: from mail-qv1-xf2b.google.com (mail-qv1-xf2b.google.com
 [IPv6:2607:f8b0:4864:20::f2b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 98D5A80BCD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:31:18 +0000 (UTC)
Received: by mail-qv1-xf2b.google.com with SMTP id
 6a1803df08f44-9214b9e4d74so57694256d6.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=brivo.com; s=google; t=1796049078; x=1796653878;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CbBQEs4cgGMC4i6fHrR/uM0M5k3Xe+payd8vTQI3RMQ=;
 b=1GCqnILzD2h4Hx6I4qtK3UQfmsMDW0xfyJ6a6cTgHHXw6Z07PQuynaY4N309g05kF2
 k5HgjK5rUwITQ+mRR3+UZfLhca408XtipTyf6jmmTI3UZMJYALdtj1JjsfRjltUolnkF
 xV14f3ZWJahM/W2iaTSkR5GN0QC16VxOebJ2tHjtCublcZNYW8wP/CxPnrkAzr6N+CyN
 R/z1ildxLDnFkh0OIx2etspQ6DIG08sYvh2Hu3+g+0YRZcLNw6YFJFIxRk+4W5mFpOaw
 mYkvy+D22auaguGt58Z72T3NJ4ykmYtRYo5BpyRRZDOVjZAkaNkojFAc5VoP3gpxim19
 tnxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049078; x=1796653878;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CbBQEs4cgGMC4i6fHrR/uM0M5k3Xe+payd8vTQI3RMQ=;
 b=1oql3lL8TVgWSu3mxtzrccbrfavX7xd1rBXHyUPCCWGSSYm1e9zz5gd1+W6aenMX2A
 k261OFelI8ngE/dTQ4PGYQzfAun9wRv5Fjdjq61fMv2rx2fUT5tGDiEdOUKMxlq679pJ
 0EAhgQMpHrFvQr+e+BPddn0OJVlZmRmkCsteb7lNvqeHQeOKRWZ7wGZCHkvHDXsgv1Ru
 1qG+WJxBJHWDrmUI6o9khpse2YfVkEkPrFflEC3QxUtd+Y/arKyYld42GwJypxmJpc/q
 pPDoIyj32ghoOMEZLZADDVMGTqXv2mDQW+sPniCvS1lNqQk5iTbNboo/edsd8kGCa6CQ
 XzBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG0uVH3+dEJgFYwvD2SP+3GEFP+yMXVeAN3TULzKwe3U2kQ958i1MWbPnxh8uSd5QG5BBXTkhg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+5OKDEhL8Gj8EL2eXjyWv27AFKuhJ8TzMDtnqpNS0gJP61g3Pt
 evVLD5AcowoLWnqyCoWnvpL9XAc1we/HNRLoHIy6effzYDIe2APisoEqZPrulDh05SFsJn5ux9U
 /VVhUk8xmWZT+Gt78zIzHiSo7iNmOX6RxBamsO0nULXgHCNtnQv3GPtONhvJn7eA=
X-Gm-Gg: AZFdTZfPZDbH1kkdCx1EQBWkq0yXu5cyaN2/F5XnZM080kSfttLKf9Vk++GXEBZ966d
 EtA+0sGDl/krIghpYcw5YPoR9/LJbpoxyETueY4a1IDDLmK8HcPByNhVT8Yx8W5Fi9LNHXwDAFY
 6yZow8qEXyyt/tXcPDnch+ZZbg8myecmgFS5ZswuRblOsxXRv79mD9SUf/OnFhd/KvscmBygIT9
 E5BXrGle+iFTCIm98WVZ42e5liS8NYWMNFqB40CPcxrqlOLEb+WO/ejIPgB6cUG1oN2wiio9Ny3
 NA42Mk4icUdwZPbHG8J7m0RVpXj3LRI2UocDhd5I1C2FZALa0UnEZdVBkmQWkmtY2VuHjM1rLEp
 a7DuasO3kCqyXS87w/zbDRIMqw3X0T37ylLiLEIlFEy/ecR9btOVE2c4hBIfGOb4n37CSsJ+DkT
 vqB2J5L7kOgO6ButvBzIl5F3tzXhn24Jg1dMPip4KGcFUPB17W0iW+EpGBpYawru9EU0Ahg/9kx
 HEy01toNsRb1Kx6Fy4Dk22hgPKqGaRqx/atvYvItw7pWc1pM3H0hXP9vOquTdKWEhjahtPSaGnO
 Np4WnlpduWDgUEPweRIB+ENWpv/PU1K0QqU=
X-Received: by 2002:a05:6214:226b:b0:91f:191c:91f0 with SMTP id
 6a1803df08f44-92134b88eb0mr588317926d6.23.1796049077447; 
 Mon, 30 Nov 2026 06:31:17 -0800 (PST)
Received: from [10.200.233.210] ([71.163.254.246])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9217fd18b2asm141547376d6.21.2026.11.30.06.31.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 06:31:17 -0800 (PST)
Message-ID: <63a09277-65da-4987-a2f3-9fab2e899215@brivo.com>
Date: Mon, 30 Nov 2026 09:31:16 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mmc: meson: Parse devicetree properties
To: Igor Velkov <iav@iav.lv>, Neil Armstrong <neil.armstrong@linaro.org>
Cc: Tom Rini <trini@konsulko.com>, u-boot-amlogic@groups.io,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Nick Xie <nick@khadas.com>, u-boot@lists.u-boot-project.org
References: <20260824132518.522252-1-sanderson@brivo.com>
 <20261124-re-sean-meson-fmax-1@iav.lv>
Content-Language: en-US
From: Sean Anderson <sanderson@brivo.com>
In-Reply-To: <20261124-re-sean-meson-fmax-1@iav.lv>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/23/26 7:50 PM, Igor Velkov wrote:
> Hi Sean,
> 
> With this patch max-frequency from the DT overrides the 40 MHz cap from
> 8fa0db145f6 ("mmc: meson_gx_mmc: reduce maximum frequency"). 47 arm64
> Amlogic DTs set max-frequency above 40 MHz, so their eMMC now runs HS52
> at 52 MHz and SD at 50 MHz.

As it happens, the reason I wanted this functionality was to reduce the
speed further to 25 MHz. Maybe we need to add the tuning from Linux...

> Neil, could the v2027.01 release notes mention this, so a board that
> needs the old cap knows to set max-frequency in its -u-boot.dtsi?
