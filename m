Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48E9606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HmaHh7yq;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aDwn66YW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36EE0822B3;
	Wed, 16 Dec 2026 11:34:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r8WLGMLI_iYg; Wed, 16 Dec 2026 11:34:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0034C82241
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420865;
	b=GDOyqpWKE10LKuVkq4STxASc2FLkpgniNvaPlFvlBrM3lK1cmFt9lLv9xlLGjPF0Gv8p
	 rfCfJciszueyiwVp+v0HrqP2OPIMD5h0XKrpM4T3ZXUFdQi7Yc6tghqw3xIkyBy7zsWUa
	 GiDJBFa4L8NdnuUYwNvllumM57CSi+7OnsDB7zVgrzTZOprj9MRDskPTMjArLgfod1DV3
	 9yr03pLLWhX6A5KT7WsQz/D9TPE/7w7eCg3P3O0ZjrNYWFviM+9IYuOHW/g4dTUxWZMs2
	 BbfnO3iOOrJPWxwEm8FyUWeu5plc8N/eBui3Z8RaD02YO+prKimq/P0cfAULTeSOL3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420865;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9NvyCDfJL9KbHgf10ro9KR64YhYrIW128x43cbC7A0k=;
	b=faf43ws2uLNMZbUqGEuTsWWc/y1y2RVqmp9k+5AnQuA1wypUH1/mBpNB+yg34cTBhKqJ
	 hDgGnFazPENP1N4zGCjzS6UjNnDxhs3i5/f629pJNp/HiFpDJezLgJMgz2ACgRtfVMFeU
	 70YGcO9/suouRnc9awh5HuS3NjvLNeZA8+FBaxP06Uvi6zew75Xq5k72pGt4X5AkxPiFJ
	 2xS7Gv9XUBBZ3J/ArABOP/NQSNzmjjq+2QkpWNr3TX/PJ+qh+G2eMgLDm2tzysWeuVA3b
	 WlXCaM9s+ACbD92/4gIPS0WOvxm486blHMT6gPMao9pGaWx401Ih6KvZLyOdM/TFaEw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aDwn66YW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420865;
	bh=9NvyCDfJL9KbHgf10ro9KR64YhYrIW128x43cbC7A0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HmaHh7yqe7MhEcyhMYxRto4Nm01JafkUUluP8OWBwFhBe/V/q8UhvFCvLQL/Pc7FJ
	 2E/bVJrm6RGOSHQMX5yeCyutIPgFDhf6GqWvBZfm06Xar9JoNjVTM+YizSXFHzHf2v
	 3G0V3YvlDaVap99SNsUjvhBHHJwq4yvtO9XinGp7Un8QtbC+P0c9POvmDwzZaAgiFJ
	 +Cmw3Ebij2HzdPPP4KmaYob4Q80/qMRSfrGdW/kXFj4d7YPhXRf9lafkp25UDM186B
	 wuGP5BmQEKE0bWMPPGEMndHQOC0dGNnwvOKK7FkROlJE28uB17P25PXhh/76HAV/Rv
	 E/cr2RjMWiHqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0034C82241;
	Wed, 16 Dec 2026 11:34:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C50281E3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AB4F381201
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 70vAFFIjZ34o for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:02:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DB8D3812E4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=aDwn66YW
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DB8D3812E4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:35 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6aa77d4d968so344806a12.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415353; x=1798020153;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9NvyCDfJL9KbHgf10ro9KR64YhYrIW128x43cbC7A0k=;
 b=aDwn66YWejG5EnuHA8UVexTFhlEGBwBGg+zkca2FnOo4LwYyznAmDg3AJ14d6t1aTo
 5y4bmjKWrkHY/rjgxqTzruL/jaJp/14NN1zSOgQYTpXLWrAnmfi/pndoJprGDf0W+6IB
 H0JPfKUpZxnU1lJnVyAAwfFC4zPK1rL21WyJQQO0z2QanE/9P8wGriS5dA2Z/f/pCxAu
 u4yngKR1SsjwIS2XazR97h9fzZwXcttG1/qHUeM8JADRNwbMBGA7pim2PdRGmPuck7LZ
 +2nL+4hthlMPeYcki7IAW5iQ1LWBMSFxskmqPvomVYr9S4rcn/HDLozckW58y2oQruKe
 iSGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415353; x=1798020153;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9NvyCDfJL9KbHgf10ro9KR64YhYrIW128x43cbC7A0k=;
 b=J/cEyJRWWJN03XFWlX8YJz7CcmTKs85H0TaQ8/dLVPRzw6N5lAGaUpTgvbw77STEXP
 iW7w3tu8aqW/HKuCZiejdRtSapHL5G0511ir/iaNS3KbKwSU0MpySHE98gODHELjQNhT
 R80ztDt0OMoDA8FSwV6BOz3k8H3KaCzJ95aDDXsGrJt+NWLIHJU/zyR2Ybb5ezw1daay
 nrE0B5Ro24z5SDzVRJ06dXcka3vJQRV3M4K+PPkj+hpt6tltvC9Z6frMGy9rt6LaRfeT
 e4zJIRWmpUoLH2pJRoTcS2v6UWT1q1O3Lv9Wu88Wpp/gQYxWXbxGL98bec2HTxlurik7
 Gf+A==
