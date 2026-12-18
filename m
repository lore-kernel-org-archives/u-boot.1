Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE12E606A331
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=riA8SyNP;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=nCl3wXIT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C5E6C82109;
	Fri, 18 Dec 2026 14:18:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Wwl8VGbV-v9; Fri, 18 Dec 2026 14:18:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2880E82126
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603492;
	b=C1mPsh+rcBIpgnQIghu12KLgDE1rPNmvZEkSkwjGSzowTuGMYYACOWnLkfsdUgaV8oRg
	 Zk0+0UGNZhk2P5nkfLpPedjLKzi1vuviqngtPmVu5UtNc4kHb7lgCGT9ey7/RG68HjH1f
	 W5Hk27K5JNP+eoMqtaSZVX1i0Im0pAPWNFtClF5yS6VuyFytdjQHdbtCn3TqEhc6VfVnd
	 kLWzkBKcQ1xl6lcFvVUalWdJWhikVNaeaQjTgG3tBxQRbNGsXevP/oHRiOfph0msA58Fq
	 r9Ys/ZMyMdEIc2n9vaFGHaLMDfmTSRGRquwwb/JPKcbExyFpEyUtrPIOdPTaB9RVxCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603492;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=+d/y6/HQ0ex+zz2WvJs1l8d0mVzEfQ8oCVTDg+uSkbI=;
	b=D/wlILzVAhJcBdru9dCKpxi11d9jgQFwjk7+9h8mX9wAfvAnXTkpIY4FgzjznYIS+46Z
	 phq2kRr4xORpyj+knecNMGqjta4AIrXbY1m3AEKrn+LvlIWcw/IYdwov03xGluQYVnMYM
	 sIxUhl3Y32Vt0qJzPWKk7wNjQG6XhRY7AfjaGr9RG2wd1losNGyhCiZNn0QUn7Kwg952q
	 /NpUKZA8AV2il/OBCnTfHeF0uCtwV0ojvfLhrrwaOxjLKpBFEtl6hdyLeu5VjxFNfKlcU
	 I+t4d1QmFY55iYr5PmWEADNPZ4CaYjtzgNzaORUSAnQnyHf1GKvZQLGOBrXDNPVUw7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603492;
	bh=+d/y6/HQ0ex+zz2WvJs1l8d0mVzEfQ8oCVTDg+uSkbI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=riA8SyNPqwYK1rZ5/86RInl2qvAS/tZlJueszLcKcDGkcX/sgxTlYZMzaW/PnHiMR
	 vx7kYSjrHHsks65XFhlEuQ7Efvhd64YugdF0DuvECsS3ZNMr6tW8MruTmmy9xmHNhJ
	 yI7QHM5IN5h/fVv2Mv/ysAxQfXw/za1HglDN3QKECgU3IohuHzPfPfHe52/btySHVn
	 XjlskFS4rrG+M9CLUdxhmewYyMeGlqP5sKDXhyXMJHm3xDylcTLYgKF4IDME0e8G85
	 /AYZWW12/QFkilq73bAN/+9FiQqNegv+hDtXjj/HsMSk4w+7nj0LpWx5iU2uXbcJne
	 k0d9YlWlbzI1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2880E82126;
	Fri, 18 Dec 2026 14:18:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BC4D62B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:18:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ADF5240B71
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:18:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 03edLWchwacJ for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 14:18:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E16B240B6C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=nCl3wXIT
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E16B240B6C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:18:09 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-70b875f6f1fso1768852eaf.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 06:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797603488; x=1798208288;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+d/y6/HQ0ex+zz2WvJs1l8d0mVzEfQ8oCVTDg+uSkbI=;
 b=nCl3wXITZz6IGTm1+1LV+JZjXgWVHDPWR0t3F8S5yw3jTgN34ubxq75Q6Sc29f60HD
 3YOzI18B/clouDZrj44x8IRI9HgSyw9i9X3EI1D/v18iWAtsggzN8ik0sRzIu5Fand28
 LdAuTTxDWUuIwNVUQTZYKU2gXxQISZb755/Kw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797603488; x=1798208288;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+d/y6/HQ0ex+zz2WvJs1l8d0mVzEfQ8oCVTDg+uSkbI=;
 b=aGKAJDVRQ6BbIjputUcSgP0IrogcOWQ49mIiMreCyUlPFksfBJR52mvJMi/1CHWAqA
 v5oytIOu0sgL7oebfQMvCpTdM1lvzbqQiRTPsYIVq4TSJYcMk8RYFodd5i9WSIF8CO4z
 othm46Tap3UqMxtnqnn7DVuJ1juobEedVaVo3XwKEdS/TKT7f84e9SVXTY8gelMGF34D
 uiQ1tA0xkbO0QAMis0Rp0COWFaqaE/UP66nBoB+5pgIUAn/LyT8W7kbja9Ku9m6N50gj
 0kDJm5M9txm4IZWU8CtewL0JKvr+Z9L0LZmJCo1U1Abpt5XtcvGpBYq5o7vSv3FM2IFw
 R89A==
