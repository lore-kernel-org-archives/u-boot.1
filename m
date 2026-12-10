Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93AE606A327
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xcxcuVMi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZElGIgv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9003940C2D;
	Thu, 10 Dec 2026 15:37:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LtmomX5vowVo; Thu, 10 Dec 2026 15:37:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC6B240B1B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796917057;
	b=VUboEgW9Hbibnh+BRRi384rGKvtpeIvcJ5sC3+hr+C3pwnsCbrzgruJ3UuG7Qy44RAUk
	 zuUHiWEiupRg82J3EH9feUvzCNBkvZcbr+4SGUsOQYOI63+qN1gmWakrPnYrxJETp7jkL
	 hCTDUaUgR5iJMs8hvphcoq8UQLLcMqNgm2kVYWZgRhBwUStxEECKRT8YGd7voTlT+DBwR
	 vAaRKJ1cRjAfdb3rqBp94j7cqu9P62lxX8Q1+RqbCGvQlLhIhf5Wt/zGRmAH1CAhaA7vQ
	 +WK4kOVpvRJ5UkvshS4huEFJUJx0Ddfqq0DB4JpO7Oj6tViAGfPRap5CC5fTzaUWPbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917057;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NvgHpETk8a8mNw9J8taHtz3I6zZaoo7cWiYXdhi4CAM=;
	b=UPowZLVGWv3bDHCJ02JhcAcXSXgqJa9C1Ou1wmEn27DL5uVgAdHRRNBt38N6B4ey+Osn
	 cg+s2Rrl4h8Ua4Ixx0KzwmfjkYBzzbdCv1RIJcPzNZgh57fMCVsOjxo930i9yZ5V09zw9
	 qJ91ywgW7j3RTAfKp5m3uq4hG/Adiunyejo1rlTeMNUXH4xVDW0zClxeKzvias9yue+EK
	 I5FrHJhhP+WCAv7CCuGJfZL3qIEpsp44Ims4LVv2+3Mlhbk0zJDlUmZgx/THyNcf4BxG3
	 AZiSY7lsCkz0QBGvPM7IBQ5+sBvJoqqW1fNIK5YPmgvl6LQsIcSx52E0WPgYKLloqJg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796917057;
	bh=NvgHpETk8a8mNw9J8taHtz3I6zZaoo7cWiYXdhi4CAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xcxcuVMiBCTfi8ctTNaZt2QCBfz/Ff3Ud5VVI4q/RGeoYIB/S3RunocCm4DpvmBuf
	 oKYrZpgaGmsFJ4iB3+xU5C0Cd1SKtQE1hXcHwu/pkAA7H5ARXa9nakZ9H/IamotuMA
	 jWYd97nPRMybYNggsDrBRabs7C2J405TUdRx26Q4ODvdD0cjU9wvKQMCPLFmb/eMHO
	 1a9/ljtMjQNCpVkvKOkVQ0UuRttwQyp2g2RCDvg5IFWO9WDG+1uO/qsBtgDMk9Us5t
	 NFoQ9KDjzPAi+/vGfzHsmHB7yOw/ZKL6LUXhH5e0jeuU4Ro00NvZ4KPeYr04DjgoLp
	 K4AEKZAK2Nxxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC6B240B1B;
	Thu, 10 Dec 2026 15:37:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3567736A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:37:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2713860A58
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:37:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qSGPXDEjS20m for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:37:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 02D1A607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hZElGIgv
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 02D1A607D4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:37:33 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo866600f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796917051; x=1797521851;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NvgHpETk8a8mNw9J8taHtz3I6zZaoo7cWiYXdhi4CAM=;
 b=hZElGIgvzNfZAXQlRTExM9hIftBc8bhwMTV8wudGBCv55Y21e/mRNBnNpionC67daq
 QlYIRED8smyigFXPvyT58L+1oxliE1nT365ABdXyWOXr4AVVJlX0rHFo5x+8p9q2jDoH
 l8ViEl3N8w3laojwufKL7/0vkFMHw9RDWBa4zF4kcXwH5ZBD/bG7o57Gmk0JqQRGqSSS
 v8aSeO3hOK2M2B/qPrmmbj8L43ToF1uj0Go5yY9aEvM99kVKpf5bYmK6DVLSHsx+gPk+
 IvZ3oiDPal1WN/Gw/0WVHuopdHaaG+ZoDj+E36EDgp6slmXLBCHmMixdwdIzel8+SuA1
 GJ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796917052; x=1797521852;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NvgHpETk8a8mNw9J8taHtz3I6zZaoo7cWiYXdhi4CAM=;
 b=vWUboNEe8oTAHA5tnnPIKPIqnTvjGS18bPy4g30JPsACddm0V1henUTX3APVQhsdTJ
 lyzorTxSi77lPWDdldsbOYFxMbLJ4Ke1kn0/bA4y700NU4k7LKX5+SirdpNzKgtk9RqX
 1+15zh/mwfJ8sS78cIyIV0A7gyD6860HA3a8HfSEjn52R3JmeVeA1l+48KF0VBuGQP4g
 oV4z92YXcW+SKNfjSkhftQUeZmwJpl0G/z0p4rDY5M6eI71MbE1Z0z8GclQ4FDmYHn63
 juGKYwGRSwxg5L5F01SPN1L5slPTvhLYLpftVK3fmrG5SMYxB9BvPYgEqBBi0UkfdOrR
 47UA==
