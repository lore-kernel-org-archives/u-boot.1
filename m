Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E880606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 21:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D2TmHpLY;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=mMf4/Pxw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC4BF61616;
	Thu,  3 Dec 2026 21:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IBKccsYWtA9K; Thu,  3 Dec 2026 21:34:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 11B0360853
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796333681;
	b=Wz9aAFVt4lYSWR+RaNF3rdaze6FQX9Z+6Ufz3ZZqcJkuOPeZIj9ZHVknybCmDESqWOnl
	 BJBAU9/QVPcQv2pLrpn4W7ZNUVrb4l4q5fDBa+g8lm6mrPyEu6Kwf1ryegtbFB3w/YS4Y
	 8icBKMNzcHJ/leBwA3miIz8vE7x5fw/mUaLBk+wdgXekqpSCd6Gl9/BN9LCb+pMzm7tc5
	 IH7cm4A8UMc6CLM2lV3l/8YQPRI8kkaVfIxCnWSa6lr4govIwZyt1rcSICXKyBFcv8xmT
	 s276OMlXyg7t/tLzCttR/u8VOSaA/2vu5DfAc8R+XKXg8/HE6E5k7MPG5WxgKFg3V9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796333681;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HPq/PTxQz7XFhmJyhfX+XBt+hoVDhNLRCyNj2wJmfE0=;
	b=QKtGuOTFVvTodcbJ+HROinzhrLFQH1zFLG8yb4e2jwFnnOhOzTo+9TnXzekHYYa9WBho
	 WUddnsHmKBw3ogsLOvz2uRUmOPbCJVcN4laj/LmCaTAyHFIL8e6A1TbjDaAESGCiT/Wno
	 jqs1m7CzwHieDivEeNNpKhw59xWpx1SL2WSnl2z19Kjke4kNQFJVrvzBcW8++Bh0oujVr
	 juDIc4LdunwZKXd9FbxbgLu7O5zYUNu1hXUfvoyEJAemt48todg4cN+51EKz092GQXROe
	 JhKRC6hfjOWvBm2hs31k7ERG9vk7BXygZuC7mrMQrdUt4n26YQ4U9xB38XV+ncTmQnQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796333681;
	bh=HPq/PTxQz7XFhmJyhfX+XBt+hoVDhNLRCyNj2wJmfE0=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D2TmHpLY7mn2W1+oQAqOr1hIIsaHHoju8GKbpMWDLhRdI6sDSR9FMVCN2VbiDkHU3
	 VlYd3AviK9vZ9EHvErs7j18hfrglE74E4t8ZGU3EEo0LEcIVW1V42TvuY1ZuyjTtIE
	 yZ/fo9/U1wyjWo/Jq6c9tgWJrQ1N2dOHM/46ZjW2m/JCw8pbvrJR0nCM8G5skr6GgK
	 mmaQJpGTFdv6STWEljt3WwWEEX/ThJB/txwKMRJvKNI+CK4AxUJk6KuEps/6WxIGC8
	 eRg/c6yVRMcCbHNaMdraiBBa5PEhVAumLWnqbeh0zQhyGmWhjbkwxwMNuiKeHDFwaa
	 WPybhX+tM32JA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 11B0360853;
	Thu,  3 Dec 2026 21:34:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A988C932
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:34:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 93813860D7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:34:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WRVQnC04JjmC for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 21:34:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC660855BD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=mMf4/Pxw
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC660855BD
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:34:37 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-862b76e3c8cso154353a34.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 13:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796333676; x=1796938476;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HPq/PTxQz7XFhmJyhfX+XBt+hoVDhNLRCyNj2wJmfE0=;
 b=mMf4/Pxwt4gYsAY0n6icnMV9v64mEcX2jK+jrIH5c+LOuyLyO8ngE3CnVFA0ax/K3Z
 L4Q5X94rIhj6h+XF03f5XSzNI5xMdaQFjnb8ulMsfXdanNruXHFOZtvEXaALNFtU7xMH
 1q3ECIZvrA1i5++lYPfzolfo1h6zkgJ6sxlTA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796333676; x=1796938476;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HPq/PTxQz7XFhmJyhfX+XBt+hoVDhNLRCyNj2wJmfE0=;
 b=Igga76mlnc5KA/pJV+TN5eGWoITyMts2EOV9k+b0+LWFVt2ontwevfDGS18UvE2vdM
 Nevimt+cCxwPtlvJTECMrLes+V0mhqwZpjZRH+RTKZj6dlI2YQO0apzUyHxzZ4h1iYOL
 xwWcLnf4wpO2+iKh0wgP/2C4RgI3BqdNkCeDua4MdWtCYnioEWhAK320MDQ8jWiaxN1e
 15hjYbLf2w+YABaPvRjVLQkeWJrePmyPTyBOPzNkU0f4AumHJwiDua3PS/IGEUrlD3iC
 kXY4yTqyxTtUzmzy/Syz15RsLpOmFDcXC+bYjyVLJrw/I/HSudDBIwadqAljooFd9RIB
 qoBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEW3ueRByHue5ATR68vWepQ+mgFuj1NshC15X/HJZmhzxNpjJvVb1Zc3q1xT//gMs87zZ6eFgM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/mh5NaQTnIG/ODh2FuuVKZigklLsehC+85Q67v5NCApB5deX58
 9uudYcoVLfdSWb1m9ENCaErdn3mjOJgpAXb7cQZo4PeiyfG+zvdfVSZRFYLrTZpdp5I=