X-Gm-Message-State: AB4q+uE+TkzJ3h+5WqmDPe9yeGZ5rGBjDOev38M+qqxZNw6yysIZ+NVi
 VJefXzATvTHoe/XS/86iJJgtGnFgltIi5o8XHV593POcNelgrmVKS+pjt0TWNr8BN9Nkb2r2OJe
 6E9vW
X-Gm-Gg: AZFdTZdscb4W01N6TwfM+Y1nAIY/sqoxWiHk6XYjuxz3thCDVRx+ff6PaQYPxFg8Yi/
 7qlsN4ylrKOPkHBQQ46cAQd7nSK9TltIok9GGLGPdolXBNALfuMlPliUZnYt3gJOHOVFY5bSijh
 IXBCQWDpDv41u7haeo1+VczrxL1xU49S3oKHv62dvIaF7c4NXlG1T+phlSv+4n3QoFAgUiS/JyV
 00BcMDabTsmcS5KtvXUbpiqFzEeLCgc1yGN9/sd76hnxoawzw9R0L79fjQfZehsltcYrLTHENCC
 FFxPfz6qHoWd1k9DW4weOtxwhdXaSa1Pam/Vyershv8Eyc+zwXJiN5P/wZbzvmImDXa9/3EAZ3Z
 z+5eLFL/j/zkAz3Wo2O3H847cm5q8/24724G6jNBxXkHqxGyUHukLRoZyPVkEoD5ehCTzgEaDC+
 Rg5dEPlRMzCCn+05Nuy9R2av96OHtgzq+F+Uu1RKkkCV5gGND7iK5hzYw2LmArF2cvZgxYgqZZG
 kISLpyyjfkARwsch3Y4CkJqwUHS5AdulDp2VOMP1jt1PpBBR83d6Bu0B78dhGuBEbn+Q1isBoJ8
 Lj4YAPC05/IMP/og5w7uEA2V6Vf7nKuVoqRP/YTbKyi0UmrKNO1z1VpWF3SG2ZivoS9vC9IIIR+
 MH9K9aHW+uLi5yRNUMFbjgA651qL7QMA=
X-Received: by 2002:a05:6402:a4e6:b0:6c3:b3cf:a680 with SMTP id
 4fb4d7f45d1cf-6c93321307cmr1430491a12.2.1797415352892; 
 Wed, 16 Dec 2026 02:02:32 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8fe82325asm915242a12.13.2026.12.16.02.02.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:02:32 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 32/33] configs: am65x_evm_r5_usbdfu: drop partition
 support from SPL
Date: Wed, 16 Dec 2026 10:59:58 +0100
Message-ID: <20261216095959.2079218-33-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095959.2079218-1-anders.roxell@linaro.org>
References: <20261216095959.2079218-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After the dwc3 resync the SPL is 0x28 bytes over the size limit.

The SPL loads the next image over DFU and never reads a partition
table, so turn off SPL_DOS_PARTITION and SPL_EFI_PARTITION.

Compile tested only.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 configs/am65x_evm_r5_usbdfu_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/am65x_evm_r5_usbdfu_defconfig b/configs/am65x_evm_r5_usbdfu_defconfig
index 988ce22480c6..19efd9344a7f 100644
--- a/configs/am65x_evm_r5_usbdfu_defconfig
+++ b/configs/am65x_evm_r5_usbdfu_defconfig
@@ -16,6 +16,8 @@ CONFIG_DM_GPIO=y
 CONFIG_DEFAULT_DEVICE_TREE="k3-am654-r5-base-board"
 CONFIG_SPL_ENV_SUPPORT=y
 CONFIG_CMD_DFU=y
+# CONFIG_SPL_DOS_PARTITION is not set
+# CONFIG_SPL_EFI_PARTITION is not set
 CONFIG_SYSCON=y
 CONFIG_SPL_SYSCON=y
 CONFIG_SYS_DFU_DATA_BUF_SIZE=0x5000
-- 
2.53.0