X-Forwarded-Encrypted: i=1;
 AL+hErFJ4lGS8szZr5uxv50xBtlQTOOFpe13c1oWzAf9ZYUkHhbbCvyqpoUfqZNIO8QuHq7f8fWSdeU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFOp1OfjZx3PWdq6ze9V3xpXgOWEbrFIiQzILsxMRj+MV6FTUUt
 XpOMRfpSPGB0xpWj1XWxVLinQKy+aEX/g0zePuEhct5drB6obmEpfgWZ
X-Gm-Gg: AZFdTZeRVWEcY7PjFylwBUwzJy1Tg4OLeK+bXSd5xokqBIt2wVJJcnZBxmtRcUaEG0N
 2m4+ft6prngcfkj/nI0LoDJ8BLJtC/BFDOsg6uirfH+F7yTFLoqABB2zMvAqoxxfNPvw1YyUhq3
 d7P4cNImYai+jK9Rb1Kfnn2RdszExJxnEoCjnp/gCCm9ow5nIFbb7TgIR4PuSZhdgOHsqd0y/Ry
 +XZo6wcx/LHcnQb3b3UEe/mGzaHfR+i++UMpPvuFU4aFEdVtIPfKbVT7IsdWY0+P6dwEdcYcisd
 u29u+RR+CpUH81QfrhVT94G4npi2amxvzdj7yWC1HKytCWDR7rIvHMR8pfAuSyj3vkcrJrVY1UH
 NgTOKtgYCXMhlRKp1BrrywygzKzxivvO4vGsTxXOtrNUrIRTE7D98n3NIkSrdsMtRhvPF6ufbY1
 SEVXA13H56cvkwIrQy9hcldsO9bAFm/dm/XnLwsxRfgGl3wYpZ3CKKdiAMEkRUyhRm48wynnWo7
 gZL9SGNaLUTSFh/COSNvEthzArwHwgsuXYHaFwBMEPNfVzEn4ZjHww3dvkSVKSMrZGtnwGqBx+7
 vWVDvQBHSVYb8JPQyOblo8F3rtLYO3mpKtnv2inLnOo+/Mx496o=
X-Received: by 2002:a05:6000:2204:b0:48e:60a7:e0bd with SMTP id
 ffacd0b85a97d-4e1b98d0fcfmr5758019f8f.17.1796917050608; 
 Thu, 10 Dec 2026 07:37:30 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006a91sm13042173f8f.35.2026.12.10.07.37.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:37:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Kever Yang <kever.yang@rock-chips.com>, Jonas Karlman <jonas@kwiboo.se>,
 Fabio Estevam <festevam@gmail.com>, Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>,
 Ye Zhang <ye.zhang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>
Subject: Re: [RFC PATCH v4 05/11] ARM: dts: Add the RV1103/RV1106 devicetree
 files
Date: Thu, 10 Dec 2026 16:37:26 +0100
Message-ID: <20261210153727.2483031-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <7d789ee4-c0aa-4996-9bf7-3b19a9ae0ffe@0leil.net>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
 <1b4114a8d94de1fbb09674ce5697363b1bd899cc.1796900951.git.angelo.compagnucci@gmail.com>
 <7d789ee4-c0aa-4996-9bf7-3b19a9ae0ffe@0leil.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

On Thu, Dec 10, 2026 at 14:58, Quentin Schulz wrote:
> On 12/10/26 12:13 PM, Angelo Compagnucci wrote:
>> The RV1106 devicetrees are not in Linux yet. Once they are, the
>> OF_UPSTREAM mechanism can be enabled and these files dropped.
>>
>
> It's a requirement for Rockchip platforms in U-Boot. Please work with
> upstream Linux for the Device Trees. OF_UPSTREAM not being set should be
> very strongly justified (we have a few boards that require this for
> variant detection in U-Boot).

Yes, I know. This is why the series is an RFC: it is here to get
comments on the rest of the code while the devicetrees go through
Linux.

The devicetrees are already being discussed on the Linux side:
- RV1106/RV1103 and Luckfox Pico Mini B, v4 [1]
- Luckfox Pico Mini A [2]

Once they are merged, the next version enables OF_UPSTREAM and drops
the dts and dtsi files from arch/arm/dts. This also answers your
comments on 08/11 and 11/11.

[1] https://patchwork.kernel.org/project/linux-rockchip/cover/20261208165948.1280063-1-weihong.guan@gmail.com/
[2] https://patchwork.kernel.org/project/linux-rockchip/cover/20261210130821.2029783-1-angelo.compagnucci@gmail.com/