X-Gm-Message-State: AB4q+uEFG3Oa8rFWhFwhXvEUgmKlphOrsIwNTIO2ZYh7OFPBOTGWJSgb
 rzLL5q0Zu0mriINNdkd8qK3daXerk/YHUV6RQBFK+sXCizq/li6N6PQZSfBQ6RLCEXo=
X-Gm-Gg: AZFdTZcvLX/Mnnh7hjS25xbQz76ZtwXJ0oPYqPlo9YqhhYsPVyq9d4O2t4V3ivXOnld
 WmNIcC5+vaBNRtLCcHzSiplAc5f8pw166G/KcrXqtDXFm2ew/RBMtGa51U3xympx0ASv4QGTQFP
 2soNjAwAqb5ViPpCIPbod+niGuf8WaX3xaCka3ZJldwDZEfM01gZKzvdbi656PraX+T10339rt9
 mwNlwGi9mneI8UO+Ppr5R59g4wWyoLPbQoscBF2VG3hXoWDNfZqZMbqnBg+Zlaqljz5ffdDY8Gm
 W4zRgeUPO+MyCO2KkOE5fUpGzX29V++tB0UfvX+Wex7BQv3dmyNwa9n79Hoakz99TVP4E51BdrS
 vATPZt7OxNnahBFC0tNu8KNnmQ07S+YVbhUTfy4E0J9k1736rBXoxFUBLsD87qQycH0s/97z67e
 Mr96CRhIJJien01mV7Yi93yeXpjEw2Ls9qA0c0V/46GfTZeOKR+JsECdogIGLZO92/DByd61z4y
 XEe487am6fXam3HI4sLKkkL5jTHG8qyXnoLeFCs3NBAr+GKNmelDex48R6T0yivnaaT6CdMCSDI
 ZIQUbONlhkGapmeK+K3Sq9ikl/G1kHgoP0/R7G5dGy+D/kPMV/gS/tr3VxLeaRJvsas9nR6mDYT
 igJsgK7m3Sw/MhFN0lUbuS0VekxEFr/R8BePCDNBIoMnAgqB18qNpHEQXEKO8TtlgDH3eju/fnN
 vonmAvrtv+zRYcxAQePLJXs/tiSORel1WBvfRdpC9+BiWdum2a9FU=
X-Received: by 2002:a05:6820:a28d:20b0:71b:7bb3:9443 with SMTP id
 006d021491bc7-72a274abb42mr1071171eaf.19.1797603488603; 
 Fri, 18 Dec 2026 06:18:08 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961dd837sm11257785a34.19.2026.12.18.06.18.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:18:07 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Marek Vasut <marek.vasut+usb@mailbox.org>
Cc: Anders Roxell <anders.roxell@linaro.org>, 
 Jens Wiklander <jenswi@kernel.org>, 
 Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <20261217214938.269370-1-marek.vasut+usb@mailbox.org>
References: <20261217214938.269370-1-marek.vasut+usb@mailbox.org>
Subject: Re: [PULL] u-boot-usb/next
Message-Id: <179760348741.1438119.15218184660408438695.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 08:18:07 -0600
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 22:49:05 +0100, Marek Vasut wrote:

> DWC3 sync.
> 
> The following changes since commit b931b651a1f0af844c8045fb6eb35c8e34c04630:
> 
>   board: stemmy: Read persistent radio addresses (2026-12-16 16:55:13 -0600)
> 
> are available in the Git repository at:
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