X-Gm-Gg: AZFdTZfyjbHCIprc/vfMrLYwRB2SLKxN59C2cB8AbJNLzts671m93jjx6cjdU5sKpBm
 Y3Xh9I9Ay2DqA11GUzOOkHTTVWp59VdJpi/DtPXSvg9lQPpg0qTNlgqXHIT1jEG5dsbxqMgr5yX
 HVAUAdlUp/HBLzMCJb15UwUtZAiuE/hLQucSI9zMpSftWJFZ8qkH0n+fuLeuOJNxw+d28A7wZG5
 k2RPIxTrJycXi+r1VANK3GF4a+7s9KkqYo1qc4J5EUf+M9XHXwNQUwRsNW300jKepb+ObeJcALx
 ZkcDakjuYZdpqv1lnlBU+TXDZtTs1kfjUWih2kdpMSt1azfcQVfADFPImTYxP/0hllw2LYLY7h0
 SOeDD68w1AaKXYLVUsTpdR9hbAxkkOB3IfuU1CYbK3xIJW/H3YOYiQDjJzV7AoU/lnoG/7/Bq2Q
 vf3X7L0/f1dFO2nSpG/x6246Lb0/bgF1qdWl6bCnKJzvMenejhYyRc8RJwZAUFrvPkjJTsX0D+F
 Tz9l8qfxaJKYPoN+Qw1Gjo1/Jfc2zHdEDTOPosh6/RT9WnMwWR3zmsOyBmJMWUBocW0yIYm1RLr
 C0B67vHUHk3H2H5ZuEdft/jk/7DX/9XVW0w/uS1C0Nr36lz7bubRPAgYtbggsmq8EJyz6zxIn+s
 mWnNQqrfk3s3NEisTfLcRw2YM9lM1u28YuBVX+o/mM2uwMcYHYIOWkDq4ukyETju6iSEO/PS4Z4
 wQaXNJex0R6jmlFZC2c4npKpG9h071fA==
X-Received: by 2002:a05:6830:2b24:b0:862:ba3a:f057 with SMTP id
 46e09a7af769-863f899ac2fmr110863a34.5.1796333676322; 
 Thu, 03 Dec 2026 13:34:36 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8313e75sm176617a34.18.2026.12.03.13.34.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:34:36 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Alexey Brodkin <alexey.brodkin@synopsys.com>, 
 Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Michal Simek <michal.simek@amd.com>, 
 Daniel Schwierzeck <daniel.schwierzeck@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Yao Zi <me@ziyao.cc>, Simon Glass <sjg@chromium.org>, 
 Bin Meng <bmeng.cn@gmail.com>, Aristo Chen <aristo.chen@canonical.com>, 
 =?utf-8?q?Jo=C3=A3o_Loureiro?= <joaofl@gmail.com>, 
 uboot-snps-arc@synopsys.com, u-boot@lists.u-boot-project.org, 
 openwrt-devel@lists.openwrt.org, Daniel Golle <daniel@makrotopia.org>
In-Reply-To: <cover.1794614777.git.daniel@makrotopia.org>
References: <cover.1794614777.git.daniel@makrotopia.org>
Subject: Re: [PATCH 0/9] imagemap: Fix boot errors and resource lifetimes
Message-Id: <179633367486.1809369.10372703378310138373.b4-ty@konsulko.com>
Date: Thu, 03 Dec 2026 15:34:34 -0600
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 14 Nov 2026 00:08:55 +0000, Daniel Golle wrote:

> This series fixes bootm error handling and resource lifetime issues
> found while testing the imagemap boot path. It applies on top of main.
> 
> Ordinary allocation failures and unsupported bootm subcommands return
> -1, which is also BOOTM_ERR_RESET. Return -ENOMEM and -ENOSYS for these
> failures so they return to the shell. Sandbox gains the same subcommand
> behaviour, with tests for unsupported subcommands and failed ramdisk
> allocation.
> 
> [...]

Applied to u-boot/next, thanks!

[1/9] boot: Return distinct errors for ordinary bootm failures
      commit: d8145909b3c61cc02cea93942f99b3b8132756fa
[2/9] sandbox: bootm: Reject unsupported subcommands
      commit: 16d43c0e5834d3be99c9f183f799dab5a4e5d9d5
[3/9] test: boot: bootm: Check ordinary failures
      commit: 4dc919266d7dfecfebd011bb983fe72d1098e1fb
[4/9] boot: imagemap: Preserve mappings when an extend fails
      commit: b6276b0f633283a36ce7eec29c367b86d91fdd0a
[5/9] test: boot: imagemap: Check a failed extend
      commit: fe731cfbb78cd39ddd752faff39de1dc914f8b19
[6/9] boot: imagemap: Clarify region replacement
      commit: 7bc17bc1378f73a48c6a0cf85f1fe130334c25b6
[7/9] mtd: Unbind the block device when removing a master
      commit: ae96fae788017e29b6afa6cb0475cb93910c68a2
[8/9] test: dm: sf: Check the block count after re-probing
      commit: fcc4cbb98c1a0103053beba1781f75ba4df157d3
[9/9] boot: imagemap: Copy cached data when moving a region
      commit: 423d95b03521b9eefc1230296136cba87612daa6
-- 
Tom


